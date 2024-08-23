// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../LootTypes.sol";
import "../LootConstants.sol";
import "../../combat/CombatTypes.sol";

library ItemUtils {
    function isNecklace(uint8 id) public pure returns (bool) {
        return id < ItemId.SilverRing;
    }

    function isRing(uint8 id) public pure returns (bool) {
        return id > ItemId.Amulet && id < ItemId.GhostWand;
    }

    function isWeapon(uint8 id) public pure returns (bool) {
        return (id > ItemId.GoldRing && id < ItemId.DivineRobe) ||
        (id > ItemId.Gloves && id < ItemId.DemonHusk) ||
            (id > ItemId.LeatherGloves && id < ItemId.HolyChestplate);
    }

    function isChestArmor(uint8 id) public pure returns (bool) {
        return (id > ItemId.Book && id < ItemId.Crown) ||
        (id > ItemId.ShortSword && id < ItemId.DemonCrown) ||
            (id > ItemId.Club && id < ItemId.AncientHelm);
    }

    function isHeadArmor(uint8 id) public pure returns (bool) {
        return (id > ItemId.Shirt && id < ItemId.BrightsilkSash) ||
        (id > ItemId.LeatherArmor && id < ItemId.DemonhideBelt) ||
            (id > ItemId.RingMail && id < ItemId.OrnateBelt);
    }

    function isWaistArmor(uint8 id) public pure returns (bool) {
        return (id > ItemId.Hood && id < ItemId.DivineSlippers) ||
        (id > ItemId.Cap && id < ItemId.DemonhideBoots) ||
            (id > ItemId.Helm && id < ItemId.HolyGreaves);
    }

    function isHandArmor(uint8 id) public pure returns (bool) {
        return (id > ItemId.Shoes && id < ItemId.Katana) ||
        (id > ItemId.LeatherBoots && id < ItemId.Warhammer) ||
            (id > ItemId.HeavyBoots);
    }

    function isFootArmor(uint8 id) public pure returns (bool) {
        return (id > ItemId.Sash && id < ItemId.DivineGloves) ||
        (id > ItemId.LeatherBelt && id < ItemId.DemonsHands) ||
            (id > ItemId.HeavyBelt && id < ItemId.HolyGauntlets);
    }

    function isMagic_or_Cloth(uint8 id) public pure returns (bool) {
        return (id > ItemId.GoldRing && id < ItemId.Katana);
    }

    function isBlade_or_Hide(uint8 id) public pure returns (bool) {
        return (id > ItemId.Gloves && id < ItemId.Warhammer);
    }

    function isBludgeon_or_Metal(uint8 id) public pure returns (bool) {
        return id > ItemId.LeatherGloves;
    }

    function getPendant() public pure returns (Loot memory) {
        return Loot(ItemId.Pendant, Tier.T1, ItemType.Necklace, Slot.Neck);
    }

    function getNecklace() public pure returns (Loot memory) {
        return Loot(ItemId.Necklace, Tier.T1, ItemType.Necklace, Slot.Neck);
    }

    function getAmulet() public pure returns (Loot memory) {
        return Loot(ItemId.Amulet, Tier.T1, ItemType.Necklace, Slot.Neck);
    }

    function getBronzeRing() public pure returns (Loot memory) {
        return Loot(ItemId.BronzeRing, Tier.T3, ItemType.Ring, Slot.Ring);
    }

    function getSilverRing() public pure returns (Loot memory) {
        return Loot(ItemId.SilverRing, Tier.T2, ItemType.Ring, Slot.Ring);
    }

    function getGoldRing() public pure returns (Loot memory) {
        return Loot(ItemId.GoldRing, Tier.T1, ItemType.Ring, Slot.Ring);
    }

    function getPlatinumRing() public pure returns (Loot memory) {
        return Loot(ItemId.PlatinumRing, Tier.T1, ItemType.Ring, Slot.Ring);
    }

    function getTitaniumRing() public pure returns (Loot memory) {
        return Loot(ItemId.TitaniumRing, Tier.T1, ItemType.Ring, Slot.Ring);
    }

    function getGhostWand() public pure returns (Loot memory) {
        return Loot(ItemId.GhostWand, Tier.T1, ItemType.Magic_or_Cloth, Slot.Weapon);
    }

    function getGraveWand() public pure returns (Loot memory) {
        return Loot(ItemId.GraveWand, Tier.T2, ItemType.Magic_or_Cloth, Slot.Weapon);
    }

    function getBoneWand() public pure returns (Loot memory) {
        return Loot(ItemId.BoneWand, Tier.T3, ItemType.Magic_or_Cloth, Slot.Weapon);
    }

    function getWand() public pure returns (Loot memory) {
        return Loot(ItemId.Wand, Tier.T5, ItemType.Magic_or_Cloth, Slot.Weapon);
    }

    function getGrimoire() public pure returns (Loot memory) {
        return Loot(ItemId.Grimoire, Tier.T1, ItemType.Magic_or_Cloth, Slot.Weapon);
    }

    function getChronicle() public pure returns (Loot memory) {
        return Loot(ItemId.Chronicle, Tier.T2, ItemType.Magic_or_Cloth, Slot.Weapon);
    }

    function getTome() public pure returns (Loot memory) {
        return Loot(ItemId.Tome, Tier.T3, ItemType.Magic_or_Cloth, Slot.Weapon);
    }

    function getBook() public pure returns (Loot memory) {
        return Loot(ItemId.Book, Tier.T5, ItemType.Magic_or_Cloth, Slot.Weapon);
    }

    function getDivineRobe() public pure returns (Loot memory) {
        return Loot(ItemId.DivineRobe, Tier.T1, ItemType.Magic_or_Cloth, Slot.Chest);
    }

    function getSilkRobe() public pure returns (Loot memory) {
        return Loot(ItemId.SilkRobe, Tier.T2, ItemType.Magic_or_Cloth, Slot.Chest);
    }

    function getLinenRobe() public pure returns (Loot memory) {
        return Loot(ItemId.LinenRobe, Tier.T3, ItemType.Magic_or_Cloth, Slot.Chest);
    }

    function getRobe() public pure returns (Loot memory) {
        return Loot(ItemId.Robe, Tier.T4, ItemType.Magic_or_Cloth, Slot.Chest);
    }

    function getShirt() public pure returns (Loot memory) {
        return Loot(ItemId.Shirt, Tier.T5, ItemType.Magic_or_Cloth, Slot.Chest);
    }

    function getCrown() public pure returns (Loot memory) {
        return Loot(ItemId.Crown, Tier.T1, ItemType.Magic_or_Cloth, Slot.Head);
    }

    function getDivineHood() public pure returns (Loot memory) {
        return Loot(ItemId.DivineHood, Tier.T2, ItemType.Magic_or_Cloth, Slot.Head);
    }

    function getSilkHood() public pure returns (Loot memory) {
        return Loot(ItemId.SilkHood, Tier.T3, ItemType.Magic_or_Cloth, Slot.Head);
    }

    function getLinenHood() public pure returns (Loot memory) {
        return Loot(ItemId.LinenHood, Tier.T4, ItemType.Magic_or_Cloth, Slot.Head);
    }

    function getHood() public pure returns (Loot memory) {
        return Loot(ItemId.Hood, Tier.T5, ItemType.Magic_or_Cloth, Slot.Head);
    }

    function getBrightsilkSash() public pure returns (Loot memory) {
        return Loot(ItemId.BrightsilkSash, Tier.T1, ItemType.Magic_or_Cloth, Slot.Waist);
    }

    function getSilkSash() public pure returns (Loot memory) {
        return Loot(ItemId.SilkSash, Tier.T2, ItemType.Magic_or_Cloth, Slot.Waist);
    }

    function getWoolSash() public pure returns (Loot memory) {
        return Loot(ItemId.WoolSash, Tier.T3, ItemType.Magic_or_Cloth, Slot.Waist);
    }

    function getLinenSash() public pure returns (Loot memory) {
        return Loot(ItemId.LinenSash, Tier.T4, ItemType.Magic_or_Cloth, Slot.Waist);
    }

    function getSash() public pure returns (Loot memory) {
        return Loot(ItemId.Sash, Tier.T5, ItemType.Magic_or_Cloth, Slot.Waist);
    }

    function getDivineSlippers() public pure returns (Loot memory) {
        return Loot(ItemId.DivineSlippers, Tier.T1, ItemType.Magic_or_Cloth, Slot.Foot);
    }

    function getSilkSlippers() public pure returns (Loot memory) {
        return Loot(ItemId.SilkSlippers, Tier.T2, ItemType.Magic_or_Cloth, Slot.Foot);
    }

    function getWoolShoes() public pure returns (Loot memory) {
        return Loot(ItemId.WoolShoes, Tier.T3, ItemType.Magic_or_Cloth, Slot.Foot);
    }

    function getLinenShoes() public pure returns (Loot memory) {
        return Loot(ItemId.LinenShoes, Tier.T4, ItemType.Magic_or_Cloth, Slot.Foot);
    }

    function getShoes() public pure returns (Loot memory) {
        return Loot(ItemId.Shoes, Tier.T5, ItemType.Magic_or_Cloth, Slot.Foot);
    }

    function getDivineGloves() public pure returns (Loot memory) {
        return Loot(ItemId.DivineGloves, Tier.T1, ItemType.Magic_or_Cloth, Slot.Hand);
    }

    function getSilkGloves() public pure returns (Loot memory) {
        return Loot(ItemId.SilkGloves, Tier.T2, ItemType.Magic_or_Cloth, Slot.Hand);
    }

    function getWoolGloves() public pure returns (Loot memory) {
        return Loot(ItemId.WoolGloves, Tier.T3, ItemType.Magic_or_Cloth, Slot.Hand);
    }

    function getLinenGloves() public pure returns (Loot memory) {
        return Loot(ItemId.LinenGloves, Tier.T4, ItemType.Magic_or_Cloth, Slot.Hand);
    }

    function getGloves() public pure returns (Loot memory) {
        return Loot(ItemId.Gloves, Tier.T5, ItemType.Magic_or_Cloth, Slot.Hand);
    }

    function getKatana() public pure returns (Loot memory) {
        return Loot(ItemId.Katana, Tier.T1, ItemType.Blade_or_Hide, Slot.Weapon);
    }

    function getFalchion() public pure returns (Loot memory) {
        return Loot(ItemId.Falchion, Tier.T2, ItemType.Blade_or_Hide, Slot.Weapon);
    }

    function getScimitar() public pure returns (Loot memory) {
        return Loot(ItemId.Scimitar, Tier.T3, ItemType.Blade_or_Hide, Slot.Weapon);
    }

    function getLongSword() public pure returns (Loot memory) {
        return Loot(ItemId.LongSword, Tier.T4, ItemType.Blade_or_Hide, Slot.Weapon);
    }

    function getShortSword() public pure returns (Loot memory) {
        return Loot(ItemId.ShortSword, Tier.T5, ItemType.Blade_or_Hide, Slot.Weapon);
    }

    function getDemonHusk() public pure returns (Loot memory) {
        return Loot(ItemId.DemonHusk, Tier.T1, ItemType.Blade_or_Hide, Slot.Chest);
    }

    function getDragonskinArmor() public pure returns (Loot memory) {
        return Loot(ItemId.DragonskinArmor, Tier.T2, ItemType.Blade_or_Hide, Slot.Chest);
    }

    function getStuddedLeatherArmor() public pure returns (Loot memory) {
        return Loot(ItemId.StuddedLeatherArmor, Tier.T3, ItemType.Blade_or_Hide, Slot.Chest);
    }

    function getHardLeatherArmor() public pure returns (Loot memory) {
        return Loot(ItemId.HardLeatherArmor, Tier.T4, ItemType.Blade_or_Hide, Slot.Chest);
    }

    function getLeatherArmor() public pure returns (Loot memory) {
        return Loot(ItemId.LeatherArmor, Tier.T5, ItemType.Blade_or_Hide, Slot.Chest);
    }

    function getDemonCrown() public pure returns (Loot memory) {
        return Loot(ItemId.DemonCrown, Tier.T1, ItemType.Blade_or_Hide, Slot.Head);
    }

    function getDragonsCrown() public pure returns (Loot memory) {
        return Loot(ItemId.DragonsCrown, Tier.T2, ItemType.Blade_or_Hide, Slot.Head);
    }

    function getWarCap() public pure returns (Loot memory) {
        return Loot(ItemId.WarCap, Tier.T3, ItemType.Blade_or_Hide, Slot.Head);
    }

    function getLeatherCap() public pure returns (Loot memory) {
        return Loot(ItemId.LeatherCap, Tier.T4, ItemType.Blade_or_Hide, Slot.Head);
    }

    function getCap() public pure returns (Loot memory) {
        return Loot(ItemId.Cap, Tier.T5, ItemType.Blade_or_Hide, Slot.Head);
    }

    function getDemonhideBelt() public pure returns (Loot memory) {
        return Loot(ItemId.DemonhideBelt, Tier.T1, ItemType.Blade_or_Hide, Slot.Waist);
    }

    function getDragonskinBelt() public pure returns (Loot memory) {
        return Loot(ItemId.DragonskinBelt, Tier.T2, ItemType.Blade_or_Hide, Slot.Waist);
    }

    function getStuddedLeatherBelt() public pure returns (Loot memory) {
        return Loot(ItemId.StuddedLeatherBelt, Tier.T3, ItemType.Blade_or_Hide, Slot.Waist);
    }

    function getHardLeatherBelt() public pure returns (Loot memory) {
        return Loot(ItemId.HardLeatherBelt, Tier.T4, ItemType.Blade_or_Hide, Slot.Waist);
    }

    function getLeatherBelt() public pure returns (Loot memory) {
        return Loot(ItemId.LeatherBelt, Tier.T5, ItemType.Blade_or_Hide, Slot.Waist);
    }

    function getDemonhideBoots() public pure returns (Loot memory) {
        return Loot(ItemId.DemonhideBoots, Tier.T1, ItemType.Blade_or_Hide, Slot.Foot);
    }

    function getDragonskinBoots() public pure returns (Loot memory) {
        return Loot(ItemId.DragonskinBoots, Tier.T2, ItemType.Blade_or_Hide, Slot.Foot);
    }

    function getStuddedLeatherBoots() public pure returns (Loot memory) {
        return Loot(ItemId.StuddedLeatherBoots, Tier.T3, ItemType.Blade_or_Hide, Slot.Foot);
    }

    function getHardLeatherBoots() public pure returns (Loot memory) {
        return Loot(ItemId.HardLeatherBoots, Tier.T4, ItemType.Blade_or_Hide, Slot.Foot);
    }

    function getLeatherBoots() public pure returns (Loot memory) {
        return Loot(ItemId.LeatherBoots, Tier.T5, ItemType.Blade_or_Hide, Slot.Foot);
    }

    function getDemonsHands() public pure returns (Loot memory) {
        return Loot(ItemId.DemonsHands, Tier.T1, ItemType.Blade_or_Hide, Slot.Hand);
    }

    function getDragonskinGloves() public pure returns (Loot memory) {
        return Loot(ItemId.DragonskinGloves, Tier.T2, ItemType.Blade_or_Hide, Slot.Hand);
    }

    function getStuddedLeatherGloves() public pure returns (Loot memory) {
        return Loot(ItemId.StuddedLeatherGloves, Tier.T3, ItemType.Blade_or_Hide, Slot.Hand);
    }

    function getHardLeatherGloves() public pure returns (Loot memory) {
        return Loot(ItemId.HardLeatherGloves, Tier.T4, ItemType.Blade_or_Hide, Slot.Hand);
    }

    function getLeatherGloves() public pure returns (Loot memory) {
        return Loot(ItemId.LeatherGloves, Tier.T5, ItemType.Blade_or_Hide, Slot.Hand);
    }

    function getWarhammer() public pure returns (Loot memory) {
        return Loot(ItemId.Warhammer, Tier.T1, ItemType.Bludgeon_or_Metal, Slot.Weapon);
    }

    function getQuarterstaff() public pure returns (Loot memory) {
        return Loot(ItemId.Quarterstaff, Tier.T2, ItemType.Bludgeon_or_Metal, Slot.Weapon);
    }

    function getMaul() public pure returns (Loot memory) {
        return Loot(ItemId.Maul, Tier.T3, ItemType.Bludgeon_or_Metal, Slot.Weapon);
    }

    function getMace() public pure returns (Loot memory) {
        return Loot(ItemId.Mace, Tier.T4, ItemType.Bludgeon_or_Metal, Slot.Weapon);
    }

    function getClub() public pure returns (Loot memory) {
        return Loot(ItemId.Club, Tier.T5, ItemType.Bludgeon_or_Metal, Slot.Weapon);
    }

    function getHolyChestplate() public pure returns (Loot memory) {
        return Loot(ItemId.HolyChestplate, Tier.T1, ItemType.Bludgeon_or_Metal, Slot.Chest);
    }

    function getOrnateChestplate() public pure returns (Loot memory) {
        return Loot(ItemId.OrnateChestplate, Tier.T2, ItemType.Bludgeon_or_Metal, Slot.Chest);
    }

    function getPlateMail() public pure returns (Loot memory) {
        return Loot(ItemId.PlateMail, Tier.T3, ItemType.Bludgeon_or_Metal, Slot.Chest);
    }

    function getChainMail() public pure returns (Loot memory) {
        return Loot(ItemId.ChainMail, Tier.T4, ItemType.Bludgeon_or_Metal, Slot.Chest);
    }

    function getRingMail() public pure returns (Loot memory) {
        return Loot(ItemId.RingMail, Tier.T5, ItemType.Bludgeon_or_Metal, Slot.Chest);
    }

    function getAncientHelm() public pure returns (Loot memory) {
        return Loot(ItemId.AncientHelm, Tier.T1, ItemType.Bludgeon_or_Metal, Slot.Head);
    }

    function getOrnateHelm() public pure returns (Loot memory) {
        return Loot(ItemId.OrnateHelm, Tier.T2, ItemType.Bludgeon_or_Metal, Slot.Head);
    }

    function getGreatHelm() public pure returns (Loot memory) {
        return Loot(ItemId.GreatHelm, Tier.T3, ItemType.Bludgeon_or_Metal, Slot.Head);
    }

    function getFullHelm() public pure returns (Loot memory) {
        return Loot(ItemId.FullHelm, Tier.T4, ItemType.Bludgeon_or_Metal, Slot.Head);
    }

    function getHelm() public pure returns (Loot memory) {
        return Loot(ItemId.Helm, Tier.T5, ItemType.Bludgeon_or_Metal, Slot.Head);
    }

    function getOrnateBelt() public pure returns (Loot memory) {
        return Loot(ItemId.OrnateBelt, Tier.T1, ItemType.Bludgeon_or_Metal, Slot.Waist);
    }

    function getWarBelt() public pure returns (Loot memory) {
        return Loot(ItemId.WarBelt, Tier.T2, ItemType.Bludgeon_or_Metal, Slot.Waist);
    }

    function getPlatedBelt() public pure returns (Loot memory) {
        return Loot(ItemId.PlatedBelt, Tier.T3, ItemType.Bludgeon_or_Metal, Slot.Waist);
    }

    function getMeshBelt() public pure returns (Loot memory) {
        return Loot(ItemId.MeshBelt, Tier.T4, ItemType.Bludgeon_or_Metal, Slot.Waist);
    }

    function getHeavyBelt() public pure returns (Loot memory) {
        return Loot(ItemId.HeavyBelt, Tier.T5, ItemType.Bludgeon_or_Metal, Slot.Waist);
    }

    function getHolyGreaves() public pure returns (Loot memory) {
        return Loot(ItemId.HolyGreaves, Tier.T1, ItemType.Bludgeon_or_Metal, Slot.Foot);
    }

    function getOrnateGreaves() public pure returns (Loot memory) {
        return Loot(ItemId.OrnateGreaves, Tier.T2, ItemType.Bludgeon_or_Metal, Slot.Foot);
    }

    function getGreaves() public pure returns (Loot memory) {
        return Loot(ItemId.Greaves, Tier.T3, ItemType.Bludgeon_or_Metal, Slot.Foot);
    }

    function getChainBoots() public pure returns (Loot memory) {
        return Loot(ItemId.ChainBoots, Tier.T4, ItemType.Bludgeon_or_Metal, Slot.Foot);
    }

    function getHeavyBoots() public pure returns (Loot memory) {
        return Loot(ItemId.HeavyBoots, Tier.T5, ItemType.Bludgeon_or_Metal, Slot.Foot);
    }

    function getHolyGauntlets() public pure returns (Loot memory) {
        return Loot(ItemId.HolyGauntlets, Tier.T1, ItemType.Bludgeon_or_Metal, Slot.Hand);
    }

    function getOrnateGauntlets() public pure returns (Loot memory) {
        return Loot(ItemId.OrnateGauntlets, Tier.T2, ItemType.Bludgeon_or_Metal, Slot.Hand);
    }

    function getGauntlets() public pure returns (Loot memory) {
        return Loot(ItemId.Gauntlets, Tier.T3, ItemType.Bludgeon_or_Metal, Slot.Hand);
    }

    function getChainGloves() public pure returns (Loot memory) {
        return Loot(ItemId.ChainGloves, Tier.T4, ItemType.Bludgeon_or_Metal, Slot.Hand);
    }

    function getHeavyGloves() public pure returns (Loot memory) {
        return Loot(ItemId.HeavyGloves, Tier.T5, ItemType.Bludgeon_or_Metal, Slot.Hand);
    }

    function getBlankItem() public pure returns (Loot memory) {
        return Loot(0, Tier.None, ItemType.None, Slot.None);
    }

    function getT5Items() public pure returns (uint8[] memory) {
        uint8[] memory items = new uint8[](19);
        items[0] = ItemId.Book;
        items[1] = ItemId.Wand;
        items[2] = ItemId.Hood;
        items[3] = ItemId.Sash;
        items[4] = ItemId.Shirt;
        items[5] = ItemId.Shoes;
        items[6] = ItemId.Gloves;
        items[7] = ItemId.Club;
        items[8] = ItemId.Helm;
        items[9] = ItemId.RingMail;
        items[10] = ItemId.HeavyBoots;
        items[11] = ItemId.HeavyBelt;
        items[12] = ItemId.HeavyGloves;
        items[13] = ItemId.ShortSword;
        items[14] = ItemId.LeatherBelt;
        items[15] = ItemId.LeatherBoots;
        items[16] = ItemId.LeatherArmor;
        items[17] = ItemId.LeatherGloves;
        items[18] = ItemId.Cap;
        return items;
    }

    function getT4Items() public pure returns (uint8[] memory) {
        uint8[] memory items = new uint8[](17);
        items[0] = ItemId.LongSword;
        items[1] = ItemId.HardLeatherBelt;
        items[2] = ItemId.HardLeatherBoots;
        items[3] = ItemId.HardLeatherArmor;
        items[4] = ItemId.LeatherCap;
        items[5] = ItemId.HardLeatherGloves;
        items[6] = ItemId.Mace;
        items[7] = ItemId.ChainMail;
        items[8] = ItemId.FullHelm;
        items[9] = ItemId.ChainBoots;
        items[10] = ItemId.ChainGloves;
        items[11] = ItemId.MeshBelt;
        items[12] = ItemId.Robe;
        items[13] = ItemId.LinenHood;
        items[14] = ItemId.LinenSash;
        items[15] = ItemId.LinenShoes;
        items[16] = ItemId.LinenGloves;
        return items;
    }

    function getT3Items() public pure returns (uint8[] memory) {
        uint8[] memory items = new uint8[](19);
        items[0] = ItemId.Tome;
        items[1] = ItemId.BoneWand;
        items[2] = ItemId.LinenRobe;
        items[3] = ItemId.SilkHood;
        items[4] = ItemId.WoolSash;
        items[5] = ItemId.WoolShoes;
        items[6] = ItemId.WoolGloves;
        items[7] = ItemId.Scimitar;
        items[8] = ItemId.StuddedLeatherArmor;
        items[9] = ItemId.StuddedLeatherBoots;
        items[10] = ItemId.StuddedLeatherBelt;
        items[11] = ItemId.StuddedLeatherGloves;
        items[12] = ItemId.WarCap;
        items[13] = ItemId.Maul;
        items[14] = ItemId.Greaves;
        items[15] = ItemId.Gauntlets;
        items[16] = ItemId.PlateMail;
        items[17] = ItemId.GreatHelm;
        items[18] = ItemId.PlatedBelt;
        return items;
    }

    function getT2Items() public pure returns (uint8[] memory) {
        uint8[] memory items = new uint8[](19);
        items[0] = ItemId.GraveWand;
        items[1] = ItemId.Chronicle;
        items[2] = ItemId.SilkRobe;
        items[3] = ItemId.DivineHood;
        items[4] = ItemId.SilkSash;
        items[5] = ItemId.SilkSlippers;
        items[6] = ItemId.SilkGloves;
        items[7] = ItemId.Falchion;
        items[8] = ItemId.DragonsCrown;
        items[9] = ItemId.DragonskinBelt;
        items[10] = ItemId.DragonskinBoots;
        items[11] = ItemId.DragonskinArmor;
        items[12] = ItemId.DragonskinGloves;
        items[13] = ItemId.Quarterstaff;
        items[14] = ItemId.OrnateChestplate;
        items[15] = ItemId.WarBelt;
        items[16] = ItemId.OrnateHelm;
        items[17] = ItemId.OrnateGreaves;
        items[18] = ItemId.OrnateGauntlets;
        return items;
    }

    function getT1Items() public pure returns (uint8[] memory) {
        uint8[] memory items = new uint8[](19);
        items[0] = ItemId.GhostWand;
        items[1] = ItemId.Grimoire;
        items[2] = ItemId.DivineRobe;
        items[3] = ItemId.Crown;
        items[4] = ItemId.BrightsilkSash;
        items[5] = ItemId.DivineSlippers;
        items[6] = ItemId.DivineGloves;
        items[7] = ItemId.Katana;
        items[8] = ItemId.DemonHusk;
        items[9] = ItemId.DemonCrown;
        items[10] = ItemId.DemonhideBelt;
        items[11] = ItemId.DemonsHands;
        items[12] = ItemId.DemonhideBoots;
        items[13] = ItemId.Warhammer;
        items[14] = ItemId.HolyChestplate;
        items[15] = ItemId.AncientHelm;
        items[16] = ItemId.HolyGreaves;
        items[17] = ItemId.HolyGauntlets;
        items[18] = ItemId.OrnateBelt;
        return items;
    }

    function getJewelryItems() public pure returns (uint8[] memory) {
        uint8[] memory items = new uint8[](8);
        items[0] = ItemId.Necklace;
        items[1] = ItemId.Pendant;
        items[2] = ItemId.Amulet;
        items[3] = ItemId.GoldRing;
        items[4] = ItemId.SilverRing;
        items[5] = ItemId.BronzeRing;
        items[6] = ItemId.PlatinumRing;
        items[7] = ItemId.TitaniumRing;
        return items;
    }
}