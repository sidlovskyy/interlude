// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {ItemId, LootSettings} from  "../../../contracts/libraries/loot/LootConstants.sol";
import {BagLib} from  "../../../contracts/libraries/adventurer/Bag.sol";

contract BagTest is Test {
    using BagLib for Types.Bag;

    function test_get_jewelry_greatness() public pure {
        Types.Item memory katana = Types.Item({id: ItemId.Katana, xp: 1});
        Types.Item memory demonCrown = Types.Item({id: ItemId.DemonCrown, xp: 2});
        Types.Item memory silkRobe = Types.Item({id: ItemId.SilkRobe, xp: 3});
        Types.Item memory silverRing = Types.Item({id: ItemId.SilverRing, xp: 4});
        Types.Item memory ghostWand = Types.Item({id: ItemId.GhostWand, xp: 5});
        Types.Item memory leatherGloves = Types.Item({id: ItemId.LeatherGloves, xp: 6});
        Types.Item memory silkGloves = Types.Item({id: ItemId.SilkGloves, xp: 7});
        Types.Item memory linenGloves = Types.Item({id: ItemId.LinenGloves, xp: 8});
        Types.Item memory crown = Types.Item({id: ItemId.Crown, xp: 10});
        Types.Item memory amulet = Types.Item({id: ItemId.Amulet, xp: 9});
        Types.Item memory pendant = Types.Item({id: ItemId.Pendant, xp: 16});

        Types.Bag memory bag = Types.Bag({
            item1: katana,
            item2: demonCrown,
            item3: silkRobe,
            item4: silverRing,
            item5: ghostWand,
            item6: leatherGloves,
            item7: silkGloves,
            item8: linenGloves,
            item9: crown,
            item10: amulet,
            item11: pendant,
            item12: Types.Item({id: 0, xp: 0}),
            item13: Types.Item({id: 0, xp: 0}),
            item14: Types.Item({id: 0, xp: 0}),
            item15: Types.Item({id: 0, xp: 0}),
            mutated: false
        });

        uint256 jewelryGreatness = bag.getJewelryGreatness();
        assertEq(jewelryGreatness, 9, "bagged jewelry greatness should be 9");
    }

    function test_get_jewelry() public pure {
        Types.Item memory katana = Types.Item({id: ItemId.Katana, xp: 1});
        Types.Item memory demonCrown = Types.Item({id: ItemId.DemonCrown, xp: 2});
        Types.Item memory silkRobe = Types.Item({id: ItemId.SilkRobe, xp: 3});
        Types.Item memory silverRing = Types.Item({id: ItemId.SilverRing, xp: 4});
        Types.Item memory ghostWand = Types.Item({id: ItemId.GhostWand, xp: 5});
        Types.Item memory leatherGloves = Types.Item({id: ItemId.LeatherGloves, xp: 6});
        Types.Item memory silkGloves = Types.Item({id: ItemId.SilkGloves, xp: 7});
        Types.Item memory linenGloves = Types.Item({id: ItemId.LinenGloves, xp: 8});
        Types.Item memory crown = Types.Item({id: ItemId.Crown, xp: 10});
        Types.Item memory amulet = Types.Item({id: ItemId.Amulet, xp: 10});
        Types.Item memory pendant = Types.Item({id: ItemId.Pendant, xp: 10});

        Types.Bag memory bag = Types.Bag({
            item1: katana,
            item2: demonCrown,
            item3: silkRobe,
            item4: silverRing,
            item5: ghostWand,
            item6: leatherGloves,
            item7: silkGloves,
            item8: linenGloves,
            item9: crown,
            item10: amulet,
            item11: pendant,
            item12: Types.Item({id: 0, xp: 0}),
            item13: Types.Item({id: 0, xp: 0}),
            item14: Types.Item({id: 0, xp: 0}),
            item15: Types.Item({id: 0, xp: 0}),
            mutated: false
        });

        Types.Item[] memory jewelry = bag.getJewelry();
        assertEq(jewelry.length, 3, "bag should have 3 jewelry items");
        assertEq(jewelry[0].id, silverRing.id, "silver ring in bag");
        assertEq(jewelry[1].id, amulet.id, "amulet in bag");
        assertEq(jewelry[2].id, pendant.id, "pendant in bag");
    }

    function test_contains_invalid_zero() public {
        Types.Bag memory bag = Types.Bag({
            item1: Types.Item({id: ItemId.Katana, xp: 1}),
            item2: Types.Item({id: ItemId.DemonCrown, xp: 2}),
            item3: Types.Item({id: ItemId.SilkRobe, xp: 3}),
            item4: Types.Item({id: ItemId.SilverRing, xp: 4}),
            item5: Types.Item({id: ItemId.GhostWand, xp: 5}),
            item6: Types.Item({id: ItemId.LeatherGloves, xp: 6}),
            item7: Types.Item({id: ItemId.SilkGloves, xp: 7}),
            item8: Types.Item({id: ItemId.LinenGloves, xp: 8}),
            item9: Types.Item({id: ItemId.Crown, xp: 10}),
            item10: Types.Item({id: 0, xp: 0}),
            item11: Types.Item({id: 0, xp: 0}),
            item12: Types.Item({id: 0, xp: 0}),
            item13: Types.Item({id: 0, xp: 0}),
            item14: Types.Item({id: 0, xp: 0}),
            item15: Types.Item({id: 0, xp: 0}),
            mutated: false
        });

        vm.expectRevert(abi.encodeWithSelector(BagLib.ItemIdCannotBeZeroError.selector));
        bag.contains(0);
    }

    function test_contains() public pure {
        // Initialize items
        Types.Item memory katana = Types.Item({id: ItemId.Katana, xp: 1});
        Types.Item memory demonCrown = Types.Item({id: ItemId.DemonCrown, xp: 2});
        Types.Item memory silkRobe = Types.Item({id: ItemId.SilkRobe, xp: 3});
        Types.Item memory silverRing = Types.Item({id: ItemId.SilverRing, xp: 4});
        Types.Item memory ghostWand = Types.Item({id: ItemId.GhostWand, xp: 5});
        Types.Item memory leatherGloves = Types.Item({id: ItemId.LeatherGloves, xp: 6});
        Types.Item memory silkGloves = Types.Item({id: ItemId.SilkGloves, xp: 7});
        Types.Item memory linenGloves = Types.Item({id: ItemId.LinenGloves, xp: 8});
        Types.Item memory crown = Types.Item({id: ItemId.Crown, xp: 10});

        // Initialize bag with items
        Types.Bag memory bag = Types.Bag({
            item1: katana,
            item2: demonCrown,
            item3: silkRobe,
            item4: silverRing,
            item5: ghostWand,
            item6: leatherGloves,
            item7: silkGloves,
            item8: linenGloves,
            item9: crown,
            item10: Types.Item({id: 0, xp: 0}),
            item11: Types.Item({id: 0, xp: 0}),
            item12: Types.Item({id: 0, xp: 0}),
            item13: Types.Item({id: 0, xp: 0}),
            item14: Types.Item({id: 0, xp: 0}),
            item15: Types.Item({id: 0, xp: 0}),
            mutated: false
        });

        // Test if items are in the bag
        (bool contains, Types.Item memory item) = bag.contains(ItemId.Katana);
        assertTrue(contains, "katana should be in bag");
        assertEq(item.id, ItemId.Katana, "item id should be katana");
        assertEq(item.xp, 1, "item xp should be 1");

        (contains, item) = bag.contains(ItemId.DemonCrown);
        assertTrue(contains, "demon crown should be in bag");
        assertEq(item.id, ItemId.DemonCrown, "item id should be demon crown");
        assertEq(item.xp, 2, "item xp should be 2");

        (contains, item) = bag.contains(ItemId.SilkRobe);
        assertTrue(contains, "silk robe should be in bag");
        assertEq(item.id, ItemId.SilkRobe, "item id should be silk robe");
        assertEq(item.xp, 3, "item xp should be 3");

        (contains, item) = bag.contains(ItemId.SilverRing);
        assertTrue(contains, "silver ring should be in bag");
        assertEq(item.id, ItemId.SilverRing, "item id should be silver ring");
        assertEq(item.xp, 4, "item xp should be 4");

        (contains, item) = bag.contains(ItemId.GhostWand);
        assertTrue(contains, "ghost wand should be in bag");
        assertEq(item.id, ItemId.GhostWand, "item id should be ghost wand");
        assertEq(item.xp, 5, "item xp should be 5");

        (contains, item) = bag.contains(ItemId.LeatherGloves);
        assertTrue(contains, "leather gloves should be in bag");
        assertEq(item.id, ItemId.LeatherGloves, "item id should be leather gloves");
        assertEq(item.xp, 6, "item xp should be 6");

        (contains, item) = bag.contains(ItemId.SilkGloves);
        assertTrue(contains, "silk gloves should be in bag");
        assertEq(item.id, ItemId.SilkGloves, "item id should be silk gloves");
        assertEq(item.xp, 7, "item xp should be 7");

        (contains, item) = bag.contains(ItemId.LinenGloves);
        assertTrue(contains, "linen gloves should be in bag");
        assertEq(item.id, ItemId.LinenGloves, "item id should be linen gloves");
        assertEq(item.xp, 8, "item xp should be 8");

        (contains, item) = bag.contains(ItemId.Crown);
        assertTrue(contains, "crown should be in bag");
        assertEq(item.id, ItemId.Crown, "item id should be crown");
        assertEq(item.xp, 10, "item xp should be 10");

        // Test if an item not in the bag returns the correct values
        (contains, item) = bag.contains(ItemId.Maul);
        assertFalse(contains, "maul should not be in bag");
        assertEq(item.id, 0, "id should be 0");
        assertEq(item.xp, 0, "xp should be 0");
    }

    function test_add_item_blank_item() public {
        Types.Bag memory bag = Types.Bag({
            item1: Types.Item({id: 1, xp: 1}),
            item2: Types.Item({id: 2, xp: 1}),
            item3: Types.Item({id: 3, xp: 1}),
            item4: Types.Item({id: 4, xp: 1}),
            item5: Types.Item({id: 5, xp: 1}),
            item6: Types.Item({id: 6, xp: 1}),
            item7: Types.Item({id: 7, xp: 1}),
            item8: Types.Item({id: 8, xp: 1}),
            item9: Types.Item({id: 9, xp: 1}),
            item10: Types.Item({id: 10, xp: 1}),
            item11: Types.Item({id: 0, xp: 0}),
            item12: Types.Item({id: 0, xp: 0}),
            item13: Types.Item({id: 0, xp: 0}),
            item14: Types.Item({id: 0, xp: 0}),
            item15: Types.Item({id: 0, xp: 0}),
            mutated: false
        });

        // Try adding an empty item to the bag (this should revert with 'Item ID cannot be 0')
        vm.expectRevert(abi.encodeWithSelector(BagLib.ItemIdCannotBeZeroError.selector));
        bag.addItem(Types.Item({id: 0, xp: 1}));
    }

    function test_add_item_full_bag() public {
        Types.Bag memory bag = Types.Bag({
            item1: Types.Item({id: 1, xp: 1}),
            item2: Types.Item({id: 2, xp: 1}),
            item3: Types.Item({id: 3, xp: 1}),
            item4: Types.Item({id: 4, xp: 1}),
            item5: Types.Item({id: 5, xp: 1}),
            item6: Types.Item({id: 6, xp: 1}),
            item7: Types.Item({id: 7, xp: 1}),
            item8: Types.Item({id: 8, xp: 1}),
            item9: Types.Item({id: 9, xp: 1}),
            item10: Types.Item({id: 10, xp: 1}),
            item11: Types.Item({id: 11, xp: 1}),
            item12: Types.Item({id: 12, xp: 1}),
            item13: Types.Item({id: 13, xp: 1}),
            item14: Types.Item({id: 14, xp: 1}),
            item15: Types.Item({id: 15, xp: 1}),
            mutated: false
        });

        // Try adding an item to a full bag (this should revert with 'Bag is full')
        vm.expectRevert(abi.encodeWithSelector(BagLib.BagIsFullError.selector));
        bag.addItem(Types.Item({id: ItemId.Katana, xp: 1}));
    }

    function test_add_item() public pure {
        // start with empty bag
        Types.Bag memory bag = Types.Bag({
            item1: Types.Item({id: 0, xp: 0}),
            item2: Types.Item({id: 0, xp: 0}),
            item3: Types.Item({id: 0, xp: 0}),
            item4: Types.Item({id: 0, xp: 0}),
            item5: Types.Item({id: 0, xp: 0}),
            item6: Types.Item({id: 0, xp: 0}),
            item7: Types.Item({id: 0, xp: 0}),
            item8: Types.Item({id: 0, xp: 0}),
            item9: Types.Item({id: 0, xp: 0}),
            item10: Types.Item({id: 0, xp: 0}),
            item11: Types.Item({id: 0, xp: 0}),
            item12: Types.Item({id: 0, xp: 0}),
            item13: Types.Item({id: 0, xp: 0}),
            item14: Types.Item({id: 0, xp: 0}),
            item15: Types.Item({id: 0, xp: 0}),
            mutated: false
        });

        // initialize items
        Types.Item memory katana = Types.Item({id: ItemId.Katana, xp: 1});
        Types.Item memory demon_crown = Types.Item({id: ItemId.DemonCrown, xp: 1});
        Types.Item memory silk_robe = Types.Item({id: ItemId.SilkRobe, xp: 1});
        Types.Item memory silver_ring = Types.Item({id: ItemId.SilverRing, xp: 1});
        Types.Item memory ghost_wand = Types.Item({id: ItemId.GhostWand, xp: 1});
        Types.Item memory leather_gloves = Types.Item({id: ItemId.LeatherGloves, xp: 1});
        Types.Item memory silk_gloves = Types.Item({id: ItemId.SilkGloves, xp: 1});
        Types.Item memory linen_gloves = Types.Item({id: ItemId.LinenGloves, xp: 1});
        Types.Item memory crown = Types.Item({id: ItemId.Crown, xp: 1});
        Types.Item memory divine_slippers = Types.Item({id: ItemId.DivineSlippers, xp: 1});
        Types.Item memory warhammer = Types.Item({id: ItemId.Warhammer, xp: 1});

        // add items to bag
        bag.addItem(katana);
        bag.addItem(demon_crown);
        bag.addItem(silk_robe);
        bag.addItem(silver_ring);
        bag.addItem(ghost_wand);
        bag.addItem(leather_gloves);
        bag.addItem(silk_gloves);
        bag.addItem(linen_gloves);
        bag.addItem(crown);
        bag.addItem(divine_slippers);
        bag.addItem(warhammer);

        // assert items are in bag
        assertEq(bag.item1.id, ItemId.Katana, "item 1 should be katana");
        assertEq(bag.item2.id, ItemId.DemonCrown, "item 2 should be demon crown");
        assertEq(bag.item3.id, ItemId.SilkRobe, "item 3 should be silk robe");
        assertEq(bag.item4.id, ItemId.SilverRing, "item 4 should be silver ring");
        assertEq(bag.item5.id, ItemId.GhostWand, "item 5 should be ghost wand");
        assertEq(bag.item6.id, ItemId.LeatherGloves, "item 6 should be leather gloves");
        assertEq(bag.item7.id, ItemId.SilkGloves, "item 7 should be silk gloves");
        assertEq(bag.item8.id, ItemId.LinenGloves, "item 8 should be linen gloves");
        assertEq(bag.item9.id, ItemId.Crown, "item 9 should be crown");
        assertEq(bag.item10.id, ItemId.DivineSlippers, "item 10 should be divine slippers");
        assertEq(bag.item11.id, ItemId.Warhammer, "item 11 should be warhammer");
    }

    function test_is_full() public pure {
        // start with full bag
        Types.Bag memory bag = Types.Bag({
            item1: Types.Item({id: 1, xp: 0}),
            item2: Types.Item({id: 2, xp: 0}),
            item3: Types.Item({id: 3, xp: 0}),
            item4: Types.Item({id: 4, xp: 0}),
            item5: Types.Item({id: 5, xp: 0}),
            item6: Types.Item({id: 8, xp: 0}),
            item7: Types.Item({id: 9, xp: 0}),
            item8: Types.Item({id: 11, xp: 0}),
            item9: Types.Item({id: 12, xp: 0}),
            item10: Types.Item({id: 13, xp: 0}),
            item11: Types.Item({id: 14, xp: 0}),
            item12: Types.Item({id: 15, xp: 0}),
            item13: Types.Item({id: 16, xp: 0}),
            item14: Types.Item({id: 17, xp: 0}),
            item15: Types.Item({id: 18, xp: 0}),
            mutated: false
        });

        // assert bag is full
        assertTrue(bag.isFull(), "Bag should be full");

        // remove an item
        bag.removeItem(1);

        // assert bag is not full
        assertFalse(bag.isFull(), "Bag should not be full");

        // add a new item
        Types.Item memory warhammer = Types.Item({id: ItemId.Warhammer, xp: 1});
        bag.addItem(warhammer);

        // assert bag is full again
        assertTrue(bag.isFull(), "Bag should be full again");
    }

    function test_get_item_not_in_bag() public {
        // initialize items
        Types.Item memory item1 = Types.Item({id: 11, xp: 0});
        Types.Item memory item2 = Types.Item({id: 12, xp: 0});
        Types.Item memory item3 = Types.Item({id: 13, xp: 0});
        Types.Item memory item4 = Types.Item({id: 14, xp: 0});
        Types.Item memory item5 = Types.Item({id: 15, xp: 0});
        Types.Item memory item6 = Types.Item({id: 16, xp: 0});
        Types.Item memory item7 = Types.Item({id: 17, xp: 0});
        Types.Item memory item8 = Types.Item({id: 18, xp: 0});
        Types.Item memory item9 = Types.Item({id: 19, xp: 0});
        Types.Item memory item10 = Types.Item({id: 20, xp: 0});
        Types.Item memory item11 = Types.Item({id: 21, xp: 0});

        Types.Bag memory bag = Types.Bag({
            item1: item1,
            item2: item2,
            item3: item3,
            item4: item4,
            item5: item5,
            item6: item6,
            item7: item7,
            item8: item8,
            item9: item9,
            item10: item10,
            item11: item11,
            item12: Types.Item({id: 0, xp: 0}),
            item13: Types.Item({id: 0, xp: 0}),
            item14: Types.Item({id: 0, xp: 0}),
            item15: Types.Item({id: 0, xp: 0}),
            mutated: false
        });

        // Expect panic if item is not in the bag
        vm.expectRevert(abi.encodeWithSelector(BagLib.ItemNotInBagError.selector));
        bag.getItem(8);
    }

    function test_get_item() public pure {
        // initialize items
        Types.Item[15] memory items = [
            Types.Item({id: 11, xp: 0}),
            Types.Item({id: 12, xp: 0}),
            Types.Item({id: 13, xp: 0}),
            Types.Item({id: 14, xp: 0}),
            Types.Item({id: 15, xp: 0}),
            Types.Item({id: 16, xp: 0}),
            Types.Item({id: 17, xp: 0}),
            Types.Item({id: 18, xp: 0}),
            Types.Item({id: 19, xp: 0}),
            Types.Item({id: 20, xp: 0}),
            Types.Item({id: 21, xp: 0}),
            Types.Item({id: 22, xp: 0}),
            Types.Item({id: 23, xp: 0}),
            Types.Item({id: 24, xp: 0}),
            Types.Item({id: 25, xp: 0})
        ];

        Types.Bag memory bag = Types.Bag({
            item1: items[0],
            item2: items[1],
            item3: items[2],
            item4: items[3],
            item5: items[4],
            item6: items[5],
            item7: items[6],
            item8: items[7],
            item9: items[8],
            item10: items[9],
            item11: items[10],
            item12: items[11],
            item13: items[12],
            item14: items[13],
            item15: items[14],
            mutated: false
        });

        for (uint8 index = 0; index < 15; index++) {
            Types.Item memory item = bag.getItem(index + 11);
            assertEq(item.id, items[index].id, "Item id is wrong");
        }
    }

    function test_remove_item() public pure {
        // initialize bag
        Types.Bag memory bag = Types.Bag({
            item1: Types.Item({id: 1, xp: 0}),
            item2: Types.Item({id: 2, xp: 0}),
            item3: Types.Item({id: 3, xp: 0}),
            item4: Types.Item({id: 4, xp: 0}),
            item5: Types.Item({id: 5, xp: 0}),
            item6: Types.Item({id: 6, xp: 0}),
            item7: Types.Item({id: 7, xp: 0}),
            item8: Types.Item({id: 8, xp: 1}),
            item9: Types.Item({id: 9, xp: 0}),
            item10: Types.Item({id: 10, xp: 0}),
            item11: Types.Item({id: 11, xp: 0}),
            item12: Types.Item({id: 12, xp: 0}),
            item13: Types.Item({id: 13, xp: 0}),
            item14: Types.Item({id: 14, xp: 0}),
            item15: Types.Item({id: 15, xp: 0}),
            mutated: false
        });

        // remove item from bag
        Types.Item memory removed_item = bag.removeItem(6);

        // verify it has been removed
        assertEq(bag.item6.id, 0, "id should be 0");
        assertEq(bag.item6.xp, 0, "xp should be 0");
        assertEq(removed_item.id, 6, "removed item is wrong");
    }

    function test_remove_item_not_in_bag() public {
        // initialize bag
        Types.Bag memory bag = Types.Bag({
            item1: Types.Item({id: 1, xp: 0}),
            item2: Types.Item({id: 2, xp: 0}),
            item3: Types.Item({id: 3, xp: 0}),
            item4: Types.Item({id: 4, xp: 0}),
            item5: Types.Item({id: 5, xp: 0}),
            item6: Types.Item({id: 8, xp: 0}),
            item7: Types.Item({id: 9, xp: 0}),
            item8: Types.Item({id: 11, xp: 0}),
            item9: Types.Item({id: 12, xp: 0}),
            item10: Types.Item({id: 13, xp: 0}),
            item11: Types.Item({id: 14, xp: 0}),
            item12: Types.Item({id: 15, xp: 0}),
            item13: Types.Item({id: 16, xp: 0}),
            item14: Types.Item({id: 17, xp: 0}),
            item15: Types.Item({id: 18, xp: 0}),
            mutated: false
        });

        // Expect panic if item is not in the bag
        vm.expectRevert(abi.encodeWithSelector(BagLib.ItemNotInBagError.selector));
        bag.removeItem(255);
    }

    function test_has_specials() public pure {
        uint16 suffix_unlock_xp = LootSettings.SUFFIX_UNLOCK_GREATNESS * LootSettings.SUFFIX_UNLOCK_GREATNESS;
        Types.Item memory special_item = Types.Item({id: 1, xp: suffix_unlock_xp});
        Types.Item memory normal_item = Types.Item({id: 2, xp: suffix_unlock_xp - 1});

        Types.Bag memory bag_with_specials = Types.Bag({
            item1: special_item,
            item2: normal_item,
            item3: normal_item,
            item4: normal_item,
            item5: normal_item,
            item6: normal_item,
            item7: normal_item,
            item8: normal_item,
            item9: normal_item,
            item10: normal_item,
            item11: normal_item,
            item12: normal_item,
            item13: normal_item,
            item14: normal_item,
            item15: normal_item,
            mutated: false
        });

        Types.Bag memory bag_without_specials = Types.Bag({
            item1: normal_item,
            item2: normal_item,
            item3: normal_item,
            item4: normal_item,
            item5: normal_item,
            item6: normal_item,
            item7: normal_item,
            item8: normal_item,
            item9: normal_item,
            item10: normal_item,
            item11: normal_item,
            item12: normal_item,
            item13: normal_item,
            item14: normal_item,
            item15: normal_item,
            mutated: false
        });

        // Check if the bag with special items correctly detects the special items
        assertTrue(bag_with_specials.hasSpecials(), "Bag should have specials");

        // Check if the bag without special items correctly detects that there are no specials
        assertFalse(bag_without_specials.hasSpecials(), "Bag should not have specials");
    }

    function test_has_specials_empty_bag() public pure {
        // Create an empty bag where all items are 0
        Types.Bag memory empty_bag = Types.Bag({
            item1: Types.Item({id: 0, xp: 0}),
            item2: Types.Item({id: 0, xp: 0}),
            item3: Types.Item({id: 0, xp: 0}),
            item4: Types.Item({id: 0, xp: 0}),
            item5: Types.Item({id: 0, xp: 0}),
            item6: Types.Item({id: 0, xp: 0}),
            item7: Types.Item({id: 0, xp: 0}),
            item8: Types.Item({id: 0, xp: 0}),
            item9: Types.Item({id: 0, xp: 0}),
            item10: Types.Item({id: 0, xp: 0}),
            item11: Types.Item({id: 0, xp: 0}),
            item12: Types.Item({id: 0, xp: 0}),
            item13: Types.Item({id: 0, xp: 0}),
            item14: Types.Item({id: 0, xp: 0}),
            item15: Types.Item({id: 0, xp: 0}),
            mutated: false
        });

        // Assert that an empty bag does not have specials
        assertFalse(empty_bag.hasSpecials(), "Empty bag should not have specials");
    }
}
