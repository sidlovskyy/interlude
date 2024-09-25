// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../Types.sol";
import "./LootConstants.sol";
import "./utils/ItemUtils.sol";

library LootLib {
    uint256 internal constant TWO_POW_64 = 2 ** 64;

    uint8 internal constant NamePrefixLength = 69; // requires 7 bits
    uint8 internal constant NameSuffixLength = 18; // requires 5 bits
    uint8 internal constant ItemSuffixLength = 16; // requires 4 bits

    error InvalidSlotError();
    error InvalidItemError();

    // getSpecialsSeed generates a seed for naming an item.
    // @param itemId The item ID.
    // @param seed The seed to use for generating the item special names
    // @return The naming seed.
    function getSpecialsSeed(uint8 itemId, uint16 entropy) internal pure returns (uint16) {
        uint16 itemEntropy;

        unchecked {
            itemEntropy = entropy + itemId;
            // if adding the item_id to entropy overflows
            if (itemEntropy < entropy) {
                // we subtract to provide item specific entropy
                itemEntropy = entropy - itemId;
            }
        }

        // scope rnd between 0 and NUM_ITEMS-1
        uint16 rnd = itemEntropy % LootSettings.NUM_ITEMS;
        // get the item index
        uint8 itemIndex = getItemIndex(itemId);
        // get the slot length
        uint8 slotLength = getSlotLength(getSlot(itemId));

        // return the item specific entropy
        return rnd * slotLength + itemIndex;
    }

    // getPrefix1 returns the name prefix of an item (Agony, Apocalypse, Armageddon, etc)
    // @param self The item.
    // @param seed The seed for generating the prefix
    // @return The first part of the prefix for the item
    function getPrefix1(
        uint8 itemId,
        uint16 seed
    ) public pure returns (uint8) {
        return uint8((getSpecialsSeed(itemId, seed) % NamePrefixLength) + 1);
    }

    // getPrefix2 returns the name suffix of an item (Bane, Root, Bite, etc)
    // @param self The item.
    // @param seed The seed for generating the prefix
    // @return The second part of the prefix for the item
    function getPrefix2(
        uint8 itemId,
        uint16 seed
    ) public pure returns (uint8) {
        return uint8((getSpecialsSeed(itemId, seed) % NameSuffixLength) + 1);
    }

    // @notice gets the item suffix of an item (of_Power, of_Giant, of_Titans, etc)
    // @param itemId the id of the item to get special1 for
    // @param seed The seed for generating the suffix
    // @return uint8 the suffix for the item
    function getSuffix(uint8 itemId, uint16 seed) public pure returns (uint8) {
        return uint8((getSpecialsSeed(itemId, seed) % ItemSuffixLength) + 1);
    }

    // @notice gets the specials of an item based on a seed
    // @param id the id of the item to get specials for
    // @param greatness the greatness level of the item
    // @param seed the seed to use for generating the specials
    // @return the specials of the item
    function getSpecials(
        uint8 id,
        uint8 greatness,
        uint16 seed
    ) external pure returns (Types.SpecialPowers memory) {
        if (greatness < LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            return Types.SpecialPowers(0, 0, 0);
        } else if (greatness < LootSettings.PREFIXES_UNLOCK_GREATNESS) {
            return Types.SpecialPowers(getSuffix(id, seed), 0, 0);
        } else {
            return
                Types.SpecialPowers(
                getSuffix(id, seed),
                getPrefix1(id, seed),
                getPrefix2(id, seed)
            );
        }
    }

    // @notice gets Loot item from item id
    // @param id the id of the item to get
    // @return the Loot item
    function getItem(uint8 id) public pure returns (Types.Loot memory) {
        if (id == ItemId.Pendant) {
            return ItemUtils.getPendant();
        } else if (id == ItemId.Necklace) {
            return ItemUtils.getNecklace();
        } else if (id == ItemId.Amulet) {
            return ItemUtils.getAmulet();
        } else if (id == ItemId.SilverRing) {
            return ItemUtils.getSilverRing();
        } else if (id == ItemId.BronzeRing) {
            return ItemUtils.getBronzeRing();
        } else if (id == ItemId.PlatinumRing) {
            return ItemUtils.getPlatinumRing();
        } else if (id == ItemId.TitaniumRing) {
            return ItemUtils.getTitaniumRing();
        } else if (id == ItemId.GoldRing) {
            return ItemUtils.getGoldRing();
        } else if (id == ItemId.GhostWand) {
            return ItemUtils.getGhostWand();
        } else if (id == ItemId.GraveWand) {
            return ItemUtils.getGraveWand();
        } else if (id == ItemId.BoneWand) {
            return ItemUtils.getBoneWand();
        } else if (id == ItemId.Wand) {
            return ItemUtils.getWand();
        } else if (id == ItemId.Grimoire) {
            return ItemUtils.getGrimoire();
        } else if (id == ItemId.Chronicle) {
            return ItemUtils.getChronicle();
        } else if (id == ItemId.Tome) {
            return ItemUtils.getTome();
        } else if (id == ItemId.Book) {
            return ItemUtils.getBook();
        } else if (id == ItemId.DivineRobe) {
            return ItemUtils.getDivineRobe();
        } else if (id == ItemId.SilkRobe) {
            return ItemUtils.getSilkRobe();
        } else if (id == ItemId.LinenRobe) {
            return ItemUtils.getLinenRobe();
        } else if (id == ItemId.Robe) {
            return ItemUtils.getRobe();
        } else if (id == ItemId.Shirt) {
            return ItemUtils.getShirt();
        } else if (id == ItemId.Crown) {
            return ItemUtils.getCrown();
        } else if (id == ItemId.DivineHood) {
            return ItemUtils.getDivineHood();
        } else if (id == ItemId.SilkHood) {
            return ItemUtils.getSilkHood();
        } else if (id == ItemId.LinenHood) {
            return ItemUtils.getLinenHood();
        } else if (id == ItemId.Hood) {
            return ItemUtils.getHood();
        } else if (id == ItemId.BrightsilkSash) {
            return ItemUtils.getBrightsilkSash();
        } else if (id == ItemId.SilkSash) {
            return ItemUtils.getSilkSash();
        } else if (id == ItemId.WoolSash) {
            return ItemUtils.getWoolSash();
        } else if (id == ItemId.LinenSash) {
            return ItemUtils.getLinenSash();
        } else if (id == ItemId.Sash) {
            return ItemUtils.getSash();
        } else if (id == ItemId.DivineSlippers) {
            return ItemUtils.getDivineSlippers();
        } else if (id == ItemId.SilkSlippers) {
            return ItemUtils.getSilkSlippers();
        } else if (id == ItemId.WoolShoes) {
            return ItemUtils.getWoolShoes();
        } else if (id == ItemId.LinenShoes) {
            return ItemUtils.getLinenShoes();
        } else if (id == ItemId.Shoes) {
            return ItemUtils.getShoes();
        } else if (id == ItemId.DivineGloves) {
            return ItemUtils.getDivineGloves();
        } else if (id == ItemId.SilkGloves) {
            return ItemUtils.getSilkGloves();
        } else if (id == ItemId.WoolGloves) {
            return ItemUtils.getWoolGloves();
        } else if (id == ItemId.LinenGloves) {
            return ItemUtils.getLinenGloves();
        } else if (id == ItemId.Gloves) {
            return ItemUtils.getGloves();
        } else if (id == ItemId.Katana) {
            return ItemUtils.getKatana();
        } else if (id == ItemId.Falchion) {
            return ItemUtils.getFalchion();
        } else if (id == ItemId.Scimitar) {
            return ItemUtils.getScimitar();
        } else if (id == ItemId.LongSword) {
            return ItemUtils.getLongSword();
        } else if (id == ItemId.ShortSword) {
            return ItemUtils.getShortSword();
        } else if (id == ItemId.DemonHusk) {
            return ItemUtils.getDemonHusk();
        } else if (id == ItemId.DragonskinArmor) {
            return ItemUtils.getDragonskinArmor();
        } else if (id == ItemId.StuddedLeatherArmor) {
            return ItemUtils.getStuddedLeatherArmor();
        } else if (id == ItemId.HardLeatherArmor) {
            return ItemUtils.getHardLeatherArmor();
        } else if (id == ItemId.LeatherArmor) {
            return ItemUtils.getLeatherArmor();
        } else if (id == ItemId.DemonCrown) {
            return ItemUtils.getDemonCrown();
        } else if (id == ItemId.DragonsCrown) {
            return ItemUtils.getDragonsCrown();
        } else if (id == ItemId.WarCap) {
            return ItemUtils.getWarCap();
        } else if (id == ItemId.LeatherCap) {
            return ItemUtils.getLeatherCap();
        } else if (id == ItemId.Cap) {
            return ItemUtils.getCap();
        } else if (id == ItemId.DemonhideBelt) {
            return ItemUtils.getDemonhideBelt();
        } else if (id == ItemId.DragonskinBelt) {
            return ItemUtils.getDragonskinBelt();
        } else if (id == ItemId.StuddedLeatherBelt) {
            return ItemUtils.getStuddedLeatherBelt();
        } else if (id == ItemId.HardLeatherBelt) {
            return ItemUtils.getHardLeatherBelt();
        } else if (id == ItemId.LeatherBelt) {
            return ItemUtils.getLeatherBelt();
        } else if (id == ItemId.DemonhideBoots) {
            return ItemUtils.getDemonhideBoots();
        } else if (id == ItemId.DragonskinBoots) {
            return ItemUtils.getDragonskinBoots();
        } else if (id == ItemId.StuddedLeatherBoots) {
            return ItemUtils.getStuddedLeatherBoots();
        } else if (id == ItemId.HardLeatherBoots) {
            return ItemUtils.getHardLeatherBoots();
        } else if (id == ItemId.LeatherBoots) {
            return ItemUtils.getLeatherBoots();
        } else if (id == ItemId.DemonsHands) {
            return ItemUtils.getDemonsHands();
        } else if (id == ItemId.DragonskinGloves) {
            return ItemUtils.getDragonskinGloves();
        } else if (id == ItemId.StuddedLeatherGloves) {
            return ItemUtils.getStuddedLeatherGloves();
        } else if (id == ItemId.HardLeatherGloves) {
            return ItemUtils.getHardLeatherGloves();
        } else if (id == ItemId.LeatherGloves) {
            return ItemUtils.getLeatherGloves();
        } else if (id == ItemId.Warhammer) {
            return ItemUtils.getWarhammer();
        } else if (id == ItemId.Quarterstaff) {
            return ItemUtils.getQuarterstaff();
        } else if (id == ItemId.Maul) {
            return ItemUtils.getMaul();
        } else if (id == ItemId.Mace) {
            return ItemUtils.getMace();
        } else if (id == ItemId.Club) {
            return ItemUtils.getClub();
        } else if (id == ItemId.HolyChestplate) {
            return ItemUtils.getHolyChestplate();
        } else if (id == ItemId.OrnateChestplate) {
            return ItemUtils.getOrnateChestplate();
        } else if (id == ItemId.PlateMail) {
            return ItemUtils.getPlateMail();
        } else if (id == ItemId.ChainMail) {
            return ItemUtils.getChainMail();
        } else if (id == ItemId.RingMail) {
            return ItemUtils.getRingMail();
        } else if (id == ItemId.AncientHelm) {
            return ItemUtils.getAncientHelm();
        } else if (id == ItemId.OrnateHelm) {
            return ItemUtils.getOrnateHelm();
        } else if (id == ItemId.GreatHelm) {
            return ItemUtils.getGreatHelm();
        } else if (id == ItemId.FullHelm) {
            return ItemUtils.getFullHelm();
        } else if (id == ItemId.Helm) {
            return ItemUtils.getHelm();
        } else if (id == ItemId.OrnateBelt) {
            return ItemUtils.getOrnateBelt();
        } else if (id == ItemId.WarBelt) {
            return ItemUtils.getWarBelt();
        } else if (id == ItemId.PlatedBelt) {
            return ItemUtils.getPlatedBelt();
        } else if (id == ItemId.MeshBelt) {
            return ItemUtils.getMeshBelt();
        } else if (id == ItemId.HeavyBelt) {
            return ItemUtils.getHeavyBelt();
        } else if (id == ItemId.HolyGreaves) {
            return ItemUtils.getHolyGreaves();
        } else if (id == ItemId.OrnateGreaves) {
            return ItemUtils.getOrnateGreaves();
        } else if (id == ItemId.Greaves) {
            return ItemUtils.getGreaves();
        } else if (id == ItemId.ChainBoots) {
            return ItemUtils.getChainBoots();
        } else if (id == ItemId.HeavyBoots) {
            return ItemUtils.getHeavyBoots();
        } else if (id == ItemId.HolyGauntlets) {
            return ItemUtils.getHolyGauntlets();
        } else if (id == ItemId.OrnateGauntlets) {
            return ItemUtils.getOrnateGauntlets();
        } else if (id == ItemId.Gauntlets) {
            return ItemUtils.getGauntlets();
        } else if (id == ItemId.ChainGloves) {
            return ItemUtils.getChainGloves();
        } else if (id == ItemId.HeavyGloves) {
            return ItemUtils.getHeavyGloves();
        } else {
            return ItemUtils.getBlankItem();
        }
    }

    // @notice gets the type of a Loot item
    // @param id the id of the Loot item to get type for
    // @return Type the type of the Loot item
    function getType(uint8 id) external pure returns (Types.ItemType) {
        if (ItemUtils.isNecklace(id)) {
            return Types.ItemType.Necklace;
        } else if (ItemUtils.isRing(id)) {
            return Types.ItemType.Ring;
        } else if (ItemUtils.isMagic_or_Cloth(id)) {
            return Types.ItemType.Magic_or_Cloth;
        } else if (ItemUtils.isBlade_or_Hide(id)) {
            return Types.ItemType.Blade_or_Hide;
        } else if (ItemUtils.isBludgeon_or_Metal(id)) {
            return Types.ItemType.Bludgeon_or_Metal;
        } else {
            return Types.ItemType.None;
        }
    }

    // @notice gets the tier of an item.
    // @param id The item id.
    // @return The tier of the item.
    function getTier(uint8 id) public pure returns (Types.Tier) {
        // TODO: Note this one was simplified compared to the original
        return getItem(id).tier;
    }

    // @notice gets the slot for a Loot item
    // @param id the id of the Loot item to get slot for
    // @return Slot the slot of the Loot item
    function getSlot(uint8 id) public pure returns (Types.Slot) {
        // TODO: Note this one was simplified compared to the original
        return getItem(id).slot;
    }

    // @notice gets the number of Loot items for a given slot
    // @param slot the slot to get number of items for
    // @return u8 the number of items for the given slot
    function getSlotLength(Types.Slot slot) internal pure returns (uint8) {
        if (slot == Types.Slot.Weapon) {
            return ItemSlotLength.SlotItemsLengthWeapon;
        } else if (slot == Types.Slot.Chest) {
            return ItemSlotLength.SlotItemsLengthChest;
        } else if (slot == Types.Slot.Head) {
            return ItemSlotLength.SlotItemsLengthHead;
        } else if (slot == Types.Slot.Waist) {
            return ItemSlotLength.SlotItemsLengthWaist;
        } else if (slot == Types.Slot.Foot) {
            return ItemSlotLength.SlotItemsLengthFoot;
        } else if (slot == Types.Slot.Hand) {
            return ItemSlotLength.SlotItemsLengthHand;
        } else if (slot == Types.Slot.Neck) {
            return ItemSlotLength.SlotItemsLengthNeck;
        } else if (slot == Types.Slot.Ring) {
            return ItemSlotLength.SlotItemsLengthRing;
        } else if (slot == Types.Slot.None) {
            return 0;
        }
        revert InvalidSlotError();
    }

    // @notice gets the index of a Loot item
    // @dev the index is the items position in its respective grouping {weapon, chest_armor, etc}
    // @param id of the item to get the index for
    // @return uint8 the index of the item
    function getItemIndex(uint8 id) internal pure returns (uint8) {
        if (id == ItemId.Pendant) return ItemIndex.Pendant;
        if (id == ItemId.Necklace) return ItemIndex.Necklace;
        if (id == ItemId.Amulet) return ItemIndex.Amulet;
        if (id == ItemId.GoldRing) return ItemIndex.GoldRing;
        if (id == ItemId.SilverRing) return ItemIndex.SilverRing;
        if (id == ItemId.BronzeRing) return ItemIndex.BronzeRing;
        if (id == ItemId.PlatinumRing) return ItemIndex.PlatinumRing;
        if (id == ItemId.TitaniumRing) return ItemIndex.TitaniumRing;
        if (id == ItemId.GhostWand) return ItemIndex.GhostWand;
        if (id == ItemId.GraveWand) return ItemIndex.GraveWand;
        if (id == ItemId.BoneWand) return ItemIndex.BoneWand;
        if (id == ItemId.Wand) return ItemIndex.Wand;
        if (id == ItemId.Grimoire) return ItemIndex.Grimoire;
        if (id == ItemId.Chronicle) return ItemIndex.Chronicle;
        if (id == ItemId.Tome) return ItemIndex.Tome;
        if (id == ItemId.Book) return ItemIndex.Book;
        if (id == ItemId.DivineRobe) return ItemIndex.DivineRobe;
        if (id == ItemId.SilkRobe) return ItemIndex.SilkRobe;
        if (id == ItemId.LinenRobe) return ItemIndex.LinenRobe;
        if (id == ItemId.Robe) return ItemIndex.Robe;
        if (id == ItemId.Shirt) return ItemIndex.Shirt;
        if (id == ItemId.Crown) return ItemIndex.Crown;
        if (id == ItemId.DivineHood) return ItemIndex.DivineHood;
        if (id == ItemId.SilkHood) return ItemIndex.SilkHood;
        if (id == ItemId.LinenHood) return ItemIndex.LinenHood;
        if (id == ItemId.Hood) return ItemIndex.Hood;
        if (id == ItemId.BrightsilkSash) return ItemIndex.BrightsilkSash;
        if (id == ItemId.SilkSash) return ItemIndex.SilkSash;
        if (id == ItemId.WoolSash) return ItemIndex.WoolSash;
        if (id == ItemId.LinenSash) return ItemIndex.LinenSash;
        if (id == ItemId.Sash) return ItemIndex.Sash;
        if (id == ItemId.DivineSlippers) return ItemIndex.DivineSlippers;
        if (id == ItemId.SilkSlippers) return ItemIndex.SilkSlippers;
        if (id == ItemId.WoolShoes) return ItemIndex.WoolShoes;
        if (id == ItemId.LinenShoes) return ItemIndex.LinenShoes;
        if (id == ItemId.Shoes) return ItemIndex.Shoes;
        if (id == ItemId.DivineGloves) return ItemIndex.DivineGloves;
        if (id == ItemId.SilkGloves) return ItemIndex.SilkGloves;
        if (id == ItemId.WoolGloves) return ItemIndex.WoolGloves;
        if (id == ItemId.LinenGloves) return ItemIndex.LinenGloves;
        if (id == ItemId.Gloves) return ItemIndex.Gloves;
        if (id == ItemId.Katana) return ItemIndex.Katana;
        if (id == ItemId.Falchion) return ItemIndex.Falchion;
        if (id == ItemId.Scimitar) return ItemIndex.Scimitar;
        if (id == ItemId.LongSword) return ItemIndex.LongSword;
        if (id == ItemId.ShortSword) return ItemIndex.ShortSword;
        if (id == ItemId.DemonHusk) return ItemIndex.DemonHusk;
        if (id == ItemId.DragonskinArmor) return ItemIndex.DragonskinArmor;
        if (id == ItemId.StuddedLeatherArmor)
            return ItemIndex.StuddedLeatherArmor;
        if (id == ItemId.HardLeatherArmor) return ItemIndex.HardLeatherArmor;
        if (id == ItemId.LeatherArmor) return ItemIndex.LeatherArmor;
        if (id == ItemId.DemonCrown) return ItemIndex.DemonCrown;
        if (id == ItemId.DragonsCrown) return ItemIndex.DragonsCrown;
        if (id == ItemId.WarCap) return ItemIndex.WarCap;
        if (id == ItemId.LeatherCap) return ItemIndex.LeatherCap;
        if (id == ItemId.Cap) return ItemIndex.Cap;
        if (id == ItemId.DemonhideBelt) return ItemIndex.DemonhideBelt;
        if (id == ItemId.DragonskinBelt) return ItemIndex.DragonskinBelt;
        if (id == ItemId.StuddedLeatherBelt)
            return ItemIndex.StuddedLeatherBelt;
        if (id == ItemId.HardLeatherBelt) return ItemIndex.HardLeatherBelt;
        if (id == ItemId.LeatherBelt) return ItemIndex.LeatherBelt;
        if (id == ItemId.DemonhideBoots) return ItemIndex.DemonhideBoots;
        if (id == ItemId.DragonskinBoots) return ItemIndex.DragonskinBoots;
        if (id == ItemId.StuddedLeatherBoots)
            return ItemIndex.StuddedLeatherBoots;
        if (id == ItemId.HardLeatherBoots) return ItemIndex.HardLeatherBoots;
        if (id == ItemId.LeatherBoots) return ItemIndex.LeatherBoots;
        if (id == ItemId.DemonsHands) return ItemIndex.DemonsHands;
        if (id == ItemId.DragonskinGloves) return ItemIndex.DragonskinGloves;
        if (id == ItemId.StuddedLeatherGloves)
            return ItemIndex.StuddedLeatherGloves;
        if (id == ItemId.HardLeatherGloves) return ItemIndex.HardLeatherGloves;
        if (id == ItemId.LeatherGloves) return ItemIndex.LeatherGloves;
        if (id == ItemId.Warhammer) return ItemIndex.Warhammer;
        if (id == ItemId.Quarterstaff) return ItemIndex.Quarterstaff;
        if (id == ItemId.Maul) return ItemIndex.Maul;
        if (id == ItemId.Mace) return ItemIndex.Mace;
        if (id == ItemId.Club) return ItemIndex.Club;
        if (id == ItemId.HolyChestplate) return ItemIndex.HolyChestplate;
        if (id == ItemId.OrnateChestplate) return ItemIndex.OrnateChestplate;
        if (id == ItemId.PlateMail) return ItemIndex.PlateMail;
        if (id == ItemId.ChainMail) return ItemIndex.ChainMail;
        if (id == ItemId.RingMail) return ItemIndex.RingMail;
        if (id == ItemId.AncientHelm) return ItemIndex.AncientHelm;
        if (id == ItemId.OrnateHelm) return ItemIndex.OrnateHelm;
        if (id == ItemId.GreatHelm) return ItemIndex.GreatHelm;
        if (id == ItemId.FullHelm) return ItemIndex.FullHelm;
        if (id == ItemId.Helm) return ItemIndex.Helm;
        if (id == ItemId.OrnateBelt) return ItemIndex.OrnateBelt;
        if (id == ItemId.WarBelt) return ItemIndex.WarBelt;
        if (id == ItemId.PlatedBelt) return ItemIndex.PlatedBelt;
        if (id == ItemId.MeshBelt) return ItemIndex.MeshBelt;
        if (id == ItemId.HeavyBelt) return ItemIndex.HeavyBelt;
        if (id == ItemId.HolyGreaves) return ItemIndex.HolyGreaves;
        if (id == ItemId.OrnateGreaves) return ItemIndex.OrnateGreaves;
        if (id == ItemId.Greaves) return ItemIndex.Greaves;
        if (id == ItemId.ChainBoots) return ItemIndex.ChainBoots;
        if (id == ItemId.HeavyBoots) return ItemIndex.HeavyBoots;
        if (id == ItemId.HolyGauntlets) return ItemIndex.HolyGauntlets;
        if (id == ItemId.OrnateGauntlets) return ItemIndex.OrnateGauntlets;
        if (id == ItemId.Gauntlets) return ItemIndex.Gauntlets;
        if (id == ItemId.ChainGloves) return ItemIndex.ChainGloves;
        if (id == ItemId.HeavyGloves) return ItemIndex.HeavyGloves;
        revert InvalidItemError();
    }

    // is_starting_weapon returns true if the item is a starting weapon.
    // Starting weapons are: {Wand, Book, Club, ShortSword}
    // @param id The item id.
    // @return True if the item is a starting weapon.
    function isStartingWeapon(uint8 id) public pure returns (bool) {
        return (id == ItemId.Wand ||
        id == ItemId.Book ||
        id == ItemId.Club ||
            id == ItemId.ShortSword);
    }
}
