// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../../Types.sol";
import "../LootConstants.sol";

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

    function getPendant() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Pendant, Types.Tier.T1, Types.ItemType.Necklace, Types.Slot.Neck);
    }

    function getNecklace() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Necklace, Types.Tier.T1, Types.ItemType.Necklace, Types.Slot.Neck);
    }

    function getAmulet() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Amulet, Types.Tier.T1, Types.ItemType.Necklace, Types.Slot.Neck);
    }

    function getBronzeRing() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.BronzeRing, Types.Tier.T3, Types.ItemType.Ring, Types.Slot.Ring);
    }

    function getSilverRing() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.SilverRing, Types.Tier.T2, Types.ItemType.Ring, Types.Slot.Ring);
    }

    function getGoldRing() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.GoldRing, Types.Tier.T1, Types.ItemType.Ring, Types.Slot.Ring);
    }

    function getPlatinumRing() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.PlatinumRing, Types.Tier.T1, Types.ItemType.Ring, Types.Slot.Ring);
    }

    function getTitaniumRing() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.TitaniumRing, Types.Tier.T1, Types.ItemType.Ring, Types.Slot.Ring);
    }

    function getGhostWand() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.GhostWand, Types.Tier.T1, Types.ItemType.Magic_or_Cloth, Types.Slot.Weapon);
    }

    function getGraveWand() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.GraveWand, Types.Tier.T2, Types.ItemType.Magic_or_Cloth, Types.Slot.Weapon);
    }

    function getBoneWand() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.BoneWand, Types.Tier.T3, Types.ItemType.Magic_or_Cloth, Types.Slot.Weapon);
    }

    function getWand() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Wand, Types.Tier.T5, Types.ItemType.Magic_or_Cloth, Types.Slot.Weapon);
    }

    function getGrimoire() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Grimoire, Types.Tier.T1, Types.ItemType.Magic_or_Cloth, Types.Slot.Weapon);
    }

    function getChronicle() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Chronicle, Types.Tier.T2, Types.ItemType.Magic_or_Cloth, Types.Slot.Weapon);
    }

    function getTome() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Tome, Types.Tier.T3, Types.ItemType.Magic_or_Cloth, Types.Slot.Weapon);
    }

    function getBook() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Book, Types.Tier.T5, Types.ItemType.Magic_or_Cloth, Types.Slot.Weapon);
    }

    function getDivineRobe() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DivineRobe, Types.Tier.T1, Types.ItemType.Magic_or_Cloth, Types.Slot.Chest);
    }

    function getSilkRobe() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.SilkRobe, Types.Tier.T2, Types.ItemType.Magic_or_Cloth, Types.Slot.Chest);
    }

    function getLinenRobe() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LinenRobe, Types.Tier.T3, Types.ItemType.Magic_or_Cloth, Types.Slot.Chest);
    }

    function getRobe() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Robe, Types.Tier.T4, Types.ItemType.Magic_or_Cloth, Types.Slot.Chest);
    }

    function getShirt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Shirt, Types.Tier.T5, Types.ItemType.Magic_or_Cloth, Types.Slot.Chest);
    }

    function getCrown() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Crown, Types.Tier.T1, Types.ItemType.Magic_or_Cloth, Types.Slot.Head);
    }

    function getDivineHood() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DivineHood, Types.Tier.T2, Types.ItemType.Magic_or_Cloth, Types.Slot.Head);
    }

    function getSilkHood() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.SilkHood, Types.Tier.T3, Types.ItemType.Magic_or_Cloth, Types.Slot.Head);
    }

    function getLinenHood() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LinenHood, Types.Tier.T4, Types.ItemType.Magic_or_Cloth, Types.Slot.Head);
    }

    function getHood() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Hood, Types.Tier.T5, Types.ItemType.Magic_or_Cloth, Types.Slot.Head);
    }

    function getBrightsilkSash() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.BrightsilkSash, Types.Tier.T1, Types.ItemType.Magic_or_Cloth, Types.Slot.Waist);
    }

    function getSilkSash() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.SilkSash, Types.Tier.T2, Types.ItemType.Magic_or_Cloth, Types.Slot.Waist);
    }

    function getWoolSash() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.WoolSash, Types.Tier.T3, Types.ItemType.Magic_or_Cloth, Types.Slot.Waist);
    }

    function getLinenSash() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LinenSash, Types.Tier.T4, Types.ItemType.Magic_or_Cloth, Types.Slot.Waist);
    }

    function getSash() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Sash, Types.Tier.T5, Types.ItemType.Magic_or_Cloth, Types.Slot.Waist);
    }

    function getDivineSlippers() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DivineSlippers, Types.Tier.T1, Types.ItemType.Magic_or_Cloth, Types.Slot.Foot);
    }

    function getSilkSlippers() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.SilkSlippers, Types.Tier.T2, Types.ItemType.Magic_or_Cloth, Types.Slot.Foot);
    }

    function getWoolShoes() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.WoolShoes, Types.Tier.T3, Types.ItemType.Magic_or_Cloth, Types.Slot.Foot);
    }

    function getLinenShoes() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LinenShoes, Types.Tier.T4, Types.ItemType.Magic_or_Cloth, Types.Slot.Foot);
    }

    function getShoes() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Shoes, Types.Tier.T5, Types.ItemType.Magic_or_Cloth, Types.Slot.Foot);
    }

    function getDivineGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DivineGloves, Types.Tier.T1, Types.ItemType.Magic_or_Cloth, Types.Slot.Hand);
    }

    function getSilkGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.SilkGloves, Types.Tier.T2, Types.ItemType.Magic_or_Cloth, Types.Slot.Hand);
    }

    function getWoolGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.WoolGloves, Types.Tier.T3, Types.ItemType.Magic_or_Cloth, Types.Slot.Hand);
    }

    function getLinenGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LinenGloves, Types.Tier.T4, Types.ItemType.Magic_or_Cloth, Types.Slot.Hand);
    }

    function getGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Gloves, Types.Tier.T5, Types.ItemType.Magic_or_Cloth, Types.Slot.Hand);
    }

    function getKatana() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Katana, Types.Tier.T1, Types.ItemType.Blade_or_Hide, Types.Slot.Weapon);
    }

    function getFalchion() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Falchion, Types.Tier.T2, Types.ItemType.Blade_or_Hide, Types.Slot.Weapon);
    }

    function getScimitar() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Scimitar, Types.Tier.T3, Types.ItemType.Blade_or_Hide, Types.Slot.Weapon);
    }

    function getLongSword() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LongSword, Types.Tier.T4, Types.ItemType.Blade_or_Hide, Types.Slot.Weapon);
    }

    function getShortSword() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.ShortSword, Types.Tier.T5, Types.ItemType.Blade_or_Hide, Types.Slot.Weapon);
    }

    function getDemonHusk() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DemonHusk, Types.Tier.T1, Types.ItemType.Blade_or_Hide, Types.Slot.Chest);
    }

    function getDragonskinArmor() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DragonskinArmor, Types.Tier.T2, Types.ItemType.Blade_or_Hide, Types.Slot.Chest);
    }

    function getStuddedLeatherArmor() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.StuddedLeatherArmor, Types.Tier.T3, Types.ItemType.Blade_or_Hide, Types.Slot.Chest);
    }

    function getHardLeatherArmor() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.HardLeatherArmor, Types.Tier.T4, Types.ItemType.Blade_or_Hide, Types.Slot.Chest);
    }

    function getLeatherArmor() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LeatherArmor, Types.Tier.T5, Types.ItemType.Blade_or_Hide, Types.Slot.Chest);
    }

    function getDemonCrown() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DemonCrown, Types.Tier.T1, Types.ItemType.Blade_or_Hide, Types.Slot.Head);
    }

    function getDragonsCrown() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DragonsCrown, Types.Tier.T2, Types.ItemType.Blade_or_Hide, Types.Slot.Head);
    }

    function getWarCap() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.WarCap, Types.Tier.T3, Types.ItemType.Blade_or_Hide, Types.Slot.Head);
    }

    function getLeatherCap() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LeatherCap, Types.Tier.T4, Types.ItemType.Blade_or_Hide, Types.Slot.Head);
    }

    function getCap() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Cap, Types.Tier.T5, Types.ItemType.Blade_or_Hide, Types.Slot.Head);
    }

    function getDemonhideBelt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DemonhideBelt, Types.Tier.T1, Types.ItemType.Blade_or_Hide, Types.Slot.Waist);
    }

    function getDragonskinBelt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DragonskinBelt, Types.Tier.T2, Types.ItemType.Blade_or_Hide, Types.Slot.Waist);
    }

    function getStuddedLeatherBelt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.StuddedLeatherBelt, Types.Tier.T3, Types.ItemType.Blade_or_Hide, Types.Slot.Waist);
    }

    function getHardLeatherBelt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.HardLeatherBelt, Types.Tier.T4, Types.ItemType.Blade_or_Hide, Types.Slot.Waist);
    }

    function getLeatherBelt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LeatherBelt, Types.Tier.T5, Types.ItemType.Blade_or_Hide, Types.Slot.Waist);
    }

    function getDemonhideBoots() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DemonhideBoots, Types.Tier.T1, Types.ItemType.Blade_or_Hide, Types.Slot.Foot);
    }

    function getDragonskinBoots() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DragonskinBoots, Types.Tier.T2, Types.ItemType.Blade_or_Hide, Types.Slot.Foot);
    }

    function getStuddedLeatherBoots() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.StuddedLeatherBoots, Types.Tier.T3, Types.ItemType.Blade_or_Hide, Types.Slot.Foot);
    }

    function getHardLeatherBoots() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.HardLeatherBoots, Types.Tier.T4, Types.ItemType.Blade_or_Hide, Types.Slot.Foot);
    }

    function getLeatherBoots() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LeatherBoots, Types.Tier.T5, Types.ItemType.Blade_or_Hide, Types.Slot.Foot);
    }

    function getDemonsHands() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DemonsHands, Types.Tier.T1, Types.ItemType.Blade_or_Hide, Types.Slot.Hand);
    }

    function getDragonskinGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.DragonskinGloves, Types.Tier.T2, Types.ItemType.Blade_or_Hide, Types.Slot.Hand);
    }

    function getStuddedLeatherGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.StuddedLeatherGloves, Types.Tier.T3, Types.ItemType.Blade_or_Hide, Types.Slot.Hand);
    }

    function getHardLeatherGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.HardLeatherGloves, Types.Tier.T4, Types.ItemType.Blade_or_Hide, Types.Slot.Hand);
    }

    function getLeatherGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.LeatherGloves, Types.Tier.T5, Types.ItemType.Blade_or_Hide, Types.Slot.Hand);
    }

    function getWarhammer() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Warhammer, Types.Tier.T1, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Weapon);
    }

    function getQuarterstaff() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Quarterstaff, Types.Tier.T2, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Weapon);
    }

    function getMaul() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Maul, Types.Tier.T3, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Weapon);
    }

    function getMace() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Mace, Types.Tier.T4, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Weapon);
    }

    function getClub() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Club, Types.Tier.T5, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Weapon);
    }

    function getHolyChestplate() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.HolyChestplate, Types.Tier.T1, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Chest);
    }

    function getOrnateChestplate() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.OrnateChestplate, Types.Tier.T2, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Chest);
    }

    function getPlateMail() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.PlateMail, Types.Tier.T3, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Chest);
    }

    function getChainMail() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.ChainMail, Types.Tier.T4, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Chest);
    }

    function getRingMail() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.RingMail, Types.Tier.T5, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Chest);
    }

    function getAncientHelm() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.AncientHelm, Types.Tier.T1, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Head);
    }

    function getOrnateHelm() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.OrnateHelm, Types.Tier.T2, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Head);
    }

    function getGreatHelm() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.GreatHelm, Types.Tier.T3, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Head);
    }

    function getFullHelm() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.FullHelm, Types.Tier.T4, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Head);
    }

    function getHelm() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Helm, Types.Tier.T5, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Head);
    }

    function getOrnateBelt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.OrnateBelt, Types.Tier.T1, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Waist);
    }

    function getWarBelt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.WarBelt, Types.Tier.T2, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Waist);
    }

    function getPlatedBelt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.PlatedBelt, Types.Tier.T3, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Waist);
    }

    function getMeshBelt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.MeshBelt, Types.Tier.T4, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Waist);
    }

    function getHeavyBelt() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.HeavyBelt, Types.Tier.T5, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Waist);
    }

    function getHolyGreaves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.HolyGreaves, Types.Tier.T1, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Foot);
    }

    function getOrnateGreaves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.OrnateGreaves, Types.Tier.T2, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Foot);
    }

    function getGreaves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Greaves, Types.Tier.T3, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Foot);
    }

    function getChainBoots() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.ChainBoots, Types.Tier.T4, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Foot);
    }

    function getHeavyBoots() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.HeavyBoots, Types.Tier.T5, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Foot);
    }

    function getHolyGauntlets() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.HolyGauntlets, Types.Tier.T1, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Hand);
    }

    function getOrnateGauntlets() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.OrnateGauntlets, Types.Tier.T2, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Hand);
    }

    function getGauntlets() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.Gauntlets, Types.Tier.T3, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Hand);
    }

    function getChainGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.ChainGloves, Types.Tier.T4, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Hand);
    }

    function getHeavyGloves() public pure returns (Types.Loot memory) {
        return Types.Loot(ItemId.HeavyGloves, Types.Tier.T5, Types.ItemType.Bludgeon_or_Metal, Types.Slot.Hand);
    }

    function getBlankItem() public pure returns (Types.Loot memory) {
        return Types.Loot(0, Types.Tier.None, Types.ItemType.None, Types.Slot.None);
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