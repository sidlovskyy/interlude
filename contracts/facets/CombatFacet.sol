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

import "./interfaces/ICombatFacet.sol";

contract CombatFacet is WithStorage, ICombatFacet {
    using SafeERC20 for IERC20;

    using BeastLib for Types.Beast;
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;
    using ObstacleLib for Types.Obstacle;


    /// Attack Function
    /// @notice Allows an adventurer to attack a beast
    /// @param adventurerId A uint256 representing the ID of the adventurer.
    /// @param toTheDeath A boolean flag indicating if the attack should continue until either the adventurer or the beast is defeated.
    function attack(uint256 adventurerId, bool toTheDeath) external {
        // load player assets
        (Types.Adventurer memory adventurer, uint64 levelSeed,) = LibGameUtils._loadPlayerAssets(adventurerId);

        // use an immutable adventurer for assertions
        Types.Adventurer memory immutableAdventurer = adventurer;

        // assert action is valid
        LibGameUtils._assertOwnership(adventurerId);
        LibGameUtils._assertNotDead(immutableAdventurer);
        LibGameUtils._assertInBattle(immutableAdventurer);
        if (LibGameUtils._isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // Allow Adventurer to attack starter beast before rnd from VRF comes in
        uint8 adventurerLevel = adventurer.getLevel();
        if (adventurerLevel > 1) {
            LibGameUtils._assertEntropySet(adventurerId);
        }

        // get weapon specials
        uint16 itemSpecialsSeed = LibGameUtils._loadAdventurerMetadata(adventurerId).itemSpecialsSeed;
        Types.SpecialPowers memory weaponSpecials = LootLib.getSpecials(
            adventurer.equipment.weapon.id,
            adventurer.equipment.weapon.getGreatness(),
            itemSpecialsSeed
        );

        // generate xp based randomness seeds
        (
            uint32 beastSeed,
            ,
            uint16 beastHealthRnd,
            uint16 beastLevelRnd,
            uint8 beastSpecials1Rnd,
            uint8 beastSpecials2Rnd,
            ,
        ) = AdventurerLib.getRandomness(
            adventurer.xp,
            levelSeed
        );

        // get beast based on entropy seeds
        Types.Beast memory beast = AdventurerLib.getBeast(
            adventurer.getLevel(),
            adventurer.equipment.weapon.id,
            beastSeed,
            beastHealthRnd,
            beastLevelRnd,
            beastSpecials1Rnd,
            beastSpecials2Rnd
        );

        // get weapon details
        Types.Loot memory weapon = LootLib.getItem(adventurer.equipment.weapon.id);
        Types.CombatSpec memory weaponCombatSpec = Types.CombatSpec({
            tier: weapon.tier,
            itemType: weapon.itemType,
            level: adventurer.equipment.weapon.getGreatness(),
            specials: weaponSpecials
        });

        _attack(
            adventurer,
            weaponCombatSpec,
            adventurerId,
            levelSeed,
            beast,
            beastSeed,
            toTheDeath
        );

        LibGameUtils._saveAdventurer(adventurer, adventurerId);
    }

    /// Flee Function
    /// @notice Allows an adventurer to flee from a beast
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param toTheDeath A boolean flag indicating if the flee attempt should continue until either the adventurer escapes or is defeated.
    function flee(uint256 adventurerId, bool toTheDeath) external {
        // load player assets
        (Types.Adventurer memory adventurer, uint64 levelSeed,) = LibGameUtils._loadPlayerAssets(adventurerId);

        // use an immutable adventurer for assertions
        Types.Adventurer memory immutableAdventurer = adventurer;

        // assert action is valid
        LibGameUtils._assertOwnership(adventurerId);
        LibGameUtils._assertNotDead(immutableAdventurer);
        LibGameUtils._assertInBattle(immutableAdventurer);
        LibGameUtils._assertCantFleeStarterBeast(immutableAdventurer);
        LibGameUtils._assertDexterityNotZero(immutableAdventurer);
        LibGameUtils._assertEntropySet(adventurerId);
        if (LibGameUtils._isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // generate xp based randomness seeds
        (
            uint32 beastSeed,
            ,
            uint16 beastHealthRnd,
            uint16 beastLevelRnd,
            uint8 beastSpecials1Rnd,
            uint8 beastSpecials2Rnd,
            ,
        ) = AdventurerLib.getRandomness(
            adventurer.xp,
            levelSeed
        );

        // get beast based on entropy seeds
        Types.Beast memory beast = AdventurerLib.getBeast(
            adventurer.getLevel(),
            adventurer.equipment.weapon.id,
            beastSeed,
            beastHealthRnd,
            beastLevelRnd,
            beastSpecials1Rnd,
            beastSpecials2Rnd
        );

        // attempt to flee
        _flee(
            adventurer,
            adventurerId,
            levelSeed,
            beastSeed,
            beast,
            toTheDeath
        );

        // if adventurer died while attempting to flee, process death
        if (adventurer.health == 0) {
            LibGameActions._processAdventurerDeath(
                adventurer, adventurerId, beast.id, 0, false
            );
        }

        LibGameUtils._saveAdventurer(adventurer, adventurerId);
    }

    /// @notice Executes an adventurer's attack on a beast and manages the consequences of the combat
    /// @dev This function covers the entire combat process between an adventurer and a beast, including generating randomness for combat, handling the aftermath of the attack, and any subsequent counter-attacks by the beast.
    /// @param adventurer The attacking adventurer
    /// @param weaponCombatSpec The combat specifications of the adventurer's weapon
    /// @param adventurerId The unique identifier of the adventurer
    /// @param levelSeed A random value tied to the adventurer to aid in determining certain random aspects of the combat
    /// @param beast The defending beast
    /// @param beastSeed The seed associated with the beast
    /// @param fightToTheDeath Flag to indicate whether the adventurer should continue attacking until either they or the beast is defeated
    function _attack(
        Types.Adventurer memory adventurer,
        Types.CombatSpec memory weaponCombatSpec,
        uint256 adventurerId,
        uint64 levelSeed,
        Types.Beast memory beast,
        uint32 beastSeed,
        bool fightToTheDeath
    ) internal {
        // get randomness for combat
        (, uint8 adventurerCritHitRnd, uint8 beastCritHitRnd, uint8 attackLocationRnd) = AdventurerLib.getBattleRandomness(
            adventurer.xp,
            adventurer.battleActionCount,
            levelSeed
        );

        // increment battle action count (ensures each battle action has unique randomness)
        adventurer.incrementBattleActionCount();

        // attack beast and get combat result that provides damage breakdown
        Types.CombatResult memory combatResult = adventurer.attack(weaponCombatSpec, beast, adventurerCritHitRnd);

        // provide critical hit as a boolean for events
        bool isCriticalHit = combatResult.criticalHitBonus > 0;

        // if the damage dealt exceeds the beasts health
        if (combatResult.totalDamage >= adventurer.beastHealth) {
            // process beast death
            _processBeastDeath(adventurer, adventurerId, beast, beastSeed, combatResult.totalDamage, isCriticalHit);
        } else {
            // if beast survived the attack, deduct damage dealt
            adventurer.beastHealth -= combatResult.totalDamage;

            // process beast counter attack
            IGameEvents.BattleDetails memory attackedByBeastDetails = LibGameActions._beastAttack(
                adventurer,
                adventurerId,
                beast,
                beastSeed,
                beastCritHitRnd,
                attackLocationRnd,
                false
            );

            // emit events
            LibGameEvents._eventAttackedBeast(
                adventurer,
                adventurerId,
                IGameEvents.BattleDetails({
                    seed: beastSeed,
                    id: beast.id,
                    beastSpecs: beast.combatSpec,
                    damage: combatResult.totalDamage,
                    criticalHit: isCriticalHit,
                    location: CombatLib.slotToU8(Types.Slot.None)
                })
            );

            LibGameEvents._eventAttackedByBeast(adventurer, adventurerId, attackedByBeastDetails);

            // if adventurer is dead
            if (adventurer.health == 0) {
                LibGameActions._processAdventurerDeath(adventurer, adventurerId, beast.id, 0, false);
                return;
            }

            // if the adventurer is still alive and fighting to the death
            if (fightToTheDeath) {
                // attack again
                _attack(
                    adventurer,
                    weaponCombatSpec,
                    adventurerId,
                    levelSeed,
                    beast,
                    beastSeed,
                    true
                );
            }
        }
    }

    /// Flee
    /// @notice Handles an attempt by the adventurer to flee from a battle with a beast.
    /// @dev This function is called when the adventurer attempts to flee from a battle with a beast.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A uint64 representing the entropy for the adventurer.
    /// @param beastSeed A uint32 representing the seed for the beast.
    /// @param beast A reference to the beast that the adventurer is attempting to flee from.
    /// @param fleeToTheDeath A bool representing whether to flee until death.
    function _flee(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint64 levelSeed,
        uint32 beastSeed,
        Types.Beast memory beast,
        bool fleeToTheDeath
    ) internal {
        // get randomness for flee and ambush
        (uint8 fleeRnd,,uint8 beastCritHitRnd, uint8 attackLocationRnd) = AdventurerLib.getBattleRandomness(
            adventurer.xp,
            adventurer.battleActionCount,
            levelSeed
        );

        // increment battle action count (ensures each battle action has unique randomness)
        adventurer.incrementBattleActionCount();

        // attempt to flee
        bool fled = BeastLib.attemptFlee(adventurer.getLevel(), adventurer.stats.dexterity, fleeRnd);

        // if adventurer fled
        if (fled) {
            // set beast health to zero to denote adventurer is no longer in battle
            adventurer.beastHealth = 0;

            // set battle action count to zero to reset battle randomness
            adventurer.battleActionCount = 0;

            // increment adventurer xp by one to change adventurer entropy state
            (uint8 previousLevel, uint8 newLevel) = adventurer.increaseAdventurerXp(1);

            // emit flee attempt event
            LibGameEvents._eventFleeSucceeded(adventurer, adventurerId, beastSeed, beast);

            // check for adventurer level up
            if (adventurer.statUpgradesAvailable != 0) {
                LibGameActions._processLevelUp(adventurer, adventurerId, previousLevel, newLevel);
            }
        } else {
            // if the flee attempt failed, beast counter attacks
            IGameEvents.BattleDetails memory beastBattleDetails = LibGameActions._beastAttack(
                adventurer,
                adventurerId,
                beast,
                beastSeed,
                beastCritHitRnd,
                attackLocationRnd,
                false
            );

            LibGameEvents._eventFleeFailed(adventurer, adventurerId, beastSeed, beast);
            LibGameEvents._eventAttackedByBeast(adventurer, adventurerId, beastBattleDetails);

            // if player is still alive and elected to flee till death
            if (fleeToTheDeath && adventurer.health != 0) {
                // reattempt flee
                _flee(
                    adventurer,
                    adventurerId,
                    levelSeed,
                    beastSeed,
                    beast,
                    true
                );
            }
        }
    }

    /// Process Beast Death
    /// @notice Processes the death of a beast and emits an event.
    /// @dev This function is called when a beast is slain.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param beast A reference to the Beast object.
    /// @param beastSeed A uint128 representing the seed of the beast.
    /// @param damageDealt A uint16 representing the damage dealt to the beast.
    /// @param criticalHit A boolean representing whether the attack was a critical hit.
    function _processBeastDeath(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.Beast memory beast,
        uint32 beastSeed,
        uint16 damageDealt,
        bool criticalHit
    ) internal {
        // zero out beast health
        adventurer.beastHealth = 0;

        // reset battle action count to reset battle randomness
        adventurer.battleActionCount = 0;

        // get gold reward and increase adventurers gold
        uint16 goldEarned = beast.getGoldReward();
        uint16 ringBonus = AdventurerLib.jewelryGoldBonus(adventurer.equipment.ring, goldEarned);
        adventurer.increaseGold(goldEarned + ringBonus);

        // get xp reward and increase adventurers xp
        uint16 xpEarnedAdventurer = beast.getXpReward(adventurer.getLevel());
        (uint8 previousLevel, uint8 newLevel) = adventurer.increaseAdventurerXp(xpEarnedAdventurer);

        // items use adventurer xp with an item multiplier so they level faster than Adventurer
        uint16 xpEarnedItems = xpEarnedAdventurer * AdventurerConstants.ITEM_XP_MULTIPLIER_BEASTS;
        // assigning xp to items is more complex so we delegate to an internal function
        Types.ItemLeveledUp[] memory itemsLeveledUp = LibGameActions._grantXpToEquippedItems(
            adventurer,
            adventurerId,
            xpEarnedItems
        );

        // emit slayed beast event
        LibGameEvents._eventSlayedBeast(
            adventurer,
            adventurerId,
            beastSeed,
            beast,
            damageDealt,
            criticalHit,
            xpEarnedAdventurer,
            xpEarnedItems,
            goldEarned
        );

        // if any items leveled up
        if (itemsLeveledUp.length > 0) {
            // emit event
            LibGameEvents._eventItemsLeveledUp(adventurer, adventurerId, itemsLeveledUp);
        }

        // if adventurer gained stat points
        if (adventurer.statUpgradesAvailable > 0) {
            // emit events
            LibGameActions._processLevelUp(adventurer, adventurerId, previousLevel, newLevel);
        }

        // if beast beast level is above collectible threshold
        if (beast.combatSpec.level >= AdventurerConstants.BEAST_SPECIAL_NAME_LEVEL_UNLOCK) {
            uint256 chainId = block.chainid;
            if (LibGameUtils._networkSupportsVRF()) {
                // mint beast to the owner of the adventurer
                _mintBeast(beast, LibGameUtils._getOwner(adventurerId));
            }
        }
    }

    /// Mint Beast
    /// @notice Mints a beast and emits an event.
    /// @dev This function is called when a beast is slain.
    /// @param beast A reference to the Beast object.
    /// @param toAddress A ContractAddress representing the address to mint the beast to.
    function _mintBeast(Types.Beast memory beast, address toAddress) internal {
        // TODO: Implement this (minting of beasts)
//        ILeetLoot collectibleBeastsContract = ILeetLoot(gs().collectibleBeasts);
//
//        bool isBeastMinted = collectibleBeastsContract.isMinted(
//            beast.id,
//            beast.combatSpec.specials.special2,
//            beast.combatSpec.specials.special3
//        );
//
//        address beastsMinter = collectibleBeastsContract.getMinter();
//
//        if (!isBeastMinted && beastsMinter == address(this)) {
//            collectibleBeastsContract.mint(
//                toAddress,
//                beast.id,
//                beast.combatSpec.specials.special2,
//                beast.combatSpec.specials.special3,
//                beast.combatSpec.level,
//                beast.startingHealth
//            );
//        }
    }
}