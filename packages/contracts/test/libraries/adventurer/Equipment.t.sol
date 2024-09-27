// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {ItemId} from  "../../../contracts/libraries/loot/LootConstants.sol";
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
