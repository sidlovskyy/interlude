// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./LibStorage.sol";

import {Types} from "./Types.sol";

import {LootLib} from "./loot/LootLib.sol";
import {LootSettings} from "./loot/LootConstants.sol";

import {BagLib} from "./adventurer/Bag.sol";
import {ItemLib} from "./adventurer/Item.sol";
import {StatsLib} from "./adventurer/Stats.sol";
import {EquipmentLib} from "./adventurer/Equipment.sol";
import {AdventurerLib} from "./adventurer/Adventurer.sol";
import {AdventurerConstants} from "./adventurer/constants/AdventurerConstants.sol";

import {GameConstants} from "./game/GameConstants.sol";

import {LibGameUtils} from "./LibGameUtils.sol";
import {LibGameEvents} from "./LibGameEvents.sol";

import {LibCommonActions} from "./LibCommonActions.sol";

library LibItemsActions {
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;

    function gs() internal pure returns (GameStorage storage) {
        return LibStorage.gameStorage();
    }

    function gameConstants() internal pure returns (GamesConstants storage) {
        return LibStorage.gameConstants();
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
    ) internal view returns (uint8[] memory) {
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
    ) internal returns (Types.ItemLeveledUp[] memory) {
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
                        LibCommonActions._requestRandomness(uint64(adventurerId), adventurerId, 1);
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
}