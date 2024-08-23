// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./Item.sol";
import "../loot/LootConstants.sol";

library BagLib {
    using ItemLib for ItemLib.Item;

    error ItemNotInBagError();
    error BagIsFullError();
    error ItemIdCannotBeZeroError();

    // Bag is used for storing gear not equipped to the adventurer
    // Bag is a fixed at 15 items to fit in a felt252
    struct Bag {
        ItemLib.Item item1;
        ItemLib.Item item2;
        ItemLib.Item item3;
        ItemLib.Item item4;
        ItemLib.Item item5;
        ItemLib.Item item6;
        ItemLib.Item item7;
        ItemLib.Item item8;
        ItemLib.Item item9;
        ItemLib.Item item10;
        ItemLib.Item item11;
        ItemLib.Item item12;
        ItemLib.Item item13;
        ItemLib.Item item14;
        ItemLib.Item item15;
        bool mutated;
    }

    // @notice Creates a new instance of the Bag
    // @return The instance of the Bag
    function newBag() public pure returns (Bag memory) {
        return
            Bag({
                item1: ItemLib.Item(0, 0),
                item2: ItemLib.Item(0, 0),
                item3: ItemLib.Item(0, 0),
                item4: ItemLib.Item(0, 0),
                item5: ItemLib.Item(0, 0),
                item6: ItemLib.Item(0, 0),
                item7: ItemLib.Item(0, 0),
                item8: ItemLib.Item(0, 0),
                item9: ItemLib.Item(0, 0),
                item10: ItemLib.Item(0, 0),
                item11: ItemLib.Item(0, 0),
                item12: ItemLib.Item(0, 0),
                item13: ItemLib.Item(0, 0),
                item14: ItemLib.Item(0, 0),
                item15: ItemLib.Item(0, 0),
                mutated: false
            });
    }

    // @notice Retrieves an item from the bag by its id
    // @dev If the item with the specified id is not in the bag, it throws an error
    // @param self The instance of the Bag
    // @param itemId The id of the item to be retrieved
    // @return The item from the bag with the specified id
    function getItem(
        BagLib.Bag memory bag,
        uint8 itemId
    ) public pure returns (ItemLib.Item memory) {
        if (bag.item1.id == itemId) {
            return bag.item1;
        } else if (bag.item2.id == itemId) {
            return bag.item2;
        } else if (bag.item3.id == itemId) {
            return bag.item3;
        } else if (bag.item4.id == itemId) {
            return bag.item4;
        } else if (bag.item5.id == itemId) {
            return bag.item5;
        } else if (bag.item6.id == itemId) {
            return bag.item6;
        } else if (bag.item7.id == itemId) {
            return bag.item7;
        } else if (bag.item8.id == itemId) {
            return bag.item8;
        } else if (bag.item9.id == itemId) {
            return bag.item9;
        } else if (bag.item10.id == itemId) {
            return bag.item10;
        } else if (bag.item11.id == itemId) {
            return bag.item11;
        } else if (bag.item12.id == itemId) {
            return bag.item12;
        } else if (bag.item13.id == itemId) {
            return bag.item13;
        } else if (bag.item14.id == itemId) {
            return bag.item14;
        } else if (bag.item15.id == itemId) {
            return bag.item15;
        } else {
            revert ItemNotInBagError();
        }
    }

    // @notice Adds a new item to the bag
    // @param self The instance of the Bag
    // @param adventurer The instance of the Adventurer
    // @param itemId The id of the item to be added
    // TODO: Adventurer is removed from parameters here
    function addNewItem(BagLib.Bag memory bag, uint8 itemId) external pure {
        ItemLib.Item memory item = ItemLib.newItem(itemId);
        addItem(bag, item);
    }

    // @notice Adds an item to the bag
    // @dev If the bag is full, it throws an error
    // @param self The instance of the Bag
    // @param item The item to be added to the bag
    function addItem(BagLib.Bag memory bag, ItemLib.Item memory item) public pure {
        if (item.id == 0) revert ItemIdCannotBeZeroError();

        if (bag.item1.id == 0) {
            bag.item1 = item;
        } else if (bag.item2.id == 0) {
            bag.item2 = item;
        } else if (bag.item3.id == 0) {
            bag.item3 = item;
        } else if (bag.item4.id == 0) {
            bag.item4 = item;
        } else if (bag.item5.id == 0) {
            bag.item5 = item;
        } else if (bag.item6.id == 0) {
            bag.item6 = item;
        } else if (bag.item7.id == 0) {
            bag.item7 = item;
        } else if (bag.item8.id == 0) {
            bag.item8 = item;
        } else if (bag.item9.id == 0) {
            bag.item9 = item;
        } else if (bag.item10.id == 0) {
            bag.item10 = item;
        } else if (bag.item11.id == 0) {
            bag.item11 = item;
        } else if (bag.item12.id == 0) {
            bag.item12 = item;
        } else if (bag.item13.id == 0) {
            bag.item13 = item;
        } else if (bag.item14.id == 0) {
            bag.item14 = item;
        } else if (bag.item15.id == 0) {
            bag.item15 = item;
        } else {
            revert BagIsFullError();
        }

        // flag bag as being mutated
        bag.mutated = true;
    }

    // @notice Removes an item from the bag by its id
    // @param self The instance of the Bag
    // @param itemId The id of the item to be removed
    // @return The item that was removed from the bag
    function removeItem(
        Bag memory bag,
        uint8 itemId
    ) external pure returns (ItemLib.Item memory) {
        ItemLib.Item memory removedItem = getItem(bag, itemId);

        if (bag.item1.id == itemId) {
            bag.item1.id = 0;
            bag.item1.xp = 0;
        } else if (bag.item2.id == itemId) {
            bag.item2.id = 0;
            bag.item2.xp = 0;
        } else if (bag.item3.id == itemId) {
            bag.item3.id = 0;
            bag.item3.xp = 0;
        } else if (bag.item4.id == itemId) {
            bag.item4.id = 0;
            bag.item4.xp = 0;
        } else if (bag.item5.id == itemId) {
            bag.item5.id = 0;
            bag.item5.xp = 0;
        } else if (bag.item6.id == itemId) {
            bag.item6.id = 0;
            bag.item6.xp = 0;
        } else if (bag.item7.id == itemId) {
            bag.item7.id = 0;
            bag.item7.xp = 0;
        } else if (bag.item8.id == itemId) {
            bag.item8.id = 0;
            bag.item8.xp = 0;
        } else if (bag.item9.id == itemId) {
            bag.item9.id = 0;
            bag.item9.xp = 0;
        } else if (bag.item10.id == itemId) {
            bag.item10.id = 0;
            bag.item10.xp = 0;
        } else if (bag.item11.id == itemId) {
            bag.item11.id = 0;
            bag.item11.xp = 0;
        } else if (bag.item12.id == itemId) {
            bag.item12.id = 0;
            bag.item12.xp = 0;
        } else if (bag.item13.id == itemId) {
            bag.item13.id = 0;
            bag.item13.xp = 0;
        } else if (bag.item14.id == itemId) {
            bag.item14.id = 0;
            bag.item14.xp = 0;
        } else if (bag.item15.id == itemId) {
            bag.item15.id = 0;
            bag.item15.xp = 0;
        } else {
            revert ItemNotInBagError();
        }

        // flag bag as being mutated
        bag.mutated = true;

        // return the removed item
        return removedItem;
    }

    // @notice Checks if the bag is full
    // @dev A bag is considered full if all item slots are occupied (id of the item is non-zero)
    // @param self The instance of the Bag
    // @return A boolean value indicating whether the bag is full
    function isFull(Bag memory bag) public pure returns (bool) {
        return (bag.item1.id != 0 &&
            bag.item2.id != 0 &&
            bag.item3.id != 0 &&
            bag.item4.id != 0 &&
            bag.item5.id != 0 &&
            bag.item6.id != 0 &&
            bag.item7.id != 0 &&
            bag.item8.id != 0 &&
            bag.item9.id != 0 &&
            bag.item10.id != 0 &&
            bag.item11.id != 0 &&
            bag.item12.id != 0 &&
            bag.item13.id != 0 &&
            bag.item14.id != 0 &&
            bag.item15.id != 0);
    }

    // @notice Checks if a specific item exists in the bag
    // @param self The Bag object in which to search for the item
    // @param item The id of the item to search for
    // @return A bool indicating whether the item is present in the bag
    function contains(
        Bag memory bag,
        uint8 itemId
    ) external pure returns (bool, ItemLib.Item memory) {
        if (itemId == 0) revert ItemIdCannotBeZeroError();
        if (bag.item1.id == itemId) {
            return (true, bag.item1);
        } else if (bag.item2.id == itemId) {
            return (true, bag.item2);
        } else if (bag.item3.id == itemId) {
            return (true, bag.item3);
        } else if (bag.item4.id == itemId) {
            return (true, bag.item4);
        } else if (bag.item5.id == itemId) {
            return (true, bag.item5);
        } else if (bag.item6.id == itemId) {
            return (true, bag.item6);
        } else if (bag.item7.id == itemId) {
            return (true, bag.item7);
        } else if (bag.item8.id == itemId) {
            return (true, bag.item8);
        } else if (bag.item9.id == itemId) {
            return (true, bag.item9);
        } else if (bag.item10.id == itemId) {
            return (true, bag.item10);
        } else if (bag.item11.id == itemId) {
            return (true, bag.item11);
        } else if (bag.item12.id == itemId) {
            return (true, bag.item12);
        } else if (bag.item13.id == itemId) {
            return (true, bag.item13);
        } else if (bag.item14.id == itemId) {
            return (true, bag.item14);
        } else if (bag.item15.id == itemId) {
            return (true, bag.item15);
        } else {
            return (false, ItemLib.Item(0, 0));
        }
    }

    // @notice Gets all the jewelry items in the bag
    // @param self The instance of the Bag
    // @return An array of all the jewelry items in the bag
    function getJewelry(
        Bag memory bag
    ) public pure returns (ItemLib.Item[] memory) {
        ItemLib.Item[] memory jewelry = new ItemLib.Item[](15);
        uint8 count = 0;

        if (bag.item1.isJewelry()) jewelry[count++] = bag.item1;
        if (bag.item2.isJewelry()) jewelry[count++] = bag.item2;
        if (bag.item3.isJewelry()) jewelry[count++] = bag.item3;
        if (bag.item4.isJewelry()) jewelry[count++] = bag.item4;
        if (bag.item5.isJewelry()) jewelry[count++] = bag.item5;
        if (bag.item6.isJewelry()) jewelry[count++] = bag.item6;
        if (bag.item7.isJewelry()) jewelry[count++] = bag.item7;
        if (bag.item8.isJewelry()) jewelry[count++] = bag.item8;
        if (bag.item9.isJewelry()) jewelry[count++] = bag.item9;
        if (bag.item10.isJewelry()) jewelry[count++] = bag.item10;
        if (bag.item11.isJewelry()) jewelry[count++] = bag.item11;
        if (bag.item12.isJewelry()) jewelry[count++] = bag.item12;
        if (bag.item13.isJewelry()) jewelry[count++] = bag.item13;
        if (bag.item14.isJewelry()) jewelry[count++] = bag.item14;
        if (bag.item15.isJewelry()) jewelry[count++] = bag.item15;

        ItemLib.Item[] memory result = new ItemLib.Item[](count);
        for (uint8 i = 0; i < count; i++) {
            result[i] = jewelry[i];
        }
        return result;
    }

    // @notice Gets the total greatness of all jewelry items in the bag
    // @param self The instance of the Bag
    // @return The total greatness of all jewelry items in the bag
    function getJewelryGreatness(Bag memory bag) external pure returns (uint8) {
        ItemLib.Item[] memory jewelry = getJewelry(bag);
        uint8 totalGreatness = 0;
        for (uint8 i = 0; i < jewelry.length; i++) {
            totalGreatness += jewelry[i].getGreatness();
        }
        return totalGreatness;
    }

    // @notice checks if the bag has any items with specials.
    // @param self The Bag to check for specials.
    // @return Returns true if bag has specials, false otherwise.
    function hasSpecials(Bag memory bag) external pure returns (bool) {
        return
            (bag.item1.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item2.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item3.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item4.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item5.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item6.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item7.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item8.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item9.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item10.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item11.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item12.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item13.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item14.getGreatness() >=
                LootSettings.SUFFIX_UNLOCK_GREATNESS) ||
            (bag.item15.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS);
    }
}
