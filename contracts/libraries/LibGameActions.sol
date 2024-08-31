// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./LibStorage.sol";
import "./LibGameUtils.sol";
import "./LibGameEvents.sol";

import "./Types.sol";

import "./beasts/BeastLib.sol";

import "./loot/LootLib.sol";

import "./market/MarketLib.sol";

import "./obstacles/ObstacleLib.sol";

import "./adventurer/Stats.sol";
import "./adventurer/Equipment.sol";
import "./adventurer/Bag.sol";
import "./adventurer/Bag.sol";
import "./adventurer/Item.sol";
import "./adventurer/Adventurer.sol";

import "./game/GameConstants.sol";
import "./game/IGameEvents.sol";

library LibGameActions {
    using BeastLib for Types.Beast;
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;
    using ObstacleLib for Types.Obstacle;

    function gs() internal pure returns (GameStorage storage) {
        return LibStorage.gameStorage();
    }

    function gameConstants() internal pure returns (GamesConstants storage) {
        return LibStorage.gameConstants();
    }

    /// Process Item Specials Randomness (internal)
    /// @notice Processes the randomness for item specials and emits an event.
    /// @dev This function is called when the randomness for item specials is received.
    /// @param requestorAddress A ContractAddress representing the address of the requestor.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param itemSpecialsSeed A uint256 representing the seed for item specials.
    /// @param requestId A uint64 representing the request ID.
    function processItemSpecialsSeed(
        Types.Adventurer memory adventurer,
        address requestorAddress,
        uint256 adventurerId,
        uint256 itemSpecialsSeed,
        uint64 requestId
    ) public {
        // downscale the uint256 to a u16 as that's adequate amount of entropy for item specials
        // and will make processing the item specials significantly more efficient than using a uint256
        uint16 itemSpecialsSeedUint16 = uint16(itemSpecialsSeed % AdventurerConstants.TWO_POW_16);

        _setItemSpecials(adventurerId, itemSpecialsSeedUint16);
        LibGameEvents._eventReceivedItemSpecialsSeed(adventurerId, requestorAddress, itemSpecialsSeed, requestId);

        // get adventurer equipment
        Types.ItemLeveledUp[] memory itemsLeveledUp = adventurer.equipment.getItemsLeveledUp(itemSpecialsSeedUint16);
        LibGameEvents._eventItemsLeveledUp(adventurer, adventurerId, itemsLeveledUp);
    }

    function _setItemSpecials(uint256 adventurerId, uint16 itemSpecialsSeed) internal {
        Types.AdventurerMetadata storage adventurerMeta = gs().adventurerMeta[adventurerId];

        // reserve zero for unset item specials
        if (itemSpecialsSeed == 0) {
            adventurerMeta.itemSpecialsSeed = itemSpecialsSeed + 1;
        } else {
            adventurerMeta.itemSpecialsSeed = itemSpecialsSeed;
        }
    }

    /// Process VRF Randomness
    /// @notice Processes the randomness for VRF and emits an event.
    /// @dev This function is called when the randomness for VRF is received.
    /// @param requestorAddress A ContractAddress representing the address of the requestor.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A uint256 representing the entropy for the adventurer.
    /// @param requestId A uint64 representing the request ID.
    function processNewLevelSeed(
        address requestorAddress,
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint256 levelSeed,
        uint64 requestId
    ) internal {
        uint64 levelSeedUint64 = uint64(levelSeed % GameConstants.MAX_U64);
        LibGameUtils._setLevelSeed(adventurerId, levelSeedUint64);
        LibGameEvents._eventReceivedLevelSeed(adventurerId, requestorAddress, requestId);

        uint8 adventurerLevel = adventurer.getLevel();

        // If the adventurer is on level 2, they are waiting on this entropy to come in for the market to be available
        if (adventurerLevel == 2) {
            revealStartingStats(adventurer, adventurerId, levelSeedUint64);
            LibGameEvents._eventUpgradesAvailable(adventurer, adventurerId);
        }
        else if (adventurerLevel > 2) {
            // emit upgrades available event
            LibGameEvents._eventUpgradesAvailable(adventurer, adventurerId);
        }
    }

    /// Process Starting Entropy
    /// @notice Processes the starting entropy for the adventurer and emits an event.
    /// @dev This function is called when the starting entropy for the adventurer is received.
    /// @param adventurer A reference to the Adventurer object.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A u64 representing the level seed for the adventurer.
    function revealStartingStats(Types.Adventurer memory adventurer, uint256 adventurerId, uint64 levelSeed) internal pure {
        // reveal and apply starting stats
        adventurer.stats = StatsLib.generateStartingStats(levelSeed);

        // increase adventurer's health for any vitality they received
        uint16 maxHealth = AdventurerLib.getMaxHealth(adventurer.stats);
        adventurer.health += maxHealth - AdventurerConstants.STARTING_HEALTH;

        // flag adventurer as mutated so it gets saved at end of execution
        adventurer.mutated = true;
    }

    /// Equip Items
    /// @notice Equips items to the adventurer and returns the items that were unequipped as a result.
    /// @dev This function is called when items are equipped to the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param itemsToEquip An array of uint8 representing the items to be equipped.
    /// @param isNewlyPurchased A bool representing whether the items are newly purchased.
    /// @return An array of uint8 representing the items that were unequipped as a result of equipping the items.
    function _equipItems(
        Types.Adventurer memory adventurer,
        Types.Bag memory bag,
        uint256 adventurerId,
        uint8[] memory itemsToEquip,
        bool isNewlyPurchased
    ) public view returns (uint8[] memory) {
        // mutable array from returning items that were unequipped as a result of equipping the items
        // TODO: This was converted with changes, review later
        uint8[] memory unequippedItemsTemp = new uint8[](itemsToEquip.length);
        uint16 unequippedItemsCount = 0;

        // for each item we need to equip
        for (uint256 index = 0; index < itemsToEquip.length; index++) {
            // get the item id
            uint8 itemId = itemsToEquip[index];

            // assume we won't need to unequip an item to equip new one
            uint8 unequippedItemId = 0;

            if (isNewlyPurchased) {
                // assert adventurer does not already own the item
                LibGameUtils._assertItemNotOwned(adventurer, bag, itemId);

                // create new item, equip it, and record if we need unequipped an item
                Types.Item memory newItem = ItemLib.newItem(itemId);
                unequippedItemId = _equipItem(adventurer, bag, adventurerId, newItem);
            } else {
                // otherwise item is being equipped from bag
                // so remove it from bag, equip it, and record if we need to unequip an item
                Types.Item memory itemFromBag = bag.removeItem(itemId);
                unequippedItemId = _equipItem(adventurer, bag, adventurerId, itemFromBag);
            }

            // if an item was unequipped
            if (unequippedItemId != 0) {
                // add it to our return array so we can emit these in events
                unequippedItemsTemp[unequippedItemsCount++] = unequippedItemId;
            }
        }

        // create a new array to store the items that were unequipped
        uint8[] memory unequippedItems = new uint8[](unequippedItemsCount);
        for (uint256 index = 0; index < unequippedItemsCount; index++) {
            unequippedItems[index] = unequippedItemsTemp[index];
        }

        return unequippedItems;
    }

    /// Equip Item
    /// @notice Equips a specific item to the adventurer, and if there's an item already equipped in that slot, it's moved to the bag.
    /// @dev This function is called when an item is equipped to the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param item The primitive item to be equipped.
    /// @return The ID of the item that has been unequipped.
    function _equipItem(
        Types.Adventurer memory adventurer,
        Types.Bag memory bag,
        uint256 adventurerId,
        Types.Item memory item
    ) internal view returns (uint8) {
        // get the item currently equipped to the slot the item is being equipped to
        Types.Slot slot = LootLib.getSlot(item.id);
        Types.Item memory unequippingItem = adventurer.equipment.getItemAtSlot(slot);

        // if the item exists
        if (unequippingItem.id != 0) {
            // put it into the adventurer's bag
            bag.addItem(unequippingItem);

            // if the item was providing a stat boosts, remove it
            if (unequippingItem.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
                LibGameUtils._removeItemStatBoost(adventurer, adventurerId, unequippingItem);
            }
        }

        // equip item
        adventurer.equipment.equip(item);

        // if item being equipped has stat boosts unlocked, apply it to adventurer
        if (item.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            LibGameUtils._applyItemStatBoost(adventurer, adventurerId, item);
        }

        // return the item being unequipped for events
        return unequippingItem.id;
    }

    /// Process Level Up
    /// @notice Processes the level up event and returns the adventurer.
    /// @dev This function is called when the adventurer levels up.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param previousLevel A uint8 representing the previous level of the adventurer.
    /// @param newLevel A uint8 representing the new level of the adventurer.
    function _processLevelUp(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 previousLevel,
        uint8 newLevel
    ) public {
        uint64 currentLevelSeed = LibGameUtils._getLevelSeed(adventurerId);

        // if adventurer is leveling up from the starter beast
        if (previousLevel == 1) {
            // emit leveled up event
            LibGameEvents._eventAdventurerLeveledUp(adventurer, adventurerId, previousLevel, newLevel);

            // if the network we're running on supports vrf
            if (LibGameUtils._networkSupportsVRF()) {
                // else contract is running on mainnet or sepolia
                // check to see if we have vrf seed for the next level
                if (currentLevelSeed != 0) {
                    // process initial entropy which will reveal starting stats and emit starting market
                    LibGameActions.revealStartingStats(adventurer, adventurerId, currentLevelSeed);
                    // emit UpgradesAvailable event
                    LibGameEvents._eventUpgradesAvailable(adventurer, adventurerId);
                } else {
                    // if we're leveling up from the starter beast and we don't have starting entropy yet
                    // it may be because we didn't request it due to the player setting the delay_stat_reveal option
                    bool delayStatReveal = LibGameUtils._loadAdventurerMetadata(adventurerId).delayStatReveal;
                    if (delayStatReveal) {
                        // if so, request vrf
                        _requestRandomness(uint64(adventurerId), adventurerId, 0);
                    }
                }
            } else {
                // generate local randomness instead of requesting vrf
                LibGameActions.processNewLevelSeed(
                    address(this),
                    adventurer,
                    adventurerId,
                    AdventurerLib.getSimpleEntropy(adventurer.xp, adventurerId),
                    0
                );
            }
        } else if (newLevel > previousLevel) {
            // if this is any level up beyond the starter beast
            if (LibGameUtils._networkSupportsVRF()) {
                // zero out level seed to freeze game state till vrf comes back
                LibGameUtils._setLevelSeed(adventurerId, 0);

                // request new entropy
                _requestRandomness(currentLevelSeed, adventurerId, 0);

                // emit RequestedLevelSeed event to let clients know the contract is fetching new entropy
                LibGameEvents._eventRequestedLevelSeed(adventurerId, currentLevelSeed);
            } else {
                // if contract is running on katana, we don't do full vrf, and instead use basic entropy which is hash of adventurer id and xp
                LibGameActions.processNewLevelSeed(
                    address(this),
                    adventurer,
                    adventurerId,
                    AdventurerLib.getSimpleEntropy(adventurer.xp, adventurerId),
                    0
                );
            }

            // emit the leveled up event
            LibGameEvents._eventAdventurerLeveledUp(adventurer, adventurerId, previousLevel, newLevel);
        }
    }

    /// Request Randomness
    /// @notice Requests randomness for the adventurer and emits an event.
    /// @dev This function is called when the randomness for VRF is received.
    /// @param seed A uint64 representing the seed for the randomness.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param itemSpecials A uint8 representing the item specials.
    function _requestRandomness(
        uint64 seed,
        uint256 adventurerId,
        uint8 itemSpecials
    ) internal {
        // TODO: Implement oracle here
//        address randomnessAddress = gs().randomnessContractAddress;
//
//
//        // Request the randomness
//        IRandomness randomnessDispatcher = IRandomness(randomnessAddress);
//
//        // Get base vrf callback fee
//        uint128 maxCallbackFeeBase = _getVrfMaxCallbackFee();

        // Get adventurer specific vrf callback fee
        uint128 playerVrfAllowance = gs().playerVrfAllowance[adventurerId];

//        // Calculate total callback fee
//        uint128 maxCallbackFeeTotal = maxCallbackFeeBase + playerVrfAllowance;
//
//        bytes memory requestData = abi.encode(adventurerId, uint256(itemSpecials));
//
//        // Request the randomness
//        randomnessDispatcher.requestRandom(
//            seed,
//            address(this),
//            maxCallbackFeeTotal,
//            PRAGMA_PUBLISH_DELAY,
//            PRAGMA_NUM_WORDS,
//            requestData
//        );

        // zero out player vrf allowance
        if (playerVrfAllowance != 0) {
            gs().playerVrfAllowance[adventurerId] = 0;
        }
    }

    // @notice Grants XP to items currently equipped by an adventurer, and processes any level ups.//
    // @dev This function does three main things:
    //   1. Iterates through each of the equipped items for the given adventurer.
    //   2. Increases the XP for the equipped item. If the item levels up, it processes the level up and updates the item.
    //   3. If any items have leveled up, emits an `ItemsLeveledUp` event.//
    // @param self The contract's state reference.
    // @param adventurer Reference to the adventurer's state.
    // @param adventurerId Unique identifier for the adventurer.
    // @param xpAmount Amount of XP to grant to each equipped item.
    // @return Array of items that leveled up.
    function _grantXpToEquippedItems(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint16 xpAmount
    ) public returns (Types.ItemLeveledUp[] memory) {
        // initialize an array to store items that leveled up
        Types.ItemLeveledUp[] memory itemsLeveledUp = new Types.ItemLeveledUp[](adventurer.getEquippedItems().length);
        Types.Item[] memory equippedItems = adventurer.getEquippedItems();
        uint256 itemsLeveledUpCount = 0;

        for (uint256 index = 0; index < equippedItems.length; index++) {
            // get item
            Types.Item memory item = equippedItems[index];

            // get item slot
            Types.Slot itemSlot = LootLib.getSlot(item.id);

            // increase item xp and record previous and new level
            (uint8 previousLevel, uint8 newLevel) = adventurer.equipment.increaseItemXPAtSlot(
                itemSlot,
                xpAmount
            );

            // if item leveled up
            if (newLevel > previousLevel) {
                // process level up
                Types.ItemLeveledUp memory updatedItem = _processItemLevelUp(
                    adventurer,
                    adventurerId,
                    adventurer.equipment.getItemAtSlot(itemSlot),
                    previousLevel,
                    newLevel
                );

                // add item to list of items that leveled up to be emitted in event
                itemsLeveledUp[itemsLeveledUpCount] = updatedItem;
                itemsLeveledUpCount++;
            }
        }

        // TODO: Use this for other cases
        // Resize the itemsLeveledUp array to the correct size
        assembly {
            mstore(itemsLeveledUp, itemsLeveledUpCount)
        }

        return itemsLeveledUp;
    }

    /// Process Item Level Up
    /// @notice Processes the level up for an item and returns the updated item.
    /// @dev This function is called when an item levels up.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param item A reference to the item.
    /// @param previousLevel A uint8 representing the previous level of the item.
    /// @param newLevel A uint8 representing the new level of the item.
    /// @return ItemLeveledUp The updated item.
    function _processItemLevelUp(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.Item memory item,
        uint8 previousLevel,
        uint8 newLevel
    ) internal returns (Types.ItemLeveledUp memory) {
        // if item reached max greatness level
        if (newLevel == AdventurerConstants.ITEM_MAX_GREATNESS) {
            // adventurer receives a bonus stat upgrade point
            adventurer.increaseStatUpgradesAvailable(AdventurerConstants.MAX_GREATNESS_STAT_BONUS);
        }

        // check if item unlocked specials as part of level up
        (bool suffixUnlocked, bool prefixesUnlocked) = AdventurerLib.unlockedSpecials(previousLevel, newLevel);

        // get item specials seed
        Types.SpecialPowers memory specials;
        uint16 itemSpecialsSeed = LibGameUtils._getItemSpecialsSeed(adventurerId);
        if (itemSpecialsSeed != 0) {
            specials = LootLib.getSpecials(item.id, item.getGreatness(), itemSpecialsSeed);
        } else {
            specials = Types.SpecialPowers ({ special1 : 0, special2 : 0, special3 : 0 });
        }

        // if specials were unlocked
        if (suffixUnlocked || prefixesUnlocked) {
            // check if we already have the vrf seed for the item specials
            if (itemSpecialsSeed == 0) {
                // if suffix was unlocked, apply stat boosts for suffix special to adventurer
                if (suffixUnlocked) {
                    // apply stat boosts for suffix special to adventurer
                    adventurer.stats.applySuffixBoost(specials.special1);
                    // apply health boost for any vitality gained (one time event)
                    adventurer.applyHealthBoostFromVitalityUnlock(specials);
                }
            } else {
                // if the contract doesn't have an item specials seed from vrf yet
                // we need to request one but only once so we use a flag to ensure we only request for first item
                if (!adventurer.awaitingItemSpecials) {
                    adventurer.awaitingItemSpecials = true;

                    LibGameEvents._eventRequestedItemSpecialsSeed(adventurerId, gs().randomnessContractAddress);

                    if (LibGameUtils._networkSupportsVRF()) {
                        _requestRandomness(uint64(adventurerId), adventurerId, 1);
                    } else {
                        // if we are running on a network that doesn't support vrf
                        // we generate a basic seed using item.xp + item.id
                        uint16 newItemSpecialsSeed = item.xp + item.id;

                        // set the seed in the contract
                        LibGameUtils._setItemSpecialsSeed(adventurerId, newItemSpecialsSeed);

                        // get specials for the item
                        specials = LootLib.getSpecials(item.id, item.getGreatness(), itemSpecialsSeed);

                        // if suffix was unlocked, apply stat boosts for suffix special to adventurer
                        if (suffixUnlocked) {
                            // apply stat boosts for suffix special to adventurer
                            adventurer.stats.applySuffixBoost(specials.special1);
                            // apply health boost for any vitality gained (one time event)
                            adventurer.applyHealthBoostFromVitalityUnlock(specials);
                        }
                    }
                }
            }
        }

        return Types.ItemLeveledUp({
            itemId: item.id,
            previousLevel: previousLevel,
            newLevel: newLevel,
            suffixUnlocked: suffixUnlocked,
            prefixesUnlocked: prefixesUnlocked,
            specials: specials
        });
    }

    /// Beast Attack (Internal)
    /// @notice Handles attacks by a beast on an adventurer
    /// @dev This function determines a random attack location on the adventurer, retrieves armor and specials from that location, processes the beast attack, and deducts the damage from the adventurer's health.
    /// @param adventurer The adventurer being attacked
    /// @param adventurerId The unique identifier of the adventurer
    /// @param beast The beast that is attacking
    /// @param beastSeed The seed associated with the beast
    /// @param criticalHitRnd A random value used to determine whether a critical hit was made
    /// @return Returns a BattleDetails object containing details of the beast's attack, including the seed, beast ID, combat specifications of the beast, total damage dealt, whether a critical hit was made, and the location of the attack on the adventurer.
    function _beastAttack(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.Beast memory beast,
        uint32 beastSeed,
        uint8 criticalHitRnd,
        uint8 attackLocationRnd,
        bool isAmbush
    ) public view returns (IGameEvents.BattleDetails memory) {
        // beasts attack random location on adventurer
        Types.Slot attackLocation = AdventurerLib.getAttackLocation(attackLocationRnd);

        // get armor at attack location
        Types.Item memory armor = adventurer.equipment.getItemAtSlot(attackLocation);

        // get armor specials
        Types.SpecialPowers memory armorSpecials = LootLib.getSpecials(
            armor.id,
            armor.getGreatness(),
            LibGameUtils._getItemSpecialsSeed(adventurerId)
        );

        // process beast attack
        (Types.CombatResult memory combatResult,) = adventurer.defend(
            beast,
            armor,
            armorSpecials,
            attackLocationRnd,
            isAmbush
        );

        // deduct damage taken from adventurer's health
        adventurer.decreaseHealth(combatResult.totalDamage);

        // return beast battle details
        return IGameEvents.BattleDetails({
            seed: beastSeed,
            id: beast.id,
            beastSpecs: beast.combatSpec,
            damage: combatResult.totalDamage,
            criticalHit: combatResult.criticalHitBonus > 0,
            location: CombatLib.slotToU8(attackLocation)
        });
    }

    /// Process Adventurer Death
    /// @notice Processes the death of an adventurer and emits an event.
    /// @dev This function is called when an adventurer dies.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param beastId A uint8 representing the ID of the beast that killed the adventurer.
    /// @param obstacleId A uint8 representing the ID of the obstacle that killed the adventurer.
    function _processAdventurerDeath(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 beastId,
        uint8 obstacleId,
        bool killedByOldAge
    ) public {
        uint64 levelSeed = LibGameUtils._getLevelSeed(adventurerId);
        IGameEvents.AdventurerState memory adventurerState = IGameEvents.AdventurerState({
            owner: LibGameUtils._getOwner(adventurerId),
            adventurerId: adventurerId,
            levelSeed: levelSeed,
            adventurer: adventurer
        });

        IGameEvents.DeathDetails memory deathDetails = IGameEvents.DeathDetails({
            killedByBeast: beastId,
            killedByObstacle: obstacleId,
            killedByOldAge: killedByOldAge
        });

        _setDeathDate(adventurerId);

        LibGameEvents._eventAdventurerDied(adventurerState, deathDetails);

        // and adventurer got a top score
        if (_isTopScore(adventurer.xp)) {
            // update the leaderboard
            _updateLeaderboard(adventurerId, adventurer);
        }
    }

    function _setDeathDate(uint256 adventurerId) internal {
        Types.AdventurerMetadata memory adventurerMeta = gs().adventurerMeta[adventurerId];
        adventurerMeta.deathDate = uint64(block.timestamp);
        gs().adventurerMeta[adventurerId] = adventurerMeta;
    }

    function _isTopScore(uint16 score) internal view returns (bool) {
        return score > gs().leaderboard.third.xp;
    }

    /// Update Leaderboard
    /// @notice Updates the leaderboard and emits an event.
    /// @dev This function is called when the leaderboard is updated.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param adventurer A reference to the adventurer.
    function _updateLeaderboard(uint256 adventurerId, Types.Adventurer memory adventurer) internal {
        Types.Leaderboard memory leaderboard = gs().leaderboard;

        // create a score struct for the players score
        Types.Score memory playerScore = Types.Score({
            adventurerId: uint64(adventurerId),
            xp: adventurer.xp,
            gold: adventurer.gold
        });

        uint8 playerRank = 0;

        // shift leaderboard based on players placement
        if (playerScore.xp > leaderboard.first.xp) {
            leaderboard.third = leaderboard.second;
            leaderboard.second = leaderboard.first;
            leaderboard.first = playerScore;
            playerRank = 1;
        } else if (playerScore.xp > leaderboard.second.xp) {
            leaderboard.third = leaderboard.second;
            leaderboard.second = playerScore;
            playerRank = 2;
        } else if (playerScore.xp > leaderboard.third.xp) {
            leaderboard.third = playerScore;
            playerRank = 3;
        }

        // store rank at death so this can be used for future onchain fun
        _recordAdventurerRankAtDeath(adventurerId, playerRank);

        // emit new high score event
        LibGameEvents._eventNewHighScore(adventurerId, adventurer, playerRank);

        // save leaderboard
        gs().leaderboard = leaderboard;
    }

    /// Set Adventurer Rank at Death (internal)
    /// @notice Allows an adventurer to set their rank at death.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param rankAtDeath A uint8 representing the rank at death of the adventurer.
    function _recordAdventurerRankAtDeath(uint256 adventurerId, uint8 rankAtDeath) internal {
        Types.AdventurerMetadata memory adventurerMeta = LibGameUtils._loadAdventurerMetadata(adventurerId);
        adventurerMeta.rankAtDeath = rankAtDeath;
        gs().adventurerMeta[adventurerId] = adventurerMeta;
    }
}