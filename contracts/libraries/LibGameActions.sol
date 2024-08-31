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
    ) internal {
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
}