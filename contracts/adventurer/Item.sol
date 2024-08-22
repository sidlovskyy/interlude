// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../loot/LootConstants.sol";

library ItemLib {
    uint8 internal constant MAX_GREATNESS = 20;
    uint8 internal constant MAX_PACKABLE_ITEM_ID = 127;
    uint16 internal constant MAX_PACKABLE_XP = 511;
    uint16 internal constant MAX_ITEM_XP = 400;

    struct Item {
        uint8 id;
        uint16 xp;
    }

    /// @notice creates a new Item with the given id
    /// @param itemId the id of the item
    /// @return the new Item
    function newItem(uint8 itemId) external pure returns (Item memory) {
        return Item(itemId, 0);
    }

    /// @notice checks if the item is a jewelery
    /// @param item the Item to check
    /// @return bool: true if the item is a jewelery, false otherwise
    function isJewelry(Item memory item) external pure returns (bool) {
        return (item.id == ItemId.BronzeRing ||
            item.id == ItemId.SilverRing ||
            item.id == ItemId.GoldRing ||
            item.id == ItemId.PlatinumRing ||
            item.id == ItemId.TitaniumRing ||
            item.id == ItemId.Necklace ||
            item.id == ItemId.Amulet ||
            item.id == ItemId.Pendant);
    }

    /// @notice increases the xp of an item
    /// @param item: the Item to increase the xp of
    /// @param amount: the amount to increase the xp by
    function increaseXp(
        Item memory item,
        uint16 amount
    ) external pure returns (uint8 previousLevel, uint8 newLevel) {
        previousLevel = getGreatness(item);
        if (item.xp + amount > MAX_ITEM_XP) {
            item.xp = MAX_ITEM_XP;
        } else {
            item.xp += amount;
        }
        newLevel = getGreatness(item);
    }

    /// @notice gets the greatness of an item
    /// @param item the Item to get the greatness of
    /// @return uint8: the greatness of the item
    function getGreatness(Item memory item) public pure returns (uint8) {
        if (item.xp == 0) {
            return 1;
        } else {
            uint8 level = sqrt(item.xp);
            return level > MAX_GREATNESS ? MAX_GREATNESS : level;
        }
    }

    // TODO: Use SafeMath
    function sqrt(uint16 x) internal pure returns (uint8) {
        uint16 z = (x + 1) / 2;
        uint16 y = x;
        while (z < y) {
            y = z;
            z = uint16((x / z + z) / 2);
        }
        return uint8(y);
    }
}
