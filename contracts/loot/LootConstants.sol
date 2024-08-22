// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library ItemId {
    uint8 internal constant Pendant = 1;
    uint8 internal constant Necklace = 2;
    uint8 internal constant Amulet = 3;
    uint8 internal constant SilverRing = 4;
    uint8 internal constant BronzeRing = 5;
    uint8 internal constant PlatinumRing = 6;
    uint8 internal constant TitaniumRing = 7;
    uint8 internal constant GoldRing = 8;
    uint8 internal constant GhostWand = 9;
    uint8 internal constant GraveWand = 10;
    uint8 internal constant BoneWand = 11;
    uint8 internal constant Wand = 12;
    uint8 internal constant Grimoire = 13;
    uint8 internal constant Chronicle = 14;
    uint8 internal constant Tome = 15;
    uint8 internal constant Book = 16;
    uint8 internal constant DivineRobe = 17;
    uint8 internal constant SilkRobe = 18;
    uint8 internal constant LinenRobe = 19;
    uint8 internal constant Robe = 20;
    uint8 internal constant Shirt = 21;
    uint8 internal constant Crown = 22;
    uint8 internal constant DivineHood = 23;
    uint8 internal constant SilkHood = 24;
    uint8 internal constant LinenHood = 25;
    uint8 internal constant Hood = 26;
    uint8 internal constant BrightsilkSash = 27;
    uint8 internal constant SilkSash = 28;
    uint8 internal constant WoolSash = 29;
    uint8 internal constant LinenSash = 30;
    uint8 internal constant Sash = 31;
    uint8 internal constant DivineSlippers = 32;
    uint8 internal constant SilkSlippers = 33;
    uint8 internal constant WoolShoes = 34;
    uint8 internal constant LinenShoes = 35;
    uint8 internal constant Shoes = 36;
    uint8 internal constant DivineGloves = 37;
    uint8 internal constant SilkGloves = 38;
    uint8 internal constant WoolGloves = 39;
    uint8 internal constant LinenGloves = 40;
    uint8 internal constant Gloves = 41;
    uint8 internal constant Katana = 42;
    uint8 internal constant Falchion = 43;
    uint8 internal constant Scimitar = 44;
    uint8 internal constant LongSword = 45;
    uint8 internal constant ShortSword = 46;
    uint8 internal constant DemonHusk = 47;
    uint8 internal constant DragonskinArmor = 48;
    uint8 internal constant StuddedLeatherArmor = 49;
    uint8 internal constant HardLeatherArmor = 50;
    uint8 internal constant LeatherArmor = 51;
    uint8 internal constant DemonCrown = 52;
    uint8 internal constant DragonsCrown = 53;
    uint8 internal constant WarCap = 54;
    uint8 internal constant LeatherCap = 55;
    uint8 internal constant Cap = 56;
    uint8 internal constant DemonhideBelt = 57;
    uint8 internal constant DragonskinBelt = 58;
    uint8 internal constant StuddedLeatherBelt = 59;
    uint8 internal constant HardLeatherBelt = 60;
    uint8 internal constant LeatherBelt = 61;
    uint8 internal constant DemonhideBoots = 62;
    uint8 internal constant DragonskinBoots = 63;
    uint8 internal constant StuddedLeatherBoots = 64;
    uint8 internal constant HardLeatherBoots = 65;
    uint8 internal constant LeatherBoots = 66;
    uint8 internal constant DemonsHands = 67;
    uint8 internal constant DragonskinGloves = 68;
    uint8 internal constant StuddedLeatherGloves = 69;
    uint8 internal constant HardLeatherGloves = 70;
    uint8 internal constant LeatherGloves = 71;
    uint8 internal constant Warhammer = 72;
    uint8 internal constant Quarterstaff = 73;
    uint8 internal constant Maul = 74;
    uint8 internal constant Mace = 75;
    uint8 internal constant Club = 76;
    uint8 internal constant HolyChestplate = 77;
    uint8 internal constant OrnateChestplate = 78;
    uint8 internal constant PlateMail = 79;
    uint8 internal constant ChainMail = 80;
    uint8 internal constant RingMail = 81;
    uint8 internal constant AncientHelm = 82;
    uint8 internal constant OrnateHelm = 83;
    uint8 internal constant GreatHelm = 84;
    uint8 internal constant FullHelm = 85;
    uint8 internal constant Helm = 86;
    uint8 internal constant OrnateBelt = 87;
    uint8 internal constant WarBelt = 88;
    uint8 internal constant PlatedBelt = 89;
    uint8 internal constant MeshBelt = 90;
    uint8 internal constant HeavyBelt = 91;
    uint8 internal constant HolyGreaves = 92;
    uint8 internal constant OrnateGreaves = 93;
    uint8 internal constant Greaves = 94;
    uint8 internal constant ChainBoots = 95;
    uint8 internal constant HeavyBoots = 96;
    uint8 internal constant HolyGauntlets = 97;
    uint8 internal constant OrnateGauntlets = 98;
    uint8 internal constant Gauntlets = 99;
    uint8 internal constant ChainGloves = 100;
    uint8 internal constant HeavyGloves = 101;
}

library LootSettings {
    uint8 internal constant NUM_ITEMS = 101;
    uint8 internal constant NUM_ITEMS_NZ = 101;
    uint8 internal constant NUM_ITEMS_NZ_MINUS_ONE = 100;
    uint8 internal constant SUFFIX_UNLOCK_GREATNESS = 15;
    uint8 internal constant PREFIXES_UNLOCK_GREATNESS = 19;
}

// Item Slot Length
library ItemSlotLength {
    uint8 internal constant SlotItemsLengthWeapon = 18;
    uint8 internal constant SlotItemsLengthChest = 15;
    uint8 internal constant SlotItemsLengthHead = 15;
    uint8 internal constant SlotItemsLengthWaist = 15;
    uint8 internal constant SlotItemsLengthFoot = 15;
    uint8 internal constant SlotItemsLengthHand = 15;
    uint8 internal constant SlotItemsLengthNeck = 3;
    uint8 internal constant SlotItemsLengthRing = 5;
}

library ItemIndex {
    // Weapons
    uint8 internal constant Warhammer = 0;
    uint8 internal constant Quarterstaff = 1;
    uint8 internal constant Maul = 2;
    uint8 internal constant Mace = 3;
    uint8 internal constant Club = 4;
    uint8 internal constant Katana = 5;
    uint8 internal constant Falchion = 6;
    uint8 internal constant Scimitar = 7;
    uint8 internal constant LongSword = 8;
    uint8 internal constant ShortSword = 9;
    uint8 internal constant GhostWand = 10;
    uint8 internal constant GraveWand = 11;
    uint8 internal constant BoneWand = 12;
    uint8 internal constant Wand = 13;
    uint8 internal constant Grimoire = 14;
    uint8 internal constant Chronicle = 15;
    uint8 internal constant Tome = 16;
    uint8 internal constant Book = 17;

    // Chest
    uint8 internal constant DivineRobe = 0;
    uint8 internal constant SilkRobe = 1;
    uint8 internal constant LinenRobe = 2;
    uint8 internal constant Robe = 3;
    uint8 internal constant Shirt = 4;
    uint8 internal constant DemonHusk = 5;
    uint8 internal constant DragonskinArmor = 6;
    uint8 internal constant StuddedLeatherArmor = 7;
    uint8 internal constant HardLeatherArmor = 8;
    uint8 internal constant LeatherArmor = 9;
    uint8 internal constant HolyChestplate = 10;
    uint8 internal constant OrnateChestplate = 11;
    uint8 internal constant PlateMail = 12;
    uint8 internal constant ChainMail = 13;
    uint8 internal constant RingMail = 14;

    // Head
    uint8 internal constant AncientHelm = 0;
    uint8 internal constant OrnateHelm = 1;
    uint8 internal constant GreatHelm = 2;
    uint8 internal constant FullHelm = 3;
    uint8 internal constant Helm = 4;
    uint8 internal constant DemonCrown = 5;
    uint8 internal constant DragonsCrown = 6;
    uint8 internal constant WarCap = 7;
    uint8 internal constant LeatherCap = 8;
    uint8 internal constant Cap = 9;
    uint8 internal constant Crown = 10;
    uint8 internal constant DivineHood = 11;
    uint8 internal constant SilkHood = 12;
    uint8 internal constant LinenHood = 13;
    uint8 internal constant Hood = 14;

    // Waist
    uint8 internal constant OrnateBelt = 0;
    uint8 internal constant WarBelt = 1;
    uint8 internal constant PlatedBelt = 2;
    uint8 internal constant MeshBelt = 3;
    uint8 internal constant HeavyBelt = 4;
    uint8 internal constant DemonhideBelt = 5;
    uint8 internal constant DragonskinBelt = 6;
    uint8 internal constant StuddedLeatherBelt = 7;
    uint8 internal constant HardLeatherBelt = 8;
    uint8 internal constant LeatherBelt = 9;
    uint8 internal constant BrightsilkSash = 10;
    uint8 internal constant SilkSash = 11;
    uint8 internal constant WoolSash = 12;
    uint8 internal constant LinenSash = 13;
    uint8 internal constant Sash = 14;

    // Foot
    uint8 internal constant HolyGreaves = 0;
    uint8 internal constant OrnateGreaves = 1;
    uint8 internal constant Greaves = 2;
    uint8 internal constant ChainBoots = 3;
    uint8 internal constant HeavyBoots = 4;
    uint8 internal constant DemonhideBoots = 5;
    uint8 internal constant DragonskinBoots = 6;
    uint8 internal constant StuddedLeatherBoots = 7;
    uint8 internal constant HardLeatherBoots = 8;
    uint8 internal constant LeatherBoots = 9;
    uint8 internal constant DivineSlippers = 10;
    uint8 internal constant SilkSlippers = 11;
    uint8 internal constant WoolShoes = 12;
    uint8 internal constant LinenShoes = 13;
    uint8 internal constant Shoes = 14;

    // Hand
    uint8 internal constant HolyGauntlets = 0;
    uint8 internal constant OrnateGauntlets = 1;
    uint8 internal constant Gauntlets = 2;
    uint8 internal constant ChainGloves = 3;
    uint8 internal constant HeavyGloves = 4;
    uint8 internal constant DemonsHands = 5;
    uint8 internal constant DragonskinGloves = 6;
    uint8 internal constant StuddedLeatherGloves = 7;
    uint8 internal constant HardLeatherGloves = 8;
    uint8 internal constant LeatherGloves = 9;
    uint8 internal constant DivineGloves = 10;
    uint8 internal constant SilkGloves = 11;
    uint8 internal constant WoolGloves = 12;
    uint8 internal constant LinenGloves = 13;
    uint8 internal constant Gloves = 14;

    // Necklaces
    uint8 internal constant Necklace = 0;
    uint8 internal constant Amulet = 1;
    uint8 internal constant Pendant = 2;

    // Rings
    uint8 internal constant GoldRing = 0;
    uint8 internal constant SilverRing = 1;
    uint8 internal constant BronzeRing = 2;
    uint8 internal constant PlatinumRing = 3;
    uint8 internal constant TitaniumRing = 4;
}

library ItemNamePrefix {
    uint8 internal constant Agony = 1;
    uint8 internal constant Apocalypse = 2;
    uint8 internal constant Armageddon = 3;
    uint8 internal constant Beast = 4;
    uint8 internal constant Behemoth = 5;
    uint8 internal constant Blight = 6;
    uint8 internal constant Blood = 7;
    uint8 internal constant Bramble = 8;
    uint8 internal constant Brimstone = 9;
    uint8 internal constant Brood = 10;
    uint8 internal constant Carrion = 11;
    uint8 internal constant Cataclysm = 12;
    uint8 internal constant Chimeric = 13;
    uint8 internal constant Corpse = 14;
    uint8 internal constant Corruption = 15;
    uint8 internal constant Damnation = 16;
    uint8 internal constant Death = 17;
    uint8 internal constant Demon = 18;
    uint8 internal constant Dire = 19;
    uint8 internal constant Dragon = 20;
    uint8 internal constant Dread = 21;
    uint8 internal constant Doom = 22;
    uint8 internal constant Dusk = 23;
    uint8 internal constant Eagle = 24;
    uint8 internal constant Empyrean = 25;
    uint8 internal constant Fate = 26;
    uint8 internal constant Foe = 27;
    uint8 internal constant Gale = 28;
    uint8 internal constant Ghoul = 29;
    uint8 internal constant Gloom = 30;
    uint8 internal constant Glyph = 31;
    uint8 internal constant Golem = 32;
    uint8 internal constant Grim = 33;
    uint8 internal constant Hate = 34;
    uint8 internal constant Havoc = 35;
    uint8 internal constant Honour = 36;
    uint8 internal constant Horror = 37;
    uint8 internal constant Hypnotic = 38;
    uint8 internal constant Kraken = 39;
    uint8 internal constant Loath = 40;
    uint8 internal constant Maelstrom = 41;
    uint8 internal constant Mind = 42;
    uint8 internal constant Miracle = 43;
    uint8 internal constant Morbid = 44;
    uint8 internal constant Oblivion = 45;
    uint8 internal constant Onslaught = 46;
    uint8 internal constant Pain = 47;
    uint8 internal constant Pandemonium = 48;
    uint8 internal constant Phoenix = 49;
    uint8 internal constant Plague = 50;
    uint8 internal constant Rage = 51;
    uint8 internal constant Rapture = 52;
    uint8 internal constant Rune = 53;
    uint8 internal constant Skull = 54;
    uint8 internal constant Sol = 55;
    uint8 internal constant Soul = 56;
    uint8 internal constant Sorrow = 57;
    uint8 internal constant Spirit = 58;
    uint8 internal constant Storm = 59;
    uint8 internal constant Tempest = 60;
    uint8 internal constant Torment = 61;
    uint8 internal constant Vengeance = 62;
    uint8 internal constant Victory = 63;
    uint8 internal constant Viper = 64;
    uint8 internal constant Vortex = 65;
    uint8 internal constant Woe = 66;
    uint8 internal constant Wrath = 67;
    uint8 internal constant Lights = 68;
    uint8 internal constant Shimmering = 69;
}

library ItemNameSuffix {
    uint8 internal constant Bane = 1;
    uint8 internal constant Root = 2;
    uint8 internal constant Bite = 3;
    uint8 internal constant Song = 4;
    uint8 internal constant Roar = 5;
    uint8 internal constant Grasp = 6;
    uint8 internal constant Instrument = 7;
    uint8 internal constant Glow = 8;
    uint8 internal constant Bender = 9;
    uint8 internal constant Shadow = 10;
    uint8 internal constant Whisper = 11;
    uint8 internal constant Shout = 12;
    uint8 internal constant Growl = 13;
    uint8 internal constant Tear = 14;
    uint8 internal constant Peak = 15;
    uint8 internal constant Form = 16;
    uint8 internal constant Sun = 17;
    uint8 internal constant Moon = 18;
}

library ItemSuffix {
    uint8 internal constant of_Power = 1;
    uint8 internal constant of_Giant = 2;
    uint8 internal constant of_Titans = 3;
    uint8 internal constant of_Skill = 4;
    uint8 internal constant of_Perfection = 5;
    uint8 internal constant of_Brilliance = 6;
    uint8 internal constant of_Enlightenment = 7;
    uint8 internal constant of_Protection = 8;
    uint8 internal constant of_Anger = 9;
    uint8 internal constant of_Rage = 10;
    uint8 internal constant of_Fury = 11;
    uint8 internal constant of_Vitriol = 12;
    uint8 internal constant of_the_Fox = 13;
    uint8 internal constant of_Detection = 14;
    uint8 internal constant of_Reflection = 15;
    uint8 internal constant of_the_Twins = 16;
}

contract Convert {
    function itemIdToString(uint8 item) public pure returns (string memory) {
        if (item == ItemId.Pendant) {
            return ItemString.Pendant;
        } else if (item == ItemId.Necklace) {
            return ItemString.Necklace;
        } else if (item == ItemId.Amulet) {
            return ItemString.Amulet;
        } else if (item == ItemId.SilverRing) {
            return ItemString.SilverRing;
        } else if (item == ItemId.BronzeRing) {
            return ItemString.BronzeRing;
        } else if (item == ItemId.PlatinumRing) {
            return ItemString.PlatinumRing;
        } else if (item == ItemId.TitaniumRing) {
            return ItemString.TitaniumRing;
        } else if (item == ItemId.GoldRing) {
            return ItemString.GoldRing;
        } else if (item == ItemId.GhostWand) {
            return ItemString.GhostWand;
        } else if (item == ItemId.GraveWand) {
            return ItemString.GraveWand;
        } else if (item == ItemId.BoneWand) {
            return ItemString.BoneWand;
        } else if (item == ItemId.Wand) {
            return ItemString.Wand;
        } else if (item == ItemId.Grimoire) {
            return ItemString.Grimoire;
        } else if (item == ItemId.Chronicle) {
            return ItemString.Chronicle;
        } else if (item == ItemId.Tome) {
            return ItemString.Tome;
        } else if (item == ItemId.Book) {
            return ItemString.Book;
        } else if (item == ItemId.DivineRobe) {
            return ItemString.DivineRobe;
        } else if (item == ItemId.SilkRobe) {
            return ItemString.SilkRobe;
        } else if (item == ItemId.LinenRobe) {
            return ItemString.LinenRobe;
        } else if (item == ItemId.Robe) {
            return ItemString.Robe;
        } else if (item == ItemId.Shirt) {
            return ItemString.Shirt;
        } else if (item == ItemId.Crown) {
            return ItemString.Crown;
        } else if (item == ItemId.DivineHood) {
            return ItemString.DivineHood;
        } else if (item == ItemId.SilkHood) {
            return ItemString.SilkHood;
        } else if (item == ItemId.LinenHood) {
            return ItemString.LinenHood;
        } else if (item == ItemId.Hood) {
            return ItemString.Hood;
        } else if (item == ItemId.BrightsilkSash) {
            return ItemString.BrightsilkSash;
        } else if (item == ItemId.SilkSash) {
            return ItemString.SilkSash;
        } else if (item == ItemId.WoolSash) {
            return ItemString.WoolSash;
        } else if (item == ItemId.LinenSash) {
            return ItemString.LinenSash;
        } else if (item == ItemId.Sash) {
            return ItemString.Sash;
        } else if (item == ItemId.DivineSlippers) {
            return ItemString.DivineSlippers;
        } else if (item == ItemId.SilkSlippers) {
            return ItemString.SilkSlippers;
        } else if (item == ItemId.WoolShoes) {
            return ItemString.WoolShoes;
        } else if (item == ItemId.LinenShoes) {
            return ItemString.LinenShoes;
        } else if (item == ItemId.Shoes) {
            return ItemString.Shoes;
        } else if (item == ItemId.DivineGloves) {
            return ItemString.DivineGloves;
        } else if (item == ItemId.SilkGloves) {
            return ItemString.SilkGloves;
        } else if (item == ItemId.WoolGloves) {
            return ItemString.WoolGloves;
        } else if (item == ItemId.LinenGloves) {
            return ItemString.LinenGloves;
        } else if (item == ItemId.Gloves) {
            return ItemString.Gloves;
        } else if (item == ItemId.Katana) {
            return ItemString.Katana;
        } else if (item == ItemId.Falchion) {
            return ItemString.Falchion;
        } else if (item == ItemId.Scimitar) {
            return ItemString.Scimitar;
        } else if (item == ItemId.LongSword) {
            return ItemString.LongSword;
        } else if (item == ItemId.ShortSword) {
            return ItemString.ShortSword;
        } else if (item == ItemId.DemonHusk) {
            return ItemString.DemonHusk;
        } else if (item == ItemId.DragonskinArmor) {
            return ItemString.DragonskinArmor;
        } else if (item == ItemId.StuddedLeatherArmor) {
            return ItemString.StuddedLeatherArmor;
        } else if (item == ItemId.HardLeatherArmor) {
            return ItemString.HardLeatherArmor;
        } else if (item == ItemId.LeatherArmor) {
            return ItemString.LeatherArmor;
        } else if (item == ItemId.DemonCrown) {
            return ItemString.DemonCrown;
        } else if (item == ItemId.DragonsCrown) {
            return ItemString.DragonsCrown;
        } else if (item == ItemId.WarCap) {
            return ItemString.WarCap;
        } else if (item == ItemId.LeatherCap) {
            return ItemString.LeatherCap;
        } else if (item == ItemId.Cap) {
            return ItemString.Cap;
        } else if (item == ItemId.DemonhideBelt) {
            return ItemString.DemonhideBelt;
        } else if (item == ItemId.DragonskinBelt) {
            return ItemString.DragonskinBelt;
        } else if (item == ItemId.StuddedLeatherBelt) {
            return ItemString.StuddedLeatherBelt;
        } else if (item == ItemId.HardLeatherBelt) {
            return ItemString.HardLeatherBelt;
        } else if (item == ItemId.LeatherBelt) {
            return ItemString.LeatherBelt;
        } else if (item == ItemId.DemonhideBoots) {
            return ItemString.DemonhideBoots;
        } else if (item == ItemId.DragonskinBoots) {
            return ItemString.DragonskinBoots;
        } else if (item == ItemId.StuddedLeatherBoots) {
            return ItemString.StuddedLeatherBoots;
        } else if (item == ItemId.HardLeatherBoots) {
            return ItemString.HardLeatherBoots;
        } else if (item == ItemId.LeatherBoots) {
            return ItemString.LeatherBoots;
        } else if (item == ItemId.DemonsHands) {
            return ItemString.DemonsHands;
        } else if (item == ItemId.DragonskinGloves) {
            return ItemString.DragonskinGloves;
        } else if (item == ItemId.StuddedLeatherGloves) {
            return ItemString.StuddedLeatherGloves;
        } else if (item == ItemId.HardLeatherGloves) {
            return ItemString.HardLeatherGloves;
        } else if (item == ItemId.LeatherGloves) {
            return ItemString.LeatherGloves;
        } else if (item == ItemId.Warhammer) {
            return ItemString.Warhammer;
        } else if (item == ItemId.Quarterstaff) {
            return ItemString.Quarterstaff;
        } else if (item == ItemId.Maul) {
            return ItemString.Maul;
        } else if (item == ItemId.Mace) {
            return ItemString.Mace;
        } else if (item == ItemId.Club) {
            return ItemString.Club;
        } else if (item == ItemId.HolyChestplate) {
            return ItemString.HolyChestplate;
        } else if (item == ItemId.OrnateChestplate) {
            return ItemString.OrnateChestplate;
        } else if (item == ItemId.PlateMail) {
            return ItemString.PlateMail;
        } else if (item == ItemId.ChainMail) {
            return ItemString.ChainMail;
        } else if (item == ItemId.RingMail) {
            return ItemString.RingMail;
        } else if (item == ItemId.AncientHelm) {
            return ItemString.AncientHelm;
        } else if (item == ItemId.OrnateHelm) {
            return ItemString.OrnateHelm;
        } else if (item == ItemId.GreatHelm) {
            return ItemString.GreatHelm;
        } else if (item == ItemId.FullHelm) {
            return ItemString.FullHelm;
        } else if (item == ItemId.Helm) {
            return ItemString.Helm;
        } else if (item == ItemId.OrnateBelt) {
            return ItemString.OrnateBelt;
        } else if (item == ItemId.WarBelt) {
            return ItemString.WarBelt;
        } else if (item == ItemId.PlatedBelt) {
            return ItemString.PlatedBelt;
        } else if (item == ItemId.MeshBelt) {
            return ItemString.MeshBelt;
        } else if (item == ItemId.HeavyBelt) {
            return ItemString.HeavyBelt;
        } else if (item == ItemId.HolyGreaves) {
            return ItemString.HolyGreaves;
        } else if (item == ItemId.OrnateGreaves) {
            return ItemString.OrnateGreaves;
        } else if (item == ItemId.Greaves) {
            return ItemString.Greaves;
        } else if (item == ItemId.ChainBoots) {
            return ItemString.ChainBoots;
        } else if (item == ItemId.HeavyBoots) {
            return ItemString.HeavyBoots;
        } else if (item == ItemId.HolyGauntlets) {
            return ItemString.HolyGauntlets;
        } else if (item == ItemId.OrnateGauntlets) {
            return ItemString.OrnateGauntlets;
        } else if (item == ItemId.Gauntlets) {
            return ItemString.Gauntlets;
        } else if (item == ItemId.ChainGloves) {
            return ItemString.ChainGloves;
        } else if (item == ItemId.HeavyGloves) {
            return ItemString.HeavyGloves;
        } else {
            return "Unknown";
        }
    }

    function prefix1ToString(uint8 namePrefix) public pure returns (string memory) {
        if (namePrefix == ItemNamePrefix.Agony) {
            return ItemNamePrefixString.Agony;
        } else if (namePrefix == ItemNamePrefix.Apocalypse) {
            return ItemNamePrefixString.Apocalypse;
        } else if (namePrefix == ItemNamePrefix.Armageddon) {
            return ItemNamePrefixString.Armageddon;
        } else if (namePrefix == ItemNamePrefix.Beast) {
            return ItemNamePrefixString.Beast;
        } else if (namePrefix == ItemNamePrefix.Behemoth) {
            return ItemNamePrefixString.Behemoth;
        } else if (namePrefix == ItemNamePrefix.Blight) {
            return ItemNamePrefixString.Blight;
        } else if (namePrefix == ItemNamePrefix.Blood) {
            return ItemNamePrefixString.Blood;
        } else if (namePrefix == ItemNamePrefix.Bramble) {
            return ItemNamePrefixString.Bramble;
        } else if (namePrefix == ItemNamePrefix.Brimstone) {
            return ItemNamePrefixString.Brimstone;
        } else if (namePrefix == ItemNamePrefix.Brood) {
            return ItemNamePrefixString.Brood;
        } else if (namePrefix == ItemNamePrefix.Carrion) {
            return ItemNamePrefixString.Carrion;
        } else if (namePrefix == ItemNamePrefix.Cataclysm) {
            return ItemNamePrefixString.Cataclysm;
        } else if (namePrefix == ItemNamePrefix.Chimeric) {
            return ItemNamePrefixString.Chimeric;
        } else if (namePrefix == ItemNamePrefix.Corpse) {
            return ItemNamePrefixString.Corpse;
        } else if (namePrefix == ItemNamePrefix.Corruption) {
            return ItemNamePrefixString.Corruption;
        } else if (namePrefix == ItemNamePrefix.Damnation) {
            return ItemNamePrefixString.Damnation;
        } else if (namePrefix == ItemNamePrefix.Death) {
            return ItemNamePrefixString.Death;
        } else if (namePrefix == ItemNamePrefix.Demon) {
            return ItemNamePrefixString.Demon;
        } else if (namePrefix == ItemNamePrefix.Dire) {
            return ItemNamePrefixString.Dire;
        } else if (namePrefix == ItemNamePrefix.Dragon) {
            return ItemNamePrefixString.Dragon;
        } else if (namePrefix == ItemNamePrefix.Dread) {
            return ItemNamePrefixString.Dread;
        } else if (namePrefix == ItemNamePrefix.Doom) {
            return ItemNamePrefixString.Doom;
        } else if (namePrefix == ItemNamePrefix.Dusk) {
            return ItemNamePrefixString.Dusk;
        } else if (namePrefix == ItemNamePrefix.Eagle) {
            return ItemNamePrefixString.Eagle;
        } else if (namePrefix == ItemNamePrefix.Empyrean) {
            return ItemNamePrefixString.Empyrean;
        } else if (namePrefix == ItemNamePrefix.Fate) {
            return ItemNamePrefixString.Fate;
        } else if (namePrefix == ItemNamePrefix.Foe) {
            return ItemNamePrefixString.Foe;
        } else if (namePrefix == ItemNamePrefix.Gale) {
            return ItemNamePrefixString.Gale;
        } else if (namePrefix == ItemNamePrefix.Ghoul) {
            return ItemNamePrefixString.Ghoul;
        } else if (namePrefix == ItemNamePrefix.Gloom) {
            return ItemNamePrefixString.Gloom;
        } else if (namePrefix == ItemNamePrefix.Glyph) {
            return ItemNamePrefixString.Glyph;
        } else if (namePrefix == ItemNamePrefix.Golem) {
            return ItemNamePrefixString.Golem;
        } else if (namePrefix == ItemNamePrefix.Grim) {
            return ItemNamePrefixString.Grim;
        } else if (namePrefix == ItemNamePrefix.Hate) {
            return ItemNamePrefixString.Hate;
        } else if (namePrefix == ItemNamePrefix.Havoc) {
            return ItemNamePrefixString.Havoc;
        } else if (namePrefix == ItemNamePrefix.Honour) {
            return ItemNamePrefixString.Honour;
        } else if (namePrefix == ItemNamePrefix.Horror) {
            return ItemNamePrefixString.Horror;
        } else if (namePrefix == ItemNamePrefix.Hypnotic) {
            return ItemNamePrefixString.Hypnotic;
        } else if (namePrefix == ItemNamePrefix.Kraken) {
            return ItemNamePrefixString.Kraken;
        } else if (namePrefix == ItemNamePrefix.Loath) {
            return ItemNamePrefixString.Loath;
        } else if (namePrefix == ItemNamePrefix.Maelstrom) {
            return ItemNamePrefixString.Maelstrom;
        } else if (namePrefix == ItemNamePrefix.Mind) {
            return ItemNamePrefixString.Mind;
        } else if (namePrefix == ItemNamePrefix.Miracle) {
            return ItemNamePrefixString.Miracle;
        } else if (namePrefix == ItemNamePrefix.Morbid) {
            return ItemNamePrefixString.Morbid;
        } else if (namePrefix == ItemNamePrefix.Oblivion) {
            return ItemNamePrefixString.Oblivion;
        } else if (namePrefix == ItemNamePrefix.Onslaught) {
            return ItemNamePrefixString.Onslaught;
        } else if (namePrefix == ItemNamePrefix.Pain) {
            return ItemNamePrefixString.Pain;
        } else if (namePrefix == ItemNamePrefix.Pandemonium) {
            return ItemNamePrefixString.Pandemonium;
        } else if (namePrefix == ItemNamePrefix.Phoenix) {
            return ItemNamePrefixString.Phoenix;
        } else if (namePrefix == ItemNamePrefix.Plague) {
            return ItemNamePrefixString.Plague;
        } else if (namePrefix == ItemNamePrefix.Rage) {
            return ItemNamePrefixString.Rage;
        } else if (namePrefix == ItemNamePrefix.Rapture) {
            return ItemNamePrefixString.Rapture;
        } else if (namePrefix == ItemNamePrefix.Rune) {
            return ItemNamePrefixString.Rune;
        } else if (namePrefix == ItemNamePrefix.Skull) {
            return ItemNamePrefixString.Skull;
        } else if (namePrefix == ItemNamePrefix.Sol) {
            return ItemNamePrefixString.Sol;
        } else if (namePrefix == ItemNamePrefix.Soul) {
            return ItemNamePrefixString.Soul;
        } else if (namePrefix == ItemNamePrefix.Sorrow) {
            return ItemNamePrefixString.Sorrow;
        } else if (namePrefix == ItemNamePrefix.Spirit) {
            return ItemNamePrefixString.Spirit;
        } else if (namePrefix == ItemNamePrefix.Storm) {
            return ItemNamePrefixString.Storm;
        } else if (namePrefix == ItemNamePrefix.Tempest) {
            return ItemNamePrefixString.Tempest;
        } else if (namePrefix == ItemNamePrefix.Torment) {
            return ItemNamePrefixString.Torment;
        } else if (namePrefix == ItemNamePrefix.Vengeance) {
            return ItemNamePrefixString.Vengeance;
        } else if (namePrefix == ItemNamePrefix.Victory) {
            return ItemNamePrefixString.Victory;
        } else if (namePrefix == ItemNamePrefix.Viper) {
            return ItemNamePrefixString.Viper;
        } else if (namePrefix == ItemNamePrefix.Vortex) {
            return ItemNamePrefixString.Vortex;
        } else if (namePrefix == ItemNamePrefix.Woe) {
            return ItemNamePrefixString.Woe;
        } else if (namePrefix == ItemNamePrefix.Wrath) {
            return ItemNamePrefixString.Wrath;
        } else if (namePrefix == ItemNamePrefix.Lights) {
            return ItemNamePrefixString.Lights;
        } else if (namePrefix == ItemNamePrefix.Shimmering) {
            return ItemNamePrefixString.Shimmering;
        } else {
            return "Unknown";
        }
    }

    function prefix2ToString(uint8 nameSuffix) public pure returns (string memory) {
        if (nameSuffix == ItemNameSuffix.Bane) {
            return ItemNameSuffixString.Bane;
        } else if (nameSuffix == ItemNameSuffix.Root) {
            return ItemNameSuffixString.Root;
        } else if (nameSuffix == ItemNameSuffix.Bite) {
            return ItemNameSuffixString.Bite;
        } else if (nameSuffix == ItemNameSuffix.Song) {
            return ItemNameSuffixString.Song;
        } else if (nameSuffix == ItemNameSuffix.Roar) {
            return ItemNameSuffixString.Roar;
        } else if (nameSuffix == ItemNameSuffix.Grasp) {
            return ItemNameSuffixString.Grasp;
        } else if (nameSuffix == ItemNameSuffix.Instrument) {
            return ItemNameSuffixString.Instrument;
        } else if (nameSuffix == ItemNameSuffix.Glow) {
            return ItemNameSuffixString.Glow;
        } else if (nameSuffix == ItemNameSuffix.Bender) {
            return ItemNameSuffixString.Bender;
        } else if (nameSuffix == ItemNameSuffix.Shadow) {
            return ItemNameSuffixString.Shadow;
        } else if (nameSuffix == ItemNameSuffix.Whisper) {
            return ItemNameSuffixString.Whisper;
        } else if (nameSuffix == ItemNameSuffix.Shout) {
            return ItemNameSuffixString.Shout;
        } else if (nameSuffix == ItemNameSuffix.Growl) {
            return ItemNameSuffixString.Growl;
        } else if (nameSuffix == ItemNameSuffix.Tear) {
            return ItemNameSuffixString.Tear;
        } else if (nameSuffix == ItemNameSuffix.Peak) {
            return ItemNameSuffixString.Peak;
        } else if (nameSuffix == ItemNameSuffix.Form) {
            return ItemNameSuffixString.Form;
        } else if (nameSuffix == ItemNameSuffix.Sun) {
            return ItemNameSuffixString.Sun;
        } else if (nameSuffix == ItemNameSuffix.Moon) {
            return ItemNameSuffixString.Moon;
        } else {
            return "Unknown";
        }
    }

    function suffixToString(uint8 suffix) public pure returns (string memory) {
        if (suffix == ItemSuffix.of_Power) {
            return ItemSuffixString.of_Power;
        } else if (suffix == ItemSuffix.of_Giant) {
            return ItemSuffixString.of_Giant;
        } else if (suffix == ItemSuffix.of_Titans) {
            return ItemSuffixString.of_Titans;
        } else if (suffix == ItemSuffix.of_Skill) {
            return ItemSuffixString.of_Skill;
        } else if (suffix == ItemSuffix.of_Perfection) {
            return ItemSuffixString.of_Perfection;
        } else if (suffix == ItemSuffix.of_Brilliance) {
            return ItemSuffixString.of_Brilliance;
        } else if (suffix == ItemSuffix.of_Enlightenment) {
            return ItemSuffixString.of_Enlightenment;
        } else if (suffix == ItemSuffix.of_Protection) {
            return ItemSuffixString.of_Protection;
        } else if (suffix == ItemSuffix.of_Anger) {
            return ItemSuffixString.of_Anger;
        } else if (suffix == ItemSuffix.of_Rage) {
            return ItemSuffixString.of_Rage;
        } else if (suffix == ItemSuffix.of_Fury) {
            return ItemSuffixString.of_Fury;
        } else if (suffix == ItemSuffix.of_Vitriol) {
            return ItemSuffixString.of_Vitriol;
        } else if (suffix == ItemSuffix.of_the_Fox) {
            return ItemSuffixString.of_the_Fox;
        } else if (suffix == ItemSuffix.of_Detection) {
            return ItemSuffixString.of_Detection;
        } else if (suffix == ItemSuffix.of_Reflection) {
            return ItemSuffixString.of_Reflection;
        } else if (suffix == ItemSuffix.of_the_Twins) {
            return ItemSuffixString.of_the_Twins;
        } else {
            return "Unknown";
        }
    }
}

library ItemString {
    string internal constant Pendant = "Pendant";
    string internal constant Necklace = "Necklace";
    string internal constant Amulet = "Amulet";
    string internal constant SilverRing = "Silver Ring";
    string internal constant BronzeRing = "Bronze Ring";
    string internal constant PlatinumRing = "Platinum Ring";
    string internal constant TitaniumRing = "Titanium Ring";
    string internal constant GoldRing = "Gold Ring";
    string internal constant GhostWand = "Ghost Wand";
    string internal constant GraveWand = "Grave Wand";
    string internal constant BoneWand = "Bone Wand";
    string internal constant Wand = "Wand";
    string internal constant Grimoire = "Grimoire";
    string internal constant Chronicle = "Chronicle";
    string internal constant Tome = "Tome";
    string internal constant Book = "Book";
    string internal constant DivineRobe = "Divine Robe";
    string internal constant SilkRobe = "Silk Robe";
    string internal constant LinenRobe = "Linen Robe";
    string internal constant Robe = "Robe";
    string internal constant Shirt = "Shirt";
    string internal constant Crown = "Crown";
    string internal constant DivineHood = "Divine Hood";
    string internal constant SilkHood = "Silk Hood";
    string internal constant LinenHood = "Linen Hood";
    string internal constant Hood = "Hood";
    string internal constant BrightsilkSash = "Brightsilk Sash";
    string internal constant SilkSash = "Silk Sash";
    string internal constant WoolSash = "Wool Sash";
    string internal constant LinenSash = "Linen Sash";
    string internal constant Sash = "Sash";
    string internal constant DivineSlippers = "Divine Slippers";
    string internal constant SilkSlippers = "Silk Slippers";
    string internal constant WoolShoes = "Wool Shoes";
    string internal constant LinenShoes = "Linen Shoes";
    string internal constant Shoes = "Shoes";
    string internal constant DivineGloves = "Divine Gloves";
    string internal constant SilkGloves = "Silk Gloves";
    string internal constant WoolGloves = "Wool Gloves";
    string internal constant LinenGloves = "Linen Gloves";
    string internal constant Gloves = "Gloves";
    string internal constant Katana = "Katana";
    string internal constant Falchion = "Falchion";
    string internal constant Scimitar = "Scimitar";
    string internal constant LongSword = "Long Sword";
    string internal constant ShortSword = "Short Sword";
    string internal constant DemonHusk = "Demon Husk";
    string internal constant DragonskinArmor = "Dragonskin Armor";
    string internal constant StuddedLeatherArmor = "Studded Leather Armor";
    string internal constant HardLeatherArmor = "Hard Leather Armor";
    string internal constant LeatherArmor = "Leather Armor";
    string internal constant DemonCrown = "Demon Crown";
    string internal constant DragonsCrown = "Dragon's Crown";
    string internal constant WarCap = "War Cap";
    string internal constant LeatherCap = "Leather Cap";
    string internal constant Cap = "Cap";
    string internal constant DemonhideBelt = "Demonhide Belt";
    string internal constant DragonskinBelt = "Dragonskin Belt";
    string internal constant StuddedLeatherBelt = "Studded Leather Belt";
    string internal constant HardLeatherBelt = "Hard Leather Belt";
    string internal constant LeatherBelt = "Leather Belt";
    string internal constant DemonhideBoots = "Demonhide Boots";
    string internal constant DragonskinBoots = "Dragonskin Boots";
    string internal constant StuddedLeatherBoots = "Studded Leather Boots";
    string internal constant HardLeatherBoots = "Hard Leather Boots";
    string internal constant LeatherBoots = "Leather Boots";
    string internal constant DemonsHands = "Demon's Hands";
    string internal constant DragonskinGloves = "Dragonskin Gloves";
    string internal constant StuddedLeatherGloves = "Studded Leather Gloves";
    string internal constant HardLeatherGloves = "Hard Leather Gloves";
    string internal constant LeatherGloves = "Leather Gloves";
    string internal constant Warhammer = "Warhammer";
    string internal constant Quarterstaff = "Quarterstaff";
    string internal constant Maul = "Maul";
    string internal constant Mace = "Mace";
    string internal constant Club = "Club";
    string internal constant HolyChestplate = "Holy Chestplate";
    string internal constant OrnateChestplate = "Ornate Chestplate";
    string internal constant PlateMail = "Plate Mail";
    string internal constant ChainMail = "Chain Mail";
    string internal constant RingMail = "Ring Mail";
    string internal constant AncientHelm = "Ancient Helm";
    string internal constant OrnateHelm = "Ornate Helm";
    string internal constant GreatHelm = "Great Helm";
    string internal constant FullHelm = "Full Helm";
    string internal constant Helm = "Helm";
    string internal constant OrnateBelt = "Ornate Belt";
    string internal constant WarBelt = "War Belt";
    string internal constant PlatedBelt = "Plated Belt";
    string internal constant MeshBelt = "Mesh Belt";
    string internal constant HeavyBelt = "Heavy Belt";
    string internal constant HolyGreaves = "Holy Greaves";
    string internal constant OrnateGreaves = "Ornate Greaves";
    string internal constant Greaves = "Greaves";
    string internal constant ChainBoots = "Chain Boots";
    string internal constant HeavyBoots = "Heavy Boots";
    string internal constant HolyGauntlets = "Holy Gauntlets";
    string internal constant OrnateGauntlets = "Ornate Gauntlets";
    string internal constant Gauntlets = "Gauntlets";
    string internal constant ChainGloves = "Chain Gloves";
    string internal constant HeavyGloves = "Heavy Gloves";
}

library ItemSuffixString {
    string internal constant of_Power = "of Power";
    string internal constant of_Giant = "of Giant";
    string internal constant of_Titans = "of Titans";
    string internal constant of_Skill = "of Skill";
    string internal constant of_Perfection = "of Perfection";
    string internal constant of_Brilliance = "of Brilliance";
    string internal constant of_Enlightenment = "of Enlightenment";
    string internal constant of_Protection = "of Protection";
    string internal constant of_Anger = "of Anger";
    string internal constant of_Rage = "of Rage";
    string internal constant of_Fury = "of Fury";
    string internal constant of_Vitriol = "of Vitriol";
    string internal constant of_the_Fox = "of the Fox";
    string internal constant of_Detection = "of Detection";
    string internal constant of_Reflection = "of Reflection";
    string internal constant of_the_Twins = "of the Twins";
}

library ItemNameSuffixString {
    string internal constant Bane = "Bane";
    string internal constant Root = "Root";
    string internal constant Bite = "Bite";
    string internal constant Song = "Song";
    string internal constant Roar = "Roar";
    string internal constant Grasp = "Grasp";
    string internal constant Instrument = "Instrument";
    string internal constant Glow = "Glow";
    string internal constant Bender = "Bender";
    string internal constant Shadow = "Shadow";
    string internal constant Whisper = "Whisper";
    string internal constant Shout = "Shout";
    string internal constant Growl = "Growl";
    string internal constant Tear = "Tear";
    string internal constant Peak = "Peak";
    string internal constant Form = "Form";
    string internal constant Sun = "Sun";
    string internal constant Moon = "Moon";
}

library ItemNamePrefixString {
    string internal constant Agony = "Agony";
    string internal constant Apocalypse = "Apocalypse";
    string internal constant Armageddon = "Armageddon";
    string internal constant Beast = "Beast";
    string internal constant Behemoth = "Behemoth";
    string internal constant Blight = "Blight";
    string internal constant Blood = "Blood";
    string internal constant Bramble = "Bramble";
    string internal constant Brimstone = "Brimstone";
    string internal constant Brood = "Brood";
    string internal constant Carrion = "Carrion";
    string internal constant Cataclysm = "Cataclysm";
    string internal constant Chimeric = "Chimeric";
    string internal constant Corpse = "Corpse";
    string internal constant Corruption = "Corruption";
    string internal constant Damnation = "Damnation";
    string internal constant Death = "Death";
    string internal constant Demon = "Demon";
    string internal constant Dire = "Dire";
    string internal constant Dragon = "Dragon";
    string internal constant Dread = "Dread";
    string internal constant Doom = "Doom";
    string internal constant Dusk = "Dusk";
    string internal constant Eagle = "Eagle";
    string internal constant Empyrean = "Empyrean";
    string internal constant Fate = "Fate";
    string internal constant Foe = "Foe";
    string internal constant Gale = "Gale";
    string internal constant Ghoul = "Ghoul";
    string internal constant Gloom = "Gloom";
    string internal constant Glyph = "Glyph";
    string internal constant Golem = "Golem";
    string internal constant Grim = "Grim";
    string internal constant Hate = "Hate";
    string internal constant Havoc = "Havoc";
    string internal constant Honour = "Honour";
    string internal constant Horror = "Horror";
    string internal constant Hypnotic = "Hypnotic";
    string internal constant Kraken = "Kraken";
    string internal constant Loath = "Loath";
    string internal constant Maelstrom = "Maelstrom";
    string internal constant Mind = "Mind";
    string internal constant Miracle = "Miracle";
    string internal constant Morbid = "Morbid";
    string internal constant Oblivion = "Oblivion";
    string internal constant Onslaught = "Onslaught";
    string internal constant Pain = "Pain";
    string internal constant Pandemonium = "Pandemonium";
    string internal constant Phoenix = "Phoenix";
    string internal constant Plague = "Plague";
    string internal constant Rage = "Rage";
    string internal constant Rapture = "Rapture";
    string internal constant Rune = "Rune";
    string internal constant Skull = "Skull";
    string internal constant Sol = "Sol";
    string internal constant Soul = "Soul";
    string internal constant Sorrow = "Sorrow";
    string internal constant Spirit = "Spirit";
    string internal constant Storm = "Storm";
    string internal constant Tempest = "Tempest";
    string internal constant Torment = "Torment";
    string internal constant Vengeance = "Vengeance";
    string internal constant Victory = "Victory";
    string internal constant Viper = "Viper";
    string internal constant Vortex = "Vortex";
    string internal constant Woe = "Woe";
    string internal constant Wrath = "Wrath";
    string internal constant Lights = "Lights";
    string internal constant Shimmering = "Shimmering";
}