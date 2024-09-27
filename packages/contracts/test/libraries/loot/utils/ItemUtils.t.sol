// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../../contracts/libraries/Types.sol";

import {ItemId} from  "../../../../contracts/libraries/loot/LootConstants.sol";
import {ItemUtils} from  "../../../../contracts/libraries/loot/utils/ItemUtils.sol";

contract ItemUtilsTest is Test {
    function test_is_necklace() public pure {
        uint8[] memory necklace = new uint8[](3);
        necklace[0] = ItemId.Pendant;
        necklace[1] = ItemId.Necklace;
        necklace[2] = ItemId.Amulet;

        for (uint256 itemIndex = 0; itemIndex < necklace.length; itemIndex++) {
            uint8 item = necklace[itemIndex];
            assertTrue(ItemUtils.isNecklace(item), "should be necklace");
            assertFalse(ItemUtils.isHeadArmor(item), "not head armor");
            assertFalse(ItemUtils.isRing(item), "not ring");
            assertFalse(ItemUtils.isWeapon(item), "not a weapon");
            assertFalse(ItemUtils.isChestArmor(item), "not chest armor");
            assertFalse(ItemUtils.isWaistArmor(item), "not waist armor");
            assertFalse(ItemUtils.isHandArmor(item), "not hand armor");
            assertFalse(ItemUtils.isFootArmor(item), "not foot armor");
        }
    }

    function test_is_ring() public pure {
        uint8[] memory rings = new uint8[](5);
        rings[0] = ItemId.SilverRing;
        rings[1] = ItemId.BronzeRing;
        rings[2] = ItemId.PlatinumRing;
        rings[3] = ItemId.TitaniumRing;
        rings[4] = ItemId.GoldRing;

        for (uint256 itemIndex = 0; itemIndex < rings.length; itemIndex++) {
            uint8 item = rings[itemIndex];
            assertTrue(ItemUtils.isRing(item), "should be ring");
            assertFalse(ItemUtils.isNecklace(item), "not necklace");
            assertFalse(ItemUtils.isHeadArmor(item), "not head armor");
            assertFalse(ItemUtils.isWeapon(item), "not a weapon");
            assertFalse(ItemUtils.isChestArmor(item), "not chest armor");
            assertFalse(ItemUtils.isWaistArmor(item), "not waist armor");
            assertFalse(ItemUtils.isHandArmor(item), "not hand armor");
            assertFalse(ItemUtils.isFootArmor(item), "not foot armor");
        }
    }

    function test_is_weapon() public pure {
        uint8[] memory weapons = new uint8[](14);
        weapons[0] = ItemId.GhostWand;
        weapons[1] = ItemId.GraveWand;
        weapons[2] = ItemId.BoneWand;
        weapons[3] = ItemId.Wand;
        weapons[4] = ItemId.Katana;
        weapons[5] = ItemId.Falchion;
        weapons[6] = ItemId.Scimitar;
        weapons[7] = ItemId.LongSword;
        weapons[8] = ItemId.ShortSword;
        weapons[9] = ItemId.Warhammer;
        weapons[10] = ItemId.Quarterstaff;
        weapons[11] = ItemId.Maul;
        weapons[12] = ItemId.Mace;
        weapons[13] = ItemId.Club;

        for (uint256 itemIndex = 0; itemIndex < weapons.length; itemIndex++) {
            uint8 item = weapons[itemIndex];
            assertTrue(ItemUtils.isWeapon(item), "should be weapon");
            assertFalse(ItemUtils.isNecklace(item), "not necklace");
            assertFalse(ItemUtils.isRing(item), "not ring2");
            assertFalse(ItemUtils.isChestArmor(item), "not chest armor");
            assertFalse(ItemUtils.isHeadArmor(item), "not head armor");
            assertFalse(ItemUtils.isWaistArmor(item), "not waist armor");
            assertFalse(ItemUtils.isHandArmor(item), "not hand armor");
            assertFalse(ItemUtils.isFootArmor(item), "not foot armor");
        }
    }

    function test_is_chest_armor() public pure {
        uint8[] memory chestArmor = new uint8[](15);
        chestArmor[0] = ItemId.DivineRobe;
        chestArmor[1] = ItemId.SilkRobe;
        chestArmor[2] = ItemId.LinenRobe;
        chestArmor[3] = ItemId.Robe;
        chestArmor[4] = ItemId.Shirt;
        chestArmor[5] = ItemId.DemonHusk;
        chestArmor[6] = ItemId.DragonskinArmor;
        chestArmor[7] = ItemId.StuddedLeatherArmor;
        chestArmor[8] = ItemId.HardLeatherArmor;
        chestArmor[9] = ItemId.LeatherArmor;
        chestArmor[10] = ItemId.HolyChestplate;
        chestArmor[11] = ItemId.OrnateChestplate;
        chestArmor[12] = ItemId.PlateMail;
        chestArmor[13] = ItemId.ChainMail;
        chestArmor[14] = ItemId.RingMail;

        for (uint256 itemIndex = 0; itemIndex < chestArmor.length; itemIndex++) {
            uint8 item = chestArmor[itemIndex];
            assertTrue(ItemUtils.isChestArmor(item), "should be chest armor");
            assertFalse(ItemUtils.isNecklace(item), "not necklace");
            assertFalse(ItemUtils.isRing(item), "not ring3");
            assertFalse(ItemUtils.isWeapon(item), "not a weapon");
            assertFalse(ItemUtils.isHeadArmor(item), "not head armor");
            assertFalse(ItemUtils.isWaistArmor(item), "not waist armor");
            assertFalse(ItemUtils.isHandArmor(item), "not hand armor");
            assertFalse(ItemUtils.isFootArmor(item), "not foot armor");
        }
    }

    function test_is_head_armor() public pure {
        uint8[] memory headArmor = new uint8[](15);
        headArmor[0] = ItemId.Crown;
        headArmor[1] = ItemId.DivineHood;
        headArmor[2] = ItemId.SilkHood;
        headArmor[3] = ItemId.LinenHood;
        headArmor[4] = ItemId.Hood;
        headArmor[5] = ItemId.DemonCrown;
        headArmor[6] = ItemId.DragonsCrown;
        headArmor[7] = ItemId.WarCap;
        headArmor[8] = ItemId.LeatherCap;
        headArmor[9] = ItemId.Cap;
        headArmor[10] = ItemId.AncientHelm;
        headArmor[11] = ItemId.OrnateHelm;
        headArmor[12] = ItemId.GreatHelm;
        headArmor[13] = ItemId.FullHelm;
        headArmor[14] = ItemId.Helm;

        for (uint256 itemIndex = 0; itemIndex < headArmor.length; itemIndex++) {
            uint8 item = headArmor[itemIndex];
            assertTrue(ItemUtils.isHeadArmor(item), "should be head armor");
            assertFalse(ItemUtils.isNecklace(item), "not necklace");
            assertFalse(ItemUtils.isRing(item), "not ring4");
            assertFalse(ItemUtils.isWeapon(item), "not a weapon");
            assertFalse(ItemUtils.isChestArmor(item), "not chest armor");
            assertFalse(ItemUtils.isWaistArmor(item), "not waist armor");
            assertFalse(ItemUtils.isHandArmor(item), "not hand armor");
            assertFalse(ItemUtils.isFootArmor(item), "not foot armor");
        }
    }

    function test_is_waist_armor() public pure {
        uint8[] memory waistArmorItems = new uint8[](15);
        waistArmorItems[0] = ItemId.BrightsilkSash;
        waistArmorItems[1] = ItemId.SilkSash;
        waistArmorItems[2] = ItemId.WoolSash;
        waistArmorItems[3] = ItemId.LinenSash;
        waistArmorItems[4] = ItemId.Sash;
        waistArmorItems[5] = ItemId.DemonhideBelt;
        waistArmorItems[6] = ItemId.DragonskinBelt;
        waistArmorItems[7] = ItemId.StuddedLeatherBelt;
        waistArmorItems[8] = ItemId.HardLeatherBelt;
        waistArmorItems[9] = ItemId.LeatherBelt;
        waistArmorItems[10] = ItemId.OrnateBelt;
        waistArmorItems[11] = ItemId.WarBelt;
        waistArmorItems[12] = ItemId.PlatedBelt;
        waistArmorItems[13] = ItemId.MeshBelt;
        waistArmorItems[14] = ItemId.HeavyBelt;

        for (uint256 itemIndex = 0; itemIndex < waistArmorItems.length; itemIndex++) {
            uint8 item = waistArmorItems[itemIndex];
            assertTrue(ItemUtils.isWaistArmor(item), "should be waist armor");
            assertFalse(ItemUtils.isNecklace(item), "not necklace");
            assertFalse(ItemUtils.isRing(item), "not ring5");
            assertFalse(ItemUtils.isWeapon(item), "not a weapon");
            assertFalse(ItemUtils.isChestArmor(item), "not chest armor");
            assertFalse(ItemUtils.isHeadArmor(item), "not head armor");
            assertFalse(ItemUtils.isHandArmor(item), "not hand armor");
            assertFalse(ItemUtils.isFootArmor(item), "not foot armor");
        }
    }

    function test_is_hand_armor() public pure {
        uint8[] memory handArmorItems = new uint8[](15);
        handArmorItems[0] = ItemId.DivineGloves;
        handArmorItems[1] = ItemId.SilkGloves;
        handArmorItems[2] = ItemId.WoolGloves;
        handArmorItems[3] = ItemId.LinenGloves;
        handArmorItems[4] = ItemId.Gloves;
        handArmorItems[5] = ItemId.DemonsHands;
        handArmorItems[6] = ItemId.DragonskinGloves;
        handArmorItems[7] = ItemId.StuddedLeatherGloves;
        handArmorItems[8] = ItemId.HardLeatherGloves;
        handArmorItems[9] = ItemId.LeatherGloves;
        handArmorItems[10] = ItemId.HolyGauntlets;
        handArmorItems[11] = ItemId.OrnateGauntlets;
        handArmorItems[12] = ItemId.Gauntlets;
        handArmorItems[13] = ItemId.ChainGloves;
        handArmorItems[14] = ItemId.HeavyGloves;

        for (uint256 itemIndex = 0; itemIndex < handArmorItems.length; itemIndex++) {
            uint8 item = handArmorItems[itemIndex];
            assertTrue(ItemUtils.isHandArmor(item), "should be hand armor");
            assertFalse(ItemUtils.isNecklace(item), "not necklace");
            assertFalse(ItemUtils.isRing(item), "not ring6");
            assertFalse(ItemUtils.isWeapon(item), "not a weapon");
            assertFalse(ItemUtils.isChestArmor(item), "not chest armor");
            assertFalse(ItemUtils.isHeadArmor(item), "not head armor");
            assertFalse(ItemUtils.isWaistArmor(item), "not waist armor");
            assertFalse(ItemUtils.isFootArmor(item), "not foot armor");
        }
    }

    function test_is_foot_armor() public pure {
        uint8[] memory footArmorItems = new uint8[](15);
        footArmorItems[0] = ItemId.DivineSlippers;
        footArmorItems[1] = ItemId.SilkSlippers;
        footArmorItems[2] = ItemId.WoolShoes;
        footArmorItems[3] = ItemId.LinenShoes;
        footArmorItems[4] = ItemId.Shoes;
        footArmorItems[5] = ItemId.DemonhideBoots;
        footArmorItems[6] = ItemId.DragonskinBoots;
        footArmorItems[7] = ItemId.StuddedLeatherBoots;
        footArmorItems[8] = ItemId.HardLeatherBoots;
        footArmorItems[9] = ItemId.LeatherBoots;
        footArmorItems[10] = ItemId.HolyGreaves;
        footArmorItems[11] = ItemId.OrnateGreaves;
        footArmorItems[12] = ItemId.Greaves;
        footArmorItems[13] = ItemId.ChainBoots;
        footArmorItems[14] = ItemId.HeavyBoots;

        for (uint256 itemIndex = 0; itemIndex < footArmorItems.length; itemIndex++) {
            uint8 item = footArmorItems[itemIndex];
            assertTrue(ItemUtils.isFootArmor(item), "should be foot armor");
            assertFalse(ItemUtils.isNecklace(item), "not necklace");
            assertFalse(ItemUtils.isRing(item), "not ring7");
            assertFalse(ItemUtils.isWeapon(item), "not a weapon");
            assertFalse(ItemUtils.isChestArmor(item), "not chest armor");
            assertFalse(ItemUtils.isHeadArmor(item), "not head armor");
            assertFalse(ItemUtils.isWaistArmor(item), "not waist armor");
            assertFalse(ItemUtils.isHandArmor(item), "not hand armor");
        }
    }
}