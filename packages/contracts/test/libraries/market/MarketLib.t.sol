// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {LootSettings, ItemId} from  "../../../contracts/libraries/loot/LootConstants.sol";
import {MarketLib} from  "../../../contracts/libraries/market/MarketLib.sol";

contract MarketLibTest is Test {
    function test_is_item_available() public pure {
        uint8[] memory marketInventory = new uint8[](10);
        marketInventory[0] = ItemId.Wand;
        marketInventory[1] = ItemId.Book;
        marketInventory[2] = ItemId.Katana;
        marketInventory[3] = ItemId.GhostWand;
        marketInventory[4] = ItemId.DivineHood;
        marketInventory[5] = ItemId.DivineSlippers;
        marketInventory[6] = ItemId.DivineGloves;
        marketInventory[7] = ItemId.ShortSword;
        marketInventory[8] = ItemId.GoldRing;
        marketInventory[9] = ItemId.Necklace;

        bool available = MarketLib.isItemAvailable(marketInventory, ItemId.Katana);
        assertTrue(available, "item should be available");
    }

    function test_get_id() public pure {
        // test lower end of uint64
        for (uint64 i = 0; i < 1000; i++) {
            // get market item id
            uint8 itemId = MarketLib.getId(i);
            // assert item id is within range of items
            assertTrue(itemId != 0 && itemId <= LootSettings.NUM_ITEMS, "offset out of bounds");
        }

        // test upper end of uint64
        for (uint64 i = type(uint64).max - 10; i < type(uint64).max; i++) {
            // get market item id
            uint256 itemId = MarketLib.getId(i);
            // assert item id is within range of items
            assertTrue(itemId != 0 && itemId <= LootSettings.NUM_ITEMS, "offset out of bounds");
        }
    }

    function test_get_price() public pure {
        uint256 t1Price = MarketLib.getPrice(Types.Tier.T1);
        assertEq(t1Price, (6 - 1) * MarketLib.TIER_PRICE, "t1 price");

        uint256 t2Price = MarketLib.getPrice(Types.Tier.T2);
        assertEq(t2Price, (6 - 2) * MarketLib.TIER_PRICE, "t2 price");

        uint256 t3Price = MarketLib.getPrice(Types.Tier.T3);
        assertEq(t3Price, (6 - 3) * MarketLib.TIER_PRICE, "t3 price");

        uint256 t4Price = MarketLib.getPrice(Types.Tier.T4);
        assertEq(t4Price, (6 - 4) * MarketLib.TIER_PRICE, "t4 price");

        uint256 t5Price = MarketLib.getPrice(Types.Tier.T5);
        assertEq(t5Price, (6 - 5) * MarketLib.TIER_PRICE, "t5 price");
    }

    function test_get_available_items_check_duplicates() public pure {
        uint64 marketSeed = 12345;
        uint8 marketSize = 100;

        // get items from the market
        uint8[] memory marketItems = MarketLib.getAvailableItems(marketSeed, marketSize);

        for (uint16 itemIndex = 0; itemIndex < marketItems.length; itemIndex++) {
            uint8 item = marketItems[itemIndex];

            // and verify the item is not a duplicate
            for (uint16 duplicateCheckIndex = itemIndex + 1; duplicateCheckIndex < marketItems.length; duplicateCheckIndex++) {
                assertTrue(item != marketItems[duplicateCheckIndex], "duplicate item id");
            }
        }
    }

    function test_get_available_items_count() public pure {
        uint64 marketSeed = 12345;
        uint8 marketSize = 1;

        uint8[] memory inventory = MarketLib.getAvailableItems(marketSeed, marketSize);
        assertEq(inventory.length, marketSize, "inventory size should be 1");

        marketSize = 2;
        inventory = MarketLib.getAvailableItems(marketSeed, marketSize);
        assertEq(inventory.length, marketSize, "inventory size should be 2");

        marketSize = 10;
        inventory = MarketLib.getAvailableItems(marketSeed, marketSize);
        assertEq(inventory.length, marketSize, "inventory size should be 10");

        marketSize = 100;
        inventory = MarketLib.getAvailableItems(marketSeed, marketSize);
        assertEq(inventory.length, marketSize, "inventory size should be 100");

        // test max uint8 market size
        // should return all items which is 101 (NUM_ITEMS)
        marketSize = 255;
        inventory = MarketLib.getAvailableItems(marketSeed, marketSize);
        assertEq(inventory.length, LootSettings.NUM_ITEMS, "inventory size should be 101");
    }

    function test_get_available_items_ownership() public pure {
        uint64 marketSeed = 12345;
        uint8 marketSize = 21;

        uint8[] memory inventory = MarketLib.getAvailableItems(marketSeed, marketSize);
        assertEq(inventory.length, marketSize, "incorrect number of items");

        // iterate over the items on the market
        for (uint32 itemCount = 0; itemCount < marketSize; itemCount++) {
            uint8 itemId = inventory[itemCount];
            assertTrue(itemId != 0 && itemId <= LootSettings.NUM_ITEMS, "item id out of range");

            bool available = MarketLib.isItemAvailable(inventory, itemId);
            assertTrue(available, "item should be available");
        }
    }

    function test_get_available_items_ownership_multi_level8() public pure {
        uint64 marketSeed = 12345;
        uint8 marketSize = 255;

        uint8[] memory inventory = MarketLib.getAvailableItems(marketSeed, marketSize);
        assertEq(inventory.length, LootSettings.NUM_ITEMS, "incorrect number of items");

        for (uint32 itemCount = 0; itemCount < inventory.length; itemCount++) {
            // get item id and assert it's within range
            uint8 itemId = inventory[itemCount];
            assertTrue(itemId != 0 && itemId <= LootSettings.NUM_ITEMS, "item id out of range");

            bool available = MarketLib.isItemAvailable(inventory, itemId);
            assertTrue(available, "item should be available");
        }
    }

    function test_get_market_seed_and_offset() public pure {
        for (uint8 i = 1; i < 255; i++) {
            uint64 adventurerEntropy = i;

            (, uint64 marketOffset) = MarketLib.getMarketSeedAndOffset(adventurerEntropy);

            // assert market offset is within range of items
            assertTrue(marketOffset != 0 && marketOffset < LootSettings.NUM_ITEMS, "offset out of bounds");
        }
    }

    function test_get_all_items() public pure {
        uint8[] memory items = MarketLib.getAllItems();
        assertEq(items.length, LootSettings.NUM_ITEMS, "incorrect number of items");

        // verify item array contains numbers 1 through 101
        for (uint256 i = 0; i < items.length; i++) {
            uint256 itemId = items[i];
            assertEq(itemId, i + 1, "item id out of range");
        }
    }

    function test_unique_market() public pure {
        for (uint64 i = 0; i <= 101; i++) {
            uint64 seed = i;
            (uint64 marketSeed, uint8 offset) = MarketLib.getMarketSeedAndOffset(seed);
            uint8 item1 = MarketLib.getId(marketSeed);
            uint8 item2 = MarketLib.getId(marketSeed + offset);
            uint8 item3 = MarketLib.getId(marketSeed + uint64(offset) * 2);
            uint8 item4 = MarketLib.getId(marketSeed + uint64(offset) * 3);

            assertTrue(item1 != item2, "item1 and item2 are same");
            assertTrue(item1 != item3, "item1 and item3 are same");
            assertTrue(item1 != item4, "item1 and item4 are same");
            assertTrue(item2 != item3, "item2 and item3 are same");
            assertTrue(item2 != item4, "item2 and item4 are same");
            assertTrue(item3 != item4, "item3 and item4 are same");
        }
    }
}