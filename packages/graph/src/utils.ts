export function getBeastName(id: i32): string {
  switch (id) {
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
    case 66: return "NemeanLion";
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