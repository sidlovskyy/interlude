// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {ItemId} from  "../../../contracts/libraries/loot/LootConstants.sol";
import {ItemLib} from  "../../../contracts/libraries/adventurer/Item.sol";
import {EquipmentLib} from  "../../../contracts/libraries/adventurer/Equipment.sol";
import {AdventurerLib} from  "../../../contracts/libraries/adventurer/Adventurer.sol";

contract EquipmentTest is Test {
    using EquipmentLib for Types.Equipment;

    function test_equip_invalid_weapon() public {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.DemonCrown, xp: 1});

        // This should fail because the Demon Crown is not a weapon
        vm.expectRevert(EquipmentLib.ItemIsNotWeaponError.selector);
        EquipmentWrapperLib.equipWeapon(adventurer, item);
    }

    function test_equip_valid_weapon() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.Katana, xp: 1});

        adventurer.equipment.equipWeapon(item);
        assertEq(adventurer.equipment.weapon.id, ItemId.Katana, "Did not equip weapon");
        assertEq(adventurer.equipment.weapon.xp, 1, "Weapon xp is not 1");
    }

    function test_equip_invalid_chest() public {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.DemonCrown, xp: 1});

        // This should fail because the Demon Crown is not a chest armor
        vm.expectRevert(EquipmentLib.ItemIsNotChestArmorError.selector);
        EquipmentWrapperLib.equipChestArmor(adventurer, item);
    }

    function test_equip_valid_chest() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.DivineRobe, xp: 1});

        adventurer.equipment.equipChestArmor(item);
        assertEq(adventurer.equipment.chest.id, ItemId.DivineRobe, "Did not equip chest armor");
        assertEq(adventurer.equipment.chest.xp, 1, "Chest armor xp is not 1");
    }

    function test_equip_invalid_head() public {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.Katana, xp: 1});

        // This should fail because the Katana is not head armor
        vm.expectRevert(EquipmentLib.ItemIsNotHeadArmorError.selector);
        EquipmentWrapperLib.equipHeadArmor(adventurer, item);
    }

    function test_equip_valid_head() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.Crown, xp: 1});

        adventurer.equipment.equipHeadArmor(item);
        assertEq(adventurer.equipment.head.id, ItemId.Crown, "Did not equip head armor");
        assertEq(adventurer.equipment.head.xp, 1, "Head armor xp is not 1");
    }

    function test_equip_invalid_waist() public {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.DemonCrown, xp: 1});

        // This should fail because the Demon Crown is not waist armor
        vm.expectRevert(EquipmentLib.ItemIsNotWaistArmorError.selector);
        EquipmentWrapperLib.equipWaistArmor(adventurer, item);
    }

    function test_equip_valid_waist() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.WoolSash, xp: 1});

        adventurer.equipment.equipWaistArmor(item);
        assertEq(adventurer.equipment.waist.id, ItemId.WoolSash, "Did not equip waist armor");
        assertEq(adventurer.equipment.waist.xp, 1, "Waist armor xp is not 1");
    }

    function test_equip_invalid_foot() public {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.DemonCrown, xp: 1});

        // This should fail because the Demon Crown is not foot armor
        vm.expectRevert(EquipmentLib.ItemIsNotFootArmorError.selector);
        EquipmentWrapperLib.equipFootArmor(adventurer, item);
    }

    function test_equip_valid_foot() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.SilkSlippers, xp: 1});

        adventurer.equipment.equipFootArmor(item);
        assertEq(adventurer.equipment.foot.id, ItemId.SilkSlippers, "Did not equip foot armor");
        assertEq(adventurer.equipment.foot.xp, 1, "Foot armor xp is not 1");
    }

    function test_equip_invalid_hand() public {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.DemonCrown, xp: 1});

        // This should fail because the Demon Crown is not hand armor
        vm.expectRevert(EquipmentLib.ItemIsNotHandArmorError.selector);
        EquipmentWrapperLib.equipHandArmor(adventurer, item);
    }

    function test_equip_valid_hand() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.DivineGloves, xp: 1});

        adventurer.equipment.equipHandArmor(item);
        assertEq(adventurer.equipment.hand.id, ItemId.DivineGloves, "Did not equip hand armor");
        assertEq(adventurer.equipment.hand.xp, 1, "Hand armor xp is not 1");
    }

    function test_equip_invalid_neck() public {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.DemonCrown, xp: 1});

        // This should fail because the Demon Crown is not a necklace
        vm.expectRevert(EquipmentLib.ItemIsNotNecklaceError.selector);
        EquipmentWrapperLib.equipNecklace(adventurer, item);
    }

    function test_equip_valid_neck() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.Pendant, xp: 1});

        adventurer.equipment.equipNecklace(item);
        assertEq(adventurer.equipment.neck.id, ItemId.Pendant, "Did not equip necklace");
        assertEq(adventurer.equipment.neck.xp, 1, "Necklace xp is not 1");
    }

    function test_equip_invalid_ring() public {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.DemonCrown, xp: 1});

        // This should fail because the Demon Crown is not a ring
        vm.expectRevert(EquipmentLib.ItemIsNotRingError.selector);
        EquipmentWrapperLib.equipRing(adventurer, item);
    }

    function test_equip_valid_ring() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory item = Types.Item({id: ItemId.PlatinumRing, xp: 1});

        adventurer.equipment.equipRing(item);
        assertEq(adventurer.equipment.ring.id, ItemId.PlatinumRing, "Did not equip ring");
        assertEq(adventurer.equipment.ring.xp, 1, "Ring xp is not 1");
    }

    function test_drop_item() public pure {
        // Create an adventurer and assert starting conditions
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Assert that the adventurer starts with the correct items equipped (only a wand)
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "weapon should be wand");
        assertEq(adventurer.equipment.chest.id, 0, "chest should be 0");
        assertEq(adventurer.equipment.head.id, 0, "head should be 0");
        assertEq(adventurer.equipment.waist.id, 0, "waist should be 0");
        assertEq(adventurer.equipment.foot.id, 0, "foot should be 0");
        assertEq(adventurer.equipment.hand.id, 0, "hand should be 0");
        assertEq(adventurer.equipment.neck.id, 0, "neck should be 0");
        assertEq(adventurer.equipment.ring.id, 0, "ring should be 0");

        // Drop the equipped wand
        adventurer.equipment.drop(ItemId.Wand);
        assertEq(adventurer.equipment.weapon.id, 0, "weapon should be 0");
        assertEq(adventurer.equipment.weapon.xp, 0, "weapon xp should be 0");

        // Instantiate additional items
        Types.Item memory weapon = Types.Item({id: ItemId.Katana, xp: 1});
        Types.Item memory chest = Types.Item({id: ItemId.DivineRobe, xp: 1});
        Types.Item memory head = Types.Item({id: ItemId.Crown, xp: 1});
        Types.Item memory waist = Types.Item({id: ItemId.DemonhideBelt, xp: 1});
        Types.Item memory foot = Types.Item({id: ItemId.LeatherBoots, xp: 1});
        Types.Item memory hand = Types.Item({id: ItemId.LeatherGloves, xp: 1});
        Types.Item memory neck = Types.Item({id: ItemId.Amulet, xp: 1});
        Types.Item memory ring = Types.Item({id: ItemId.GoldRing, xp: 1});

        // Equip items
        adventurer.equipment.equip(weapon);
        adventurer.equipment.equip(chest);
        adventurer.equipment.equip(head);
        adventurer.equipment.equip(waist);
        adventurer.equipment.equip(foot);
        adventurer.equipment.equip(hand);
        adventurer.equipment.equip(neck);
        adventurer.equipment.equip(ring);

        // Assert that the items were equipped
        assertEq(adventurer.equipment.weapon.id, weapon.id, "weapon should be equipped");
        assertEq(adventurer.equipment.chest.id, chest.id, "chest should be equipped");
        assertEq(adventurer.equipment.head.id, head.id, "head should be equipped");
        assertEq(adventurer.equipment.waist.id, waist.id, "waist should be equipped");
        assertEq(adventurer.equipment.foot.id, foot.id, "foot should be equipped");
        assertEq(adventurer.equipment.hand.id, hand.id, "hand should be equipped");
        assertEq(adventurer.equipment.neck.id, neck.id, "neck should be equipped");
        assertEq(adventurer.equipment.ring.id, ring.id, "ring should be equipped");

        // Drop items one by one and assert that they get dropped
        adventurer.equipment.drop(weapon.id);
        assertEq(adventurer.equipment.weapon.id, 0, "weapon should be 0");
        assertEq(adventurer.equipment.weapon.xp, 0, "weapon xp should be 0");

        adventurer.equipment.drop(chest.id);
        assertEq(adventurer.equipment.chest.id, 0, "chest should be 0");
        assertEq(adventurer.equipment.chest.xp, 0, "chest xp should be 0");

        adventurer.equipment.drop(head.id);
        assertEq(adventurer.equipment.head.id, 0, "head should be 0");
        assertEq(adventurer.equipment.head.xp, 0, "head xp should be 0");

        adventurer.equipment.drop(waist.id);
        assertEq(adventurer.equipment.waist.id, 0, "waist should be 0");
        assertEq(adventurer.equipment.waist.xp, 0, "waist xp should be 0");

        adventurer.equipment.drop(foot.id);
        assertEq(adventurer.equipment.foot.id, 0, "foot should be 0");
        assertEq(adventurer.equipment.foot.xp, 0, "foot xp should be 0");

        adventurer.equipment.drop(hand.id);
        assertEq(adventurer.equipment.hand.id, 0, "hand should be 0");
        assertEq(adventurer.equipment.hand.xp, 0, "hand xp should be 0");

        adventurer.equipment.drop(neck.id);
        assertEq(adventurer.equipment.neck.id, 0, "neck should be 0");
        assertEq(adventurer.equipment.neck.xp, 0, "neck xp should be 0");

        adventurer.equipment.drop(ring.id);
        assertEq(adventurer.equipment.ring.id, 0, "ring should be 0");
        assertEq(adventurer.equipment.ring.xp, 0, "ring xp should be 0");
    }

    function test_drop_item_not_equipped() public {
        // Create an adventurer with a Wand equipped
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Try to drop an item that isn't equipped (Crown)
        // This should revert with the message 'item is not equipped'
        vm.expectRevert(abi.encodeWithSelector(EquipmentLib.ItemNotEquippedError.selector));
        adventurer.equipment.drop(ItemId.Crown);
    }

    function test_equip_item() public pure {
        // Create an adventurer with a Wand equipped
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Assert starting conditions
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "weapon should be Wand");
        assertEq(adventurer.equipment.chest.id, 0, "chest should be 0");
        assertEq(adventurer.equipment.head.id, 0, "head should be 0");
        assertEq(adventurer.equipment.waist.id, 0, "waist should be 0");
        assertEq(adventurer.equipment.foot.id, 0, "foot should be 0");
        assertEq(adventurer.equipment.hand.id, 0, "hand should be 0");
        assertEq(adventurer.equipment.neck.id, 0, "neck should be 0");
        assertEq(adventurer.equipment.ring.id, 0, "ring should be 0");

        // Stage items
        Types.Item memory weapon = Types.Item({id: ItemId.Katana, xp: 1});
        Types.Item memory chest = Types.Item({id: ItemId.DivineRobe, xp: 1});
        Types.Item memory head = Types.Item({id: ItemId.Crown, xp: 1});
        Types.Item memory waist = Types.Item({id: ItemId.DemonhideBelt, xp: 1});
        Types.Item memory foot = Types.Item({id: ItemId.LeatherBoots, xp: 1});
        Types.Item memory hand = Types.Item({id: ItemId.LeatherGloves, xp: 1});
        Types.Item memory neck = Types.Item({id: ItemId.Amulet, xp: 1});
        Types.Item memory ring = Types.Item({id: ItemId.GoldRing, xp: 1});

        // Equip items
        adventurer.equipment.equip(weapon);
        adventurer.equipment.equip(chest);
        adventurer.equipment.equip(head);
        adventurer.equipment.equip(waist);
        adventurer.equipment.equip(foot);
        adventurer.equipment.equip(hand);
        adventurer.equipment.equip(neck);
        adventurer.equipment.equip(ring);

        // Assert items were equipped
        assertEq(adventurer.equipment.weapon.id, weapon.id, "weapon should be equipped");
        assertEq(adventurer.equipment.chest.id, chest.id, "chest should be equipped");
        assertEq(adventurer.equipment.head.id, head.id, "head should be equipped");
        assertEq(adventurer.equipment.waist.id, waist.id, "waist should be equipped");
        assertEq(adventurer.equipment.foot.id, foot.id, "foot should be equipped");
        assertEq(adventurer.equipment.hand.id, hand.id, "hand should be equipped");
        assertEq(adventurer.equipment.neck.id, neck.id, "neck should be equipped");
        assertEq(adventurer.equipment.ring.id, ring.id, "ring should be equipped");
    }

    function test_isEquipped() public pure {
        // Create an adventurer with a Wand equipped
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Item memory wand = Types.Item({id: ItemId.Wand, xp: 1});
        Types.Item memory demonCrown = Types.Item({id: ItemId.DemonCrown, xp: 1});

        // Assert starting state
        assertEq(adventurer.equipment.weapon.id, wand.id, "weapon should be Wand");
        assertEq(adventurer.equipment.chest.id, 0, "chest should be 0");
        assertEq(adventurer.equipment.head.id, 0, "head should be 0");
        assertEq(adventurer.equipment.waist.id, 0, "waist should be 0");
        assertEq(adventurer.equipment.foot.id, 0, "foot should be 0");
        assertEq(adventurer.equipment.hand.id, 0, "hand should be 0");
        assertEq(adventurer.equipment.neck.id, 0, "neck should be 0");
        assertEq(adventurer.equipment.ring.id, 0, "ring should be 0");

        // Assert base case for isEquipped
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, wand.id), "wand should be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, demonCrown.id), "demon crown is not equipped");

        // Stage items
        Types.Item memory katana = Types.Item({id: ItemId.Katana, xp: 1});
        Types.Item memory divineRobe = Types.Item({id: ItemId.DivineRobe, xp: 1});
        Types.Item memory crown = Types.Item({id: ItemId.Crown, xp: 1});
        Types.Item memory demonhideBelt = Types.Item({id: ItemId.DemonhideBelt, xp: 1});
        Types.Item memory leatherBoots = Types.Item({id: ItemId.LeatherBoots, xp: 1});
        Types.Item memory leatherGloves = Types.Item({id: ItemId.LeatherGloves, xp: 1});
        Types.Item memory amulet = Types.Item({id: ItemId.Amulet, xp: 1});
        Types.Item memory goldRing = Types.Item({id: ItemId.GoldRing, xp: 1});

        // Equip a Katana and verify isEquipped returns true for katana and false for everything else
        adventurer.equipment.equip(katana);
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, katana.id), "katana should be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, wand.id), "wand should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, crown.id), "crown should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, divineRobe.id), "divine robe should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, demonhideBelt.id), "demonhide belt should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, leatherBoots.id), "leather boots should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, leatherGloves.id), "leather gloves should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, amulet.id), "amulet should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, goldRing.id), "gold ring should not be equipped");

        // Equip a Divine Robe and verify isEquipped returns true for katana and divine robe and false for everything else
        adventurer.equipment.equip(divineRobe);
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, divineRobe.id), "divine robe should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, katana.id), "katana should still be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, crown.id), "crown should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, demonhideBelt.id), "demonhide belt should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, leatherBoots.id), "leather boots should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, leatherGloves.id), "leather gloves should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, amulet.id), "amulet should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, goldRing.id), "gold ring should not be equipped");

        // Equip a Crown and verify isEquipped returns true for katana, divine robe, and crown and false for everything else
        adventurer.equipment.equip(crown);
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, crown.id), "crown should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, divineRobe.id), "divine robe should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, katana.id), "katana should still be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, demonhideBelt.id), "demonhide belt should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, leatherBoots.id), "leather boots should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, leatherGloves.id), "leather gloves should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, amulet.id), "amulet should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, goldRing.id), "gold ring should not be equipped");

        // Equip a Demonhide Belt and verify isEquipped returns true for katana, divine robe, crown, and demonhide belt and false for everything else
        adventurer.equipment.equip(demonhideBelt);
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, demonhideBelt.id), "demonhide belt should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, crown.id), "crown should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, divineRobe.id), "divine robe should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, katana.id), "katana should still be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, leatherBoots.id), "leather boots should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, leatherGloves.id), "leather gloves should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, amulet.id), "amulet should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, goldRing.id), "gold ring should not be equipped");

        // Equip Leather Boots and verify isEquipped returns true for katana, divine robe, crown, demonhide belt, and leather boots and false for everything else
        adventurer.equipment.equip(leatherBoots);
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, leatherBoots.id), "leather boots should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, demonhideBelt.id), "demonhide belt should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, crown.id), "crown should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, divineRobe.id), "divine robe should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, katana.id), "katana should still be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, leatherGloves.id), "leather gloves should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, amulet.id), "amulet should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, goldRing.id), "gold ring should not be equipped");

        // Equip Leather Gloves and verify isEquipped returns true for katana, divine robe, crown, demonhide belt, leather boots, and leather gloves and false for everything else
        adventurer.equipment.equip(leatherGloves);
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, leatherGloves.id), "leather gloves should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, leatherBoots.id), "leather boots should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, demonhideBelt.id), "demonhide belt should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, crown.id), "crown should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, divineRobe.id), "divine robe should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, katana.id), "katana should still be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, amulet.id), "amulet should not be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, goldRing.id), "gold ring should not be equipped");

        // Equip Amulet and verify isEquipped returns true for katana, divine robe, crown, demonhide belt, leather boots, leather gloves, and amulet and false for everything else
        adventurer.equipment.equip(amulet);
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, amulet.id), "amulet should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, leatherGloves.id), "leather gloves should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, leatherBoots.id), "leather boots should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, demonhideBelt.id), "demonhide belt should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, crown.id), "crown should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, divineRobe.id), "divine robe should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, katana.id), "katana should still be equipped");
        assertFalse(EquipmentLib.isEquipped(adventurer.equipment, goldRing.id), "gold ring should not be equipped");

        // Equip Gold Ring and verify isEquipped returns true for katana, divine robe, crown, demonhide belt, leather boots, leather gloves, amulet, and gold ring and false for everything else
        adventurer.equipment.equip(goldRing);
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, goldRing.id), "gold ring should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, amulet.id), "amulet should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, leatherGloves.id), "leather gloves should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, leatherBoots.id), "leather boots should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, demonhideBelt.id), "demonhide belt should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, crown.id), "crown should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, divineRobe.id), "divine robe should be equipped");
        assertTrue(EquipmentLib.isEquipped(adventurer.equipment, katana.id), "katana should still be equipped");
    }

    function test_increase_item_xp_at_slot() public pure {
        // Create an adventurer with a Wand equipped
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Assert starting conditions
        assertEq(adventurer.equipment.weapon.xp, 0, "weapon should start with 0xp");
        assertEq(adventurer.equipment.chest.xp, 0, "chest should start with 0xp");
        assertEq(adventurer.equipment.head.xp, 0, "head should start with 0xp");
        assertEq(adventurer.equipment.waist.xp, 0, "waist should start with 0xp");
        assertEq(adventurer.equipment.foot.xp, 0, "foot should start with 0xp");
        assertEq(adventurer.equipment.hand.xp, 0, "hand should start with 0xp");
        assertEq(adventurer.equipment.neck.xp, 0, "neck should start with 0xp");
        assertEq(adventurer.equipment.ring.xp, 0, "ring should start with 0xp");

        // Increase XP in different slots
        adventurer.equipment.increaseItemXPAtSlot(Types.Slot.Weapon, 1);
        assertEq(adventurer.equipment.weapon.xp, 1, "weapon should have 1xp");

        adventurer.equipment.increaseItemXPAtSlot(Types.Slot.Chest, 1);
        assertEq(adventurer.equipment.chest.xp, 1, "chest should have 1xp");

        adventurer.equipment.increaseItemXPAtSlot(Types.Slot.Head, 1);
        assertEq(adventurer.equipment.head.xp, 1, "head should have 1xp");

        adventurer.equipment.increaseItemXPAtSlot(Types.Slot.Waist, 1);
        assertEq(adventurer.equipment.waist.xp, 1, "waist should have 1xp");

        adventurer.equipment.increaseItemXPAtSlot(Types.Slot.Foot, 1);
        assertEq(adventurer.equipment.foot.xp, 1, "foot should have 1xp");

        adventurer.equipment.increaseItemXPAtSlot(Types.Slot.Hand, 1);
        assertEq(adventurer.equipment.hand.xp, 1, "hand should have 1xp");

        adventurer.equipment.increaseItemXPAtSlot(Types.Slot.Neck, 1);
        assertEq(adventurer.equipment.neck.xp, 1, "neck should have 1xp");

        adventurer.equipment.increaseItemXPAtSlot(Types.Slot.Ring, 1);
        assertEq(adventurer.equipment.ring.xp, 1, "ring should have 1xp");
    }

    function test_increase_item_xp_at_slot_max() public pure {
        // Create an adventurer with a Wand equipped
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Assert starting conditions
        assertEq(adventurer.equipment.weapon.xp, 0, "weapon should start with 0xp");

        // Increase XP to the maximum value
        adventurer.equipment.increaseItemXPAtSlot(Types.Slot.Weapon, 65535);
        assertEq(adventurer.equipment.weapon.xp, ItemLib.MAX_ITEM_XP, "weapon should have max xp");
    }

    function test_increase_item_xp_at_slot_zero() public pure {
        // Create an adventurer with a Wand equipped
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Assert starting conditions
        assertEq(adventurer.equipment.weapon.xp, 0, "weapon should start with 0xp");

        // Increase XP with a zero value (no change)
        adventurer.equipment.increaseItemXPAtSlot(Types.Slot.Weapon, 0);
        assertEq(adventurer.equipment.weapon.xp, 0, "weapon should still have 0xp");
    }
}

// This wrapper is needed because the EquipmentLib functions are internal and call other library functions
// because of this, vm.expectRevert will not work as expected
library EquipmentWrapperLib {
    using EquipmentLib for Types.Equipment;

    function equipChestArmor(Types.Adventurer memory adventurer, Types.Item memory item) external {
        adventurer.equipment.equipChestArmor(item);
    }

    function equipHeadArmor(Types.Adventurer memory adventurer, Types.Item memory item) external {
        adventurer.equipment.equipHeadArmor(item);
    }

    function equipWaistArmor(Types.Adventurer memory adventurer, Types.Item memory item) external {
        adventurer.equipment.equipWaistArmor(item);
    }

    function equipFootArmor(Types.Adventurer memory adventurer, Types.Item memory item) external {
        adventurer.equipment.equipFootArmor(item);
    }

    function equipHandArmor(Types.Adventurer memory adventurer, Types.Item memory item) external {
        adventurer.equipment.equipHandArmor(item);
    }

    function equipNecklace(Types.Adventurer memory adventurer, Types.Item memory item) external {
        adventurer.equipment.equipNecklace(item);
    }

    function equipRing(Types.Adventurer memory adventurer, Types.Item memory item) external {
        adventurer.equipment.equipRing(item);
    }

    function equipWeapon(Types.Adventurer memory adventurer, Types.Item memory item) external {
        adventurer.equipment.equipWeapon(item);
    }
}
