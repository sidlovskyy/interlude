// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {ItemId} from  "../../../contracts/libraries/loot/LootConstants.sol";
import {ItemLib} from  "../../../contracts/libraries/adventurer/Item.sol";

contract ItemLibTest is Test {
    using ItemLib for Types.Item;

    function test_is_jewelry_simple() public pure {
        Types.Item memory item = ItemLib.newItem(ItemId.Book);
        assertTrue(!item.isJewelry(), "should not be jewelry");
    }

    function test_is_jewelry() public pure {
        for (uint8 itemIndex = 1; itemIndex <= 101; itemIndex++) {
            if (
                itemIndex == ItemId.BronzeRing ||
                itemIndex == ItemId.SilverRing ||
                itemIndex == ItemId.GoldRing ||
                itemIndex == ItemId.PlatinumRing ||
                itemIndex == ItemId.TitaniumRing ||
                itemIndex == ItemId.Necklace ||
                itemIndex == ItemId.Amulet ||
                itemIndex == ItemId.Pendant
            ) {
                assertTrue(ItemLib.newItem(itemIndex).isJewelry(), "should be jewelry");
            } else {
                assertTrue(!ItemLib.newItem(itemIndex).isJewelry(), "should not be jewelry");
            }
        }
    }

    function test_new_item() public pure {
        // Zero case
        Types.Item memory item = ItemLib.newItem(0);
        assertEq(item.id, 0, "id should be 0");
        assertEq(item.xp, 0, "xp should be 0");

        // Base case
        item = ItemLib.newItem(1);
        assertEq(item.id, 1, "id should be 1");
        assertEq(item.xp, 0, "xp should be 0");

        // Max uint8 case
        item = ItemLib.newItem(255);
        assertEq(item.id, 255, "id should be 255");
        assertEq(item.xp, 0, "xp should be 0");
    }

    function test_get_greatness() public pure {
        Types.Item memory item = Types.Item({ id: 1, xp: 0});

        // Test level 1 (0 XP)
        uint8 greatness = item.getGreatness();
        assertEq(greatness, 1, "greatness should be 1");

        // Test level 1 (1 XP)
        item.xp = 1;
        greatness = item.getGreatness();
        assertEq(greatness, 1, "greatness should be 1");

        // Test level 2 (4 XP)
        item.xp = 4;
        greatness = item.getGreatness();
        assertEq(greatness, 2, "greatness should be 2");

        // Test level 3 (9 XP)
        item.xp = 9;
        greatness = item.getGreatness();
        assertEq(greatness, 3, "greatness should be 3");

        // Test level 4 (16 XP)
        item.xp = 16;
        greatness = item.getGreatness();
        assertEq(greatness, 4, "greatness should be 4");

        // Test level 5 (25 XP)
        item.xp = 25;
        greatness = item.getGreatness();
        assertEq(greatness, 5, "greatness should be 5");

        // Test level 6 (36 XP)
        item.xp = 36;
        greatness = item.getGreatness();
        assertEq(greatness, 6, "greatness should be 6");

        // Test level 7 (49 XP)
        item.xp = 49;
        greatness = item.getGreatness();
        assertEq(greatness, 7, "greatness should be 7");

        // Test level 8 (64 XP)
        item.xp = 64;
        greatness = item.getGreatness();
        assertEq(greatness, 8, "greatness should be 8");

        // Test level 9 (81 XP)
        item.xp = 81;
        greatness = item.getGreatness();
        assertEq(greatness, 9, "greatness should be 9");

        // Test level 10 (100 XP)
        item.xp = 100;
        greatness = item.getGreatness();
        assertEq(greatness, 10, "greatness should be 10");

        // Test level 11 (121 XP)
        item.xp = 121;
        greatness = item.getGreatness();
        assertEq(greatness, 11, "greatness should be 11");

        // Test level 12 (144 XP)
        item.xp = 144;
        greatness = item.getGreatness();
        assertEq(greatness, 12, "greatness should be 12");

        // Test level 13 (169 XP)
        item.xp = 169;
        greatness = item.getGreatness();
        assertEq(greatness, 13, "greatness should be 13");

        // Test level 14 (196 XP)
        item.xp = 196;
        greatness = item.getGreatness();
        assertEq(greatness, 14, "greatness should be 14");

        // Test level 15 (225 XP)
        item.xp = 225;
        greatness = item.getGreatness();
        assertEq(greatness, 15, "greatness should be 15");

        // Test level 16 (256 XP)
        item.xp = 256;
        greatness = item.getGreatness();
        assertEq(greatness, 16, "greatness should be 16");

        // Test level 17 (289 XP)
        item.xp = 289;
        greatness = item.getGreatness();
        assertEq(greatness, 17, "greatness should be 17");

        // Test level 18 (324 XP)
        item.xp = 324;
        greatness = item.getGreatness();
        assertEq(greatness, 18, "greatness should be 18");

        // Test level 19 (361 XP)
        item.xp = 361;
        greatness = item.getGreatness();
        assertEq(greatness, 19, "greatness should be 19");

        // Test level 20 (400 XP)
        item.xp = 400;
        greatness = item.getGreatness();
        assertEq(greatness, 20, "greatness should be 20");

        // Test overflow / max u16 (65535 XP)
        item.xp = 65535;
        greatness = item.getGreatness();
        assertEq(greatness, 20, "greatness should be 20");
    }
}
