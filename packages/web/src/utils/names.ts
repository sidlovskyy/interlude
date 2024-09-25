export function getBeastName(id: bigint): string {
  switch (Number(id)) {
    // Magical Beasts
    // Magical T1s
    case 1: return "Warlock";
    case 2: return "Typhon";
    case 3: return "Jiangshi";
    case 4: return "Anansi";
    case 5: return "Basilisk";
    // Magical T2s
    case 6: return "Gorgon";
    case 7: return "Kitsune";
    case 8: return "Lich";
    case 9: return "Chimera";
    case 10: return "Wendigo";
    // Magical T3s
    case 11: return "Rakshasa";
    case 12: return "Werewolf";
    case 13: return "Banshee";
    case 14: return "Draugr";
    case 15: return "Vampire";
    // Magical T4s
    case 16: return "Goblin";
    case 17: return "Ghoul";
    case 18: return "Wraith";
    case 19: return "Sprite";
    case 20: return "Kappa";
    // Magical T5s
    case 21: return "Fairy";
    case 22: return "Leprechaun";
    case 23: return "Kelpie";
    case 24: return "Pixie";
    case 25: return "Gnome";

    // Hunter Beasts
    // Hunter T1s
    case 26: return "Griffin";
    case 27: return "Manticore";
    case 28: return "Phoenix";
    case 29: return "Dragon";
    case 30: return "Minotaur";
    // Hunter T2s
    case 31: return "Qilin";
    case 32: return "Ammit";
    case 33: return "Nue";
    case 34: return "Skinwalker";
    case 35: return "Chupacabra";
    // Hunter T3s
    case 36: return "Weretiger";
    case 37: return "Wyvern";
    case 38: return "Roc";
    case 39: return "Harpy";
    case 40: return "Pegasus";
    // Hunter T4s
    case 41: return "Hippogriff";
    case 42: return "Fenrir";
    case 43: return "Jaguar";
    case 44: return "Satori";
    case 45: return "DireWolf";
    // Hunter T5s
    case 46: return "Bear";
    case 47: return "Wolf";
    case 48: return "Mantis";
    case 49: return "Spider";
    case 50: return "Rat";

    // Brute Beasts
    // Brute T1s
    case 51: return "Kraken";
    case 52: return "Colossus";
    case 53: return "Balrog";
    case 54: return "Leviathan";
    case 55: return "Tarrasque";
    // Brute T2s
    case 56: return "Titan";
    case 57: return "Nephilim";
    case 58: return "Behemoth";
    case 59: return "Hydra";
    case 60: return "Juggernaut";
    // Brute T3s
    case 61: return "Oni";
    case 62: return "Jotunn";
    case 63: return "Ettin";
    case 64: return "Cyclops";
    case 65: return "Giant";
    // Brute T4s
    case 66: return "Nemean Lion";
    case 67: return "Berserker";
    case 68: return "Yeti";
    case 69: return "Golem";
    case 70: return "Ent";
    // Brute T5s
    case 71: return "Troll";
    case 72: return "Bigfoot";
    case 73: return "Ogre";
    case 74: return "Orc";
    case 75: return "Skeleton";

    default: return "Unknown";
  }
}

export function getSlotName(slot: bigint): string {
  switch (Number(slot)) {
    case 0: return "None";
    case 1: return "Weapon";
    case 2: return "Chest";
    case 3: return "Head";
    case 4: return "Waist";
    case 5: return "Foot";
    case 6: return "Hand";
    case 7: return "Neck";
    case 8: return "Ring";
    default: return "Unknown";
  }
}

export function getObstacleName(id: bigint): string {
  switch (Number(id)) {
    // Magical Obstacles
    // T1
    case 1: return "Demonic Altar";
    case 2: return "Vortex Of Despair";
    case 3: return "Eldritch Barrier";
    case 4: return "Soul Trap";
    case 5: return "Phantom Vortex";
    // T2
    case 6: return "Ectoplasmic Web";
    case 7: return "Spectral Chains";
    case 8: return "Infernal Pact";
    case 9: return "Arcane Explosion";
    case 10: return "Hypnotic Essence";
    // T3
    case 11: return "Mischievous Sprites";
    case 12: return "Soul Draining Statue";
    case 13: return "Petrifying Gaze";
    case 14: return "Summoning Circle";
    case 15: return "Ethereal Void";
    // T4
    case 16: return "Magic Lock";
    case 17: return "Bewitching Fog";
    case 18: return "Illusionary Maze";
    case 19: return "Spellbound Mirror";
    case 20: return "Ensnaring Shadow";
    // T5
    case 21: return "Dark Mist";
    case 22: return "Curse";
    case 23: return "Haunting Echo";
    case 24: return "Hex";
    case 25: return "Ghostly Whispers";

    // Sharp Obstacles
    // T1
    case 26: return "Pendulum Blades";
    case 27: return "Icy Razor Winds";
    case 28: return "Acidic Thorns";
    case 29: return "Dragon's Breath";
    case 30: return "Pendulum Scythe";
    // T2
    case 31: return "Flame Jet";
    case 32: return "Piercing Ice Darts";
    case 33: return "Glass Sand Storm";
    case 34: return "Poisoned Dart Wall";
    case 35: return "Spinning Blade Wheel";
    // T3
    case 36: return "Poison Dart";
    case 37: return "Spiked Tumbleweed";
    case 38: return "Thunderbolt";
    case 39: return "Giant Bear Trap";
    case 40: return "Steel Needle Rain";
    // T4
    case 41: return "Spiked Pit";
    case 42: return "Diamond Dust Storm";
    case 43: return "Trapdoor Scorpion Pit";
    case 44: return "Bladed Fan";
    case 45: return "Bear Trap";
    // T5
    case 46: return "Porcupine Quill";
    case 47: return "Hidden Arrow";
    case 48: return "Glass Shard";
    case 49: return "Thorn Bush";
    case 50: return "Jagged Rocks";

    // Crushing Obstacles
    // T1
    case 51: return "Collapsing Ceiling";
    case 52: return "Rockslide";
    case 53: return "Flash Flood";
    case 54: return "Clinging Roots";
    case 55: return "Collapsing Cavern";
    // T2
    case 56: return "Crushing Walls";
    case 57: return "Smashing Pillars";
    case 58: return "Rumbling Catacomb";
    case 59: return "Whirling Cyclone";
    case 60: return "Erupting Earth";
    // T3
    case 61: return "Subterranean Tremor";
    case 62: return "Falling Chandelier";
    case 63: return "Collapsing Bridge";
    case 64: return "Raging Sandstorm";
    case 65: return "Avalanching Rocks";
    // T4
    case 66: return "Tumbling Boulders";
    case 67: return "Slamming Iron Gate";
    case 68: return "Shifting Sandtrap";
    case 69: return "Erupting Mud Geyser";
    case 70: return "Crumbling Staircase";
    // T5
    case 71: return "Swinging Logs";
    case 72: return "Unstable Cliff";
    case 73: return "Toppling Statue";
    case 74: return "Tumbling Barrels";
    case 75: return "Rolling Boulder";

    default: return "Unknown";
  }
}

export function getItemName(id: bigint): string {
  switch (Number(id)) {
    case 1: return "Pendant";
    case 2: return "Necklace";
    case 3: return "Amulet";
    case 4: return "Silver Ring";
    case 5: return "Bronze Ring";
    case 6: return "Platinum Ring";
    case 7: return "Titanium Ring";
    case 8: return "Gold Ring";
    case 9: return "Ghost Wand";
    case 10: return "Grave Wand";
    case 11: return "Bone Wand";
    case 12: return "Wand";
    case 13: return "Grimoire";
    case 14: return "Chronicle";
    case 15: return "Tome";
    case 16: return "Book";
    case 17: return "Divine Robe";
    case 18: return "Silk Robe";
    case 19: return "Linen Robe";
    case 20: return "Robe";
    case 21: return "Shirt";
    case 22: return "Crown";
    case 23: return "Divine Hood";
    case 24: return "Silk Hood";
    case 25: return "Linen Hood";
    case 26: return "Hood";
    case 27: return "Brightsilk Sash";
    case 28: return "Silk Sash";
    case 29: return "Wool Sash";
    case 30: return "Linen Sash";
    case 31: return "Sash";
    case 32: return "Divine Slippers";
    case 33: return "Silk Slippers";
    case 34: return "Wool Shoes";
    case 35: return "Linen Shoes";
    case 36: return "Shoes";
    case 37: return "Divine Gloves";
    case 38: return "Silk Gloves";
    case 39: return "Wool Gloves";
    case 40: return "Linen Gloves";
    case 41: return "Gloves";
    case 42: return "Katana";
    case 43: return "Falchion";
    case 44: return "Scimitar";
    case 45: return "Long Sword";
    case 46: return "Short Sword";
    case 47: return "Demon Husk";
    case 48: return "Dragonskin Armor";
    case 49: return "Studded Leather Armor";
    case 50: return "Hard Leather Armor";
    case 51: return "Leather Armor";
    case 52: return "Demon Crown";
    case 53: return "Dragon's Crown";
    case 54: return "War Cap";
    case 55: return "Leather Cap";
    case 56: return "Cap";
    case 57: return "Demonhide Belt";
    case 58: return "Dragonskin Belt";
    case 59: return "Studded Leather Belt";
    case 60: return "Hard Leather Belt";
    case 61: return "Leather Belt";
    case 62: return "Demonhide Boots";
    case 63: return "Dragonskin Boots";
    case 64: return "Studded Leather Boots";
    case 65: return "Hard Leather Boots";
    case 66: return "Leather Boots";
    case 67: return "Demon's Hands";
    case 68: return "Dragonskin Gloves";
    case 69: return "Studded Leather Gloves";
    case 70: return "Hard Leather Gloves";
    case 71: return "Leather Gloves";
    case 72: return "Warhammer";
    case 73: return "Quarterstaff";
    case 74: return "Maul";
    case 75: return "Mace";
    case 76: return "Club";
    case 77: return "Holy Chestplate";
    case 78: return "Ornate Chestplate";
    case 79: return "Plate Mail";
    case 80: return "Chain Mail";
    case 81: return "Ring Mail";
    case 82: return "Ancient Helm";
    case 83: return "Ornate Helm";
    case 84: return "Great Helm";
    case 85: return "Full Helm";
    case 86: return "Helm";
    case 87: return "Ornate Belt";
    case 88: return "War Belt";
    case 89: return "Plated Belt";
    case 90: return "Mesh Belt";
    case 91: return "Heavy Belt";
    case 92: return "Holy Greaves";
    case 93: return "Ornate Greaves";
    case 94: return "Greaves";
    case 95: return "Chain Boots";
    case 96: return "Heavy Boots";
    case 97: return "Holy Gauntlets";
    case 98: return "Ornate Gauntlets";
    case 99: return "Gauntlets";
    case 100: return "Chain Gloves";
    case 101: return "Heavy Gloves";
    default: return "-";
  }
}

export function getItemTypeName(id: bigint): string {
  switch (Number(id)) {
    case 0: return "None";
    case 1: return "Magic or Cloth";
    case 2: return "Blade or Hide";
    case 3: return "Bludgeon or Metal";
    case 4: return "Necklace";
    case 5: return "Ring";
    default: return "Unknown";
  }
}