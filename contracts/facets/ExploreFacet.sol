// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import { LibStorage, WithStorage } from  "../libraries/LibStorage.sol";

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {IERC721} from "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

import "../libraries/Types.sol";
import {LibGameUtils} from "../libraries/LibGameUtils.sol";
import {LibGameEvents} from "../libraries/LibGameEvents.sol";
import {LibGameActions} from "../libraries/LibGameActions.sol";

import "../libraries/beasts/BeastLib.sol";

import "../libraries/loot/LootLib.sol";

import "../libraries/market/MarketLib.sol";

import "../libraries/obstacles/ObstacleLib.sol";

import "../libraries/adventurer/Stats.sol";
import "../libraries/adventurer/Equipment.sol";
import "../libraries/adventurer/Bag.sol";
import "../libraries/adventurer/Bag.sol";
import "../libraries/adventurer/Item.sol";
import "../libraries/adventurer/Adventurer.sol";

import "../libraries/game/IGameEvents.sol";
import "../libraries/game/IGameErrors.sol";
import "../libraries/game/GameConstants.sol";
import {IGameERC721} from "../libraries/game/GameERC721.sol";

import "./interfaces/IExploreFacet.sol";

contract ExploreFacet is WithStorage, IExploreFacet {
    using SafeERC20 for IERC20;

    using BeastLib for Types.Beast;
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;
    using ObstacleLib for Types.Obstacle;

    /// Explore Function
    /// @notice Allows an adventurer to explore
    /// @param adventurerId A uint256 representing the ID of the adventurer.
    /// @param tillBeast A boolean flag indicating if the exploration continues until encountering a beast.
    function explore(uint256 adventurerId, bool tillBeast) external returns (Types.ExploreResult[] memory) {
        // load player assets
        (Types.Adventurer memory adventurer, uint64 levelSeed,) = LibGameUtils._loadPlayerAssets(adventurerId);

        Types.Bag memory bag = LibGameUtils._loadBag(adventurerId);

        // use an immutable adventurer for assertions
        Types.Adventurer memory immutableAdventurer = adventurer;

        // assert action is valid
        LibGameUtils._assertOwnership(adventurerId);
        LibGameUtils._assertNotDead(immutableAdventurer);
        LibGameUtils._assertNoStatUpgradesAvailable(immutableAdventurer);
        LibGameUtils._assertNotInBattle(immutableAdventurer);
        LibGameUtils._assertEntropySet(adventurerId);
        LibGameUtils._assertNotAwaitingItemSpecials(adventurerId, immutableAdventurer, bag);
        if (LibGameUtils._isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        Types.ExploreResult[] memory emptyExploreResults = new Types.ExploreResult[](0);

        // go explore
        Types.ExploreResult[] memory exploreResults = _explore(
            adventurer,
            bag,
            emptyExploreResults,
            adventurerId,
            levelSeed,
            tillBeast
        );

        LibGameUtils._saveAdventurer(adventurer, adventurerId);

        if (bag.mutated) {
            LibGameUtils._saveBag(adventurerId, bag);
        }

        return exploreResults;
    }

    /// Explore
    /// @notice Allows the adventurer to explore the world and encounter beasts, obstacles, or discoveries.
    /// @dev This function is called when the adventurer explores the world.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A uint256 representing the entropy for the adventurer.
    /// @param exploreTillBeast A bool representing whether to explore until a beast is encountered.
    function _explore(
        Types.Adventurer memory adventurer,
        Types.Bag memory bag,
        Types.ExploreResult[] memory exploreResults,
        uint256 adventurerId,
        uint64 levelSeed,
        bool exploreTillBeast
    ) internal returns (Types.ExploreResult[] memory) {
        (
            uint32 rnd1Uint32,
            ,
            uint16 rnd3Uint16,
            uint16 rnd4Uint16,
            uint8 rnd5Uint8,
            uint8 rnd6Uint8,
            uint8 rnd7Uint8,
            uint8 exploreRnd
        ) = AdventurerLib.getRandomness(
            adventurer.xp,
            levelSeed
        );

        // go exploring
        Types.ExploreResult exploreResult = AdventurerLib.getRandomExplore(exploreRnd);
        // TODO: This is highly inefficient, review later
        Types.ExploreResult[] memory newExploreResults = _appendNewExploreResults(exploreResults, exploreResult);

        if (exploreResult == Types.ExploreResult.Beast) {
            _beastEncounter(
                adventurer,
                adventurerId,
                rnd1Uint32, // seed
                rnd3Uint16, // healthRnd
                rnd4Uint16, // levelRnd
                rnd5Uint8, // dmgLocationRnd
                rnd6Uint8, // critHitRnd
                rnd7Uint8, // ambushRnd
                rnd5Uint8, // use same entropy for crit hit, initial attack location, and beast specials
                rnd6Uint8 // to create some fun organic lore for the beast special names
            );
        } else if (exploreResult == Types.ExploreResult.Obstacle) {
            _obstacleEncounter(
                adventurer,
                adventurerId,
                rnd1Uint32, // seed
                rnd4Uint16, // levelRnd
                rnd5Uint8, // dmgLocationRnd
                rnd6Uint8, // critHitRnd
                rnd7Uint8 // dodgeRnd
            );
        } else if (exploreResult == Types.ExploreResult.Discovery) {
            _processDiscovery(
                adventurer,
                bag,
                adventurerId,
                rnd5Uint8, // discoveryTypeRnd
                rnd6Uint8, // amountRnd1
                rnd7Uint8 // amountRnd2
            );
        }

        // if explore_till_beast is true and adventurer can still explore
        if (exploreTillBeast && adventurer.canExplore()) {
            // Keep exploring
            _explore(
                adventurer,
                bag,
                newExploreResults,
                adventurerId,
                levelSeed,
                exploreTillBeast
            );
        }

        return newExploreResults;
    }

    function _appendNewExploreResults(
        Types.ExploreResult[] memory exploreResults,
        Types.ExploreResult newExploreResult
    ) internal pure returns (Types.ExploreResult[] memory) {
        Types.ExploreResult[] memory newExploreResults = new Types.ExploreResult[](exploreResults.length + 1);
        for (uint256 index = 0; index < exploreResults.length; index++) {
            newExploreResults[index] = exploreResults[index];
        }
        newExploreResults[exploreResults.length] = newExploreResult;
        return newExploreResults;
    }

    /// Beast Encounter
    /// @notice Handles the encounter with a beast and returns the battle details.
    /// @dev This function is called when the adventurer encounters a beast.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param seed A uint32 representing the seed for the beast.
    function _beastEncounter(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        uint16 healthRnd,
        uint16 levelRnd,
        uint8 dmgLocationRnd,
        uint8 critHitRnd,
        uint8 ambushRnd,
        uint8 specials1Rnd,
        uint8 specials2Rnd
    ) internal {
        uint8 adventurerLevel = adventurer.getLevel();

        Types.Beast memory beast = AdventurerLib.getBeast(
            adventurerLevel,
            adventurer.equipment.weapon.id,
            seed,
            healthRnd,
            levelRnd,
            specials1Rnd,
            specials2Rnd
        );

        // init beast health on adventurer
        // @dev: this is only info about beast that we store onchain
        adventurer.beastHealth = beast.startingHealth;

        // check if beast ambushed adventurer
        bool isAmbush = AdventurerLib.isAmbushed(
            adventurerLevel,
            adventurer.stats.wisdom,
            ambushRnd
        );

        // if adventurer was ambushed
        if (isAmbush) {
            // process beast attack
            IGameEvents.BattleDetails memory beastBattleDetails = LibGameActions._beastAttack(
                adventurer,
                adventurerId,
                beast,
                seed,
                critHitRnd,
                dmgLocationRnd,
                isAmbush
            );

            LibGameEvents._eventAmbushedByBeast(adventurer, adventurerId, beastBattleDetails);

            if (adventurer.health == 0) {
                LibGameActions._processAdventurerDeath(adventurer, adventurerId, beast.id, 0, false);
                return;
            }
        } else {
            // Emit Discover Beast event
            LibGameEvents._eventDiscoveredBeast(adventurer, adventurerId, seed, beast);
        }
    }

    /// Obstacle Encounter
    /// @notice Handles the encounter with an obstacle and returns the battle details.
    /// @dev This function is called when the adventurer encounters an obstacle.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _obstacleEncounter(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        uint16 levelRnd,
        uint8 dmgLocationRnd,
        uint8 critHitRnd,
        uint8 dodgeRnd
    ) internal {
        // get adventurer's level
        uint8 adventurerLevel = adventurer.getLevel();

        // get random obstacle
        Types.Obstacle memory obstacle = AdventurerLib.getRandomObstacle(adventurerLevel, seed, levelRnd);

        // get a random attack location for the obstacle
        Types.Slot damageSlot = AdventurerLib.getAttackLocation(dmgLocationRnd);

        // get armor at the location being attacked
        Types.Item memory armor = adventurer.equipment.getItemAtSlot(damageSlot);

        // get damage from obstacle
        (Types.CombatResult memory combatResult,) = adventurer.getObstacleDamage(obstacle, armor, critHitRnd);

        // pull damage taken out of combat result for easy access
        uint16 damageTaken = combatResult.totalDamage;

        // get base xp reward for obstacle
        uint16 baseReward = obstacle.getXpReward(adventurerLevel);

        // get item xp reward for obstacle
        uint16 itemXpReward = baseReward * AdventurerConstants.ITEM_XP_MULTIPLIER_OBSTACLES;

        // create obstacle details for event
        IGameEvents.ObstacleDetails memory obstacleDetails = IGameEvents.ObstacleDetails({
            id: obstacle.id,
            level: obstacle.combatSpec.level,
            damageTaken: damageTaken,
            damageLocation: CombatLib.slotToU8(damageSlot),
            criticalHit: combatResult.criticalHitBonus > 0,
            adventurerXpReward: baseReward,
            itemXpReward: itemXpReward
        });

        // attempt to dodge obstacle
        bool dodged = CombatLib.abilityBasedAvoidThreat(
            adventurerLevel,
            adventurer.stats.intelligence,
            dodgeRnd
        );

        // if adventurer did not dodge obstacle
        if (!dodged) {
            // adventurer takes damage
            adventurer.decreaseHealth(damageTaken);

            // if adventurer died
            if (adventurer.health == 0) {
                // emit obstacle encounter event
                LibGameEvents._eventObstacleEncounter(adventurer, adventurerId, dodged, obstacleDetails);
                // process death
                LibGameActions._processAdventurerDeath(adventurer, adventurerId, 0, obstacle.id, false);
                // return without granting xp to adventurer or items
                return;
            }
        }

        // grant adventurer xp and get previous and new level
        (uint8 previousLevel, uint8 newLevel) = adventurer.increaseAdventurerXp(baseReward);

        // grant items xp and get array of items that leveled up
        Types.ItemLeveledUp[] memory itemsLeveledUp = LibGameActions._grantXpToEquippedItems(
            adventurer, adventurerId, itemXpReward
        );

        // emit obstacle encounter event after granting xp to adventurer and items
        LibGameEvents._eventObstacleEncounter(adventurer, adventurerId, dodged, obstacleDetails);

        // if items leveled up
        if (itemsLeveledUp.length > 0) {
            // emit item leveled up event
            LibGameEvents._eventItemsLeveledUp(adventurer, adventurerId, itemsLeveledUp);
        }

        // if adventurer got new stat upgrades
        if (adventurer.statUpgradesAvailable > 0) {
            // emit leveled up event
            LibGameActions._processLevelUp(adventurer, adventurerId, previousLevel, newLevel);
        }
    }

    /// Process Discovery
    /// @notice Processes the discovery for the adventurer and emits an event.
    /// @dev This function is called when the adventurer discovers something.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _processDiscovery(
        Types.Adventurer memory adventurer,
        Types.Bag memory bag,
        uint256 adventurerId,
        uint8 discoveryTypeRnd,
        uint8 amountRnd1,
        uint8 amountRnd2
    ) internal {
        // get discovery type
        (Types.DiscoveryType discoveryType, uint16 amount, uint8 itemId) = AdventurerLib.getDiscovery(
            adventurer.getLevel(),
            discoveryTypeRnd,
            amountRnd1,
            amountRnd2
        );

        // Grant adventurer XP to progress entropy
        (uint8 previousLevel, uint8 newLevel) = adventurer.increaseAdventurerXp(AdventurerConstants.XP_FOR_DISCOVERIES);

        // handle discovery type
        if (discoveryType == Types.DiscoveryType.Gold) {
            adventurer.increaseGold(amount);
            LibGameEvents._eventDiscoveredGold(adventurer, adventurerId, amount);
        } else if (discoveryType == Types.DiscoveryType.Health) {
            adventurer.increaseHealth(amount);
            LibGameEvents._eventDiscoveredHealth(adventurer, adventurerId, amount);
        } else if (discoveryType == Types.DiscoveryType.Loot) {
            (bool itemInBag,) = bag.contains(itemId);

            bool isSlotFree = adventurer.equipment.isSlotFreeItemId(itemId);

            // if the bag is full and the slot is not free
            bool inventoryFull = bag.isFull() && !isSlotFree;

            // if item is in adventurers bag, is equipped or inventory is full
            if (itemInBag || adventurer.equipment.isEquipped(itemId) || inventoryFull) {
                // we replace item discovery with gold based on market value of the item
                uint16 goldAmount = 0;
                Types.Tier itemTier = LootLib.getTier(itemId);
                if (itemTier == Types.Tier.T1) goldAmount = 20;
                else if (itemTier == Types.Tier.T2) goldAmount = 16;
                else if (itemTier == Types.Tier.T3) goldAmount = 12;
                else if (itemTier == Types.Tier.T4) goldAmount = 8;
                else if (itemTier == Types.Tier.T5) goldAmount = 4;
                else revert IGameErrors.InvalidItemError();

                adventurer.increaseGold(goldAmount);
                LibGameEvents._eventDiscoveredGold(adventurer, adventurerId, goldAmount);
                // if the item is not already owned or equipped and the adventurer has space for it
            } else {
                // no items will be dropped as part of discovery
                uint8[] memory droppedItems = new uint8[](0);
                uint8[] memory equippedItems = new uint8[](0);
                uint8[] memory baggedItems = new uint8[](0);

                Types.Item memory item = ItemLib.newItem(itemId);
                if (isSlotFree) {
                    // equip the item
                    adventurer.equipment.equip(item);
                    equippedItems = new uint8[](1);
                    equippedItems[0] = itemId;
                } else {
                    // otherwise toss it in bag
                    bag.addItem(item);
                    baggedItems = new uint8[](1);
                    baggedItems[0] = itemId;
                }
                LibGameEvents._eventDiscoveredLoot(adventurer, adventurerId, itemId);
                LibGameEvents._eventEquipmentChanged(adventurer, adventurerId, bag, equippedItems, baggedItems, droppedItems);
            }
        }

        // check for level up
        if (adventurer.statUpgradesAvailable != 0) {
            // process level up
            LibGameActions._processLevelUp(adventurer, adventurerId, previousLevel, newLevel);
        }
    }
}