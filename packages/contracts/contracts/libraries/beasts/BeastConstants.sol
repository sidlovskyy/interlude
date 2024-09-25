// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library BeastSettings {
    uint8 internal constant STARTER_BEAST_HEALTH = 3;
    uint16 internal constant MAXIMUM_HEALTH = 1023; // 2^10 - 1
    uint16 internal constant MINIMUM_XP_REWARD = 4;
    uint8 internal constant CRITICAL_HIT_LEVEL_MULTIPLIER = 1;
    uint8 internal constant CRITICAL_HIT_AMBUSH_MULTIPLIER = 3;

    uint8 internal constant GOLD_REWARD_DIVISOR = 2;
    uint8 internal constant MAX_SPECIAL2 = 69;
    uint8 internal constant MAX_SPECIAL3 = 18;
}

library GoldMultiplier {
    uint8 internal constant T1 = 5; // 5 * level
    uint8 internal constant T2 = 4; // 4 * level
    uint8 internal constant T3 = 3; // 3 * level
    uint8 internal constant T4 = 2; // 2 * level
    uint8 internal constant T5 = 1; // 1 * level
}

library BeastId {
    // ====================================================================================================
    // Magical Beasts
    // ====================================================================================================

    // Magical T1s
    uint8 internal constant Warlock = 1; // A man who practices witchcraft
    uint8 internal constant Typhon = 2; // The deadliest monster of Greek mythology known as the "Father of All Monsters"
    uint8 internal constant Jiangshi = 3; // A type of reanimated corpse in Chinese legends and folklore
    uint8 internal constant Anansi = 4; // A trickster god known as the spirit of all knowledge of stories, usually taking the shape of a spider
    uint8 internal constant Basilisk = 5; // A legendary reptile reputed to be the king of serpents and said to have the power to cause death with a single glance

    // Magical T2s
    uint8 internal constant Gorgon = 6; // A female creature who turns those who look at her into stone in Greek mythology
    uint8 internal constant Kitsune = 7; // A fox with the ability to shape-shift into a human form in Japanese folklore
    uint8 internal constant Lich = 8; // A type of undead creature, often a spellcaster who has become undead to pursue power eternal
    uint8 internal constant Chimera = 9; // A monstrous fire-breathing hybrid creature from Greek mythology
    uint8 internal constant Wendigo = 10; // A mythical man-eating creature or evil spirit from the folklore of the First Nations Algonquin tribes

    // Magical T3s
    uint8 internal constant Rakshasa = 11; // A mythical being from Hindu mythology known to disrupt sacrifices, desecrate graves, and cause harm
    uint8 internal constant Werewolf = 12; // A human with the ability to shapeshift into a wolf, either purposely or after being placed under a curse
    uint8 internal constant Banshee = 13; // A female spirit in Irish folklore who heralds the death of a family member by wailing
    uint8 internal constant Draugr = 14; // Undead creatures from Norse mythology
    uint8 internal constant Vampire = 15; // A creature from folklore that subsists by feeding on the vital essence (usually in the form of blood) of the living

    // Magical T4s
    uint8 internal constant Goblin = 16; // A monstrous creature from European folklore, first attested in stories from the Middle Ages
    uint8 internal constant Ghoul = 17; // A demon or monster in Arabian mythology, associated with graveyards and consuming human flesh
    uint8 internal constant Wraith = 18; // An undead creature or a ghost in Scottish dialect
    uint8 internal constant Sprite = 19; // A broad term referring to a number of preternatural legendary creatures
    uint8 internal constant Kappa = 20; // Amphibious yōkai demons found in traditional Japanese folklore

    // Magical T5s
    uint8 internal constant Fairy = 21; // A type of mythical being or legendary creature in European folklore, particularly Celtic, Slavic, German, English, and French folklore
    uint8 internal constant Leprechaun = 22; // A diminutive supernatural being in Irish folklore, classed as a type of solitary fairy
    uint8 internal constant Kelpie = 23; // A shape-changing aquatic spirit of Scottish legend
    uint8 internal constant Pixie = 24; // A mythical creature of British folklore, considered to be particularly concentrated in the high moorland areas around Devon and Cornwall
    uint8 internal constant Gnome = 25; // A diminutive spirit in Renaissance magic and alchemy, first introduced by Paracelsus in the 16th century
    // ====================================================================================================

    // ====================================================================================================
    // Hunter Beasts
    // ====================================================================================================

    // Hunter T1s
    uint8 internal constant Griffin = 26; // Mythical creature with the body of a lion and the head and wings of an eagle
    uint8 internal constant Manticore = 27; // A Persian legendary creature similar to the sphinx but with a scorpion's tail
    uint8 internal constant Phoenix = 28; // Mythical bird that lived for five or six centuries in the Arabian desert, after this time burning itself on a funeral pyre and rising from the ashes with renewed youth to live through another cycle.
    uint8 internal constant Dragon = 29; // Large, powerful reptiles with wings and the ability to breathe fire, known for their immense strength, ferocity, and avarice for treasure
    uint8 internal constant Minotaur = 30; // A creature with the head of a bull and the body of a man in Greek mythology

    // Hunter T2s
    uint8 internal constant Qilin = 31; // A mythical hooved chimerical creature known in various East Asian cultures
    uint8 internal constant Ammit = 32; // An ancient Egyptian demon with a body that was part lion, hippopotamus, and crocodile
    uint8 internal constant Nue = 33; // A Japanese chimera with a monkey's face, tiger's body, and snake tail
    uint8 internal constant Skinwalker = 34; // A person, in Navajo culture, who can turn into, inhabit, or disguise themselves as an animal
    uint8 internal constant Chupacabra = 35; // A creature from American folklore that is known for drinking the blood of livestock

    // Hunter T3s
    uint8 internal constant Weretiger = 36; // A creature from Asian mythology, humans who can change into tigers
    uint8 internal constant Wyvern = 37; // A creature with a dragon's head and wings, a reptilian body, and a tail often ending in a diamond or arrow shape
    uint8 internal constant Roc = 38; // An enormous legendary bird of prey from Middle Eastern mythology
    uint8 internal constant Harpy = 39; // A death spirit with a bird body and a woman's face in Greek mythology
    uint8 internal constant Pegasus = 40; // A divine winged stallion in Greek mythology

    // Hunter T4s
    uint8 internal constant Hippogriff = 41; // A creature with the front half of an eagle and the back half of a horse from medieval literature
    uint8 internal constant Fenrir = 42; // A monstrous wolf in Norse mythology
    uint8 internal constant Jaguar = 43; // An animal known for its power and agility in various cultures
    uint8 internal constant Satori = 44; // A type of mythical creature
    uint8 internal constant DireWolf = 45; // A larger and more powerful version of a wolf from fantasy literature

    // Hunter T5s
    uint8 internal constant Bear = 46; // Large, powerful mammals known for their stocky build, thick fur, and strong claws. Recognized for their remarkable strength.
    uint8 internal constant Wolf = 47; // Carnivorous mammals known for their social nature and hunting prowess, characterized by their sharp teeth, keen senses, and powerful bodies.
    uint8 internal constant Mantis = 48; // A type of insect known for its unique posture and predatory behavior
    uint8 internal constant Spider = 49; // Arachnid characterized by eight legs, ability to produce silk, and their predatory nature. Known for their diverse sizes, shapes, and colors.
    uint8 internal constant Rat = 50; // Small rodents known for their ability to adapt to various environments, characterized by their small size, sharp teeth, and long tails.

    // Brute Beasts
    // Brute T1s
    uint8 internal constant Kraken = 51; // A giant sea monster from Scandinavian folklore
    uint8 internal constant Colossus = 52; // An exceptionally large and powerful entity from various mythologies and popular culture
    uint8 internal constant Balrog = 53; // A powerful fictional monster in J. R. R. Tolkien's Middle-earth
    uint8 internal constant Leviathan = 54; // A sea monster referenced in the Hebrew Bible
    uint8 internal constant Tarrasque = 55; // A legendary mythical beast from French folklore

    // Brute T2s
    uint8 internal constant Titan = 56; // A race of deities from Greek mythology
    uint8 internal constant Nephilim = 57; // The offspring of the "sons of God" and the "daughters of men" in the Bible
    uint8 internal constant Behemoth = 58; // A beast from the Book of Job, possibly a dinosaur or an elephant
    uint8 internal constant Hydra = 59; // A serpentine water monster with many heads in Greek and Roman mythology
    uint8 internal constant Juggernaut = 60; // Unstoppable beings from various mythologies and popular culture

    // Brute T3s
    uint8 internal constant Oni = 61; // A kind of yōkai, demon, or troll in Japanese folklore
    uint8 internal constant Jotunn = 62; // A type of entity contrasted with gods and other figures, such as dwarfs and elves, in Norse mythology
    uint8 internal constant Ettin = 63; // A two-headed giant in English folklore
    uint8 internal constant Cyclops = 64; // One-eyed giants from Greek mythology
    uint8 internal constant Giant = 65; // Humanoid beings of incredible strength and size

    // Brute T4s
    uint8 internal constant NemeanLion = 66; // A vicious monster in Greek mythology that lived at Nemea
    uint8 internal constant Berserker = 67; // Legendary warrior known for their intense and uncontrollable battle frenzy, displaying heightened strength, endurance, and a disregard for personal safety. They are often depicted as fierce warriors who enter a trance-like state in combat, exhibiting extraordinary ferocity and unleashing devastating attacks upon their enemies.
    uint8 internal constant Yeti = 68; // The Abominable Snowman from Himalayan folklore
    uint8 internal constant Golem = 69; // An animated anthropomorphic being in Jewish folklore
    uint8 internal constant Ent = 70; // A race of beings in J. R. R. Tolkien's fantasy world Middle-earth who resemble trees

    // Brute T5s
    uint8 internal constant Troll = 71; // A creature from Norse mythology and Scandinavian folklore
    uint8 internal constant Bigfoot = 72; // A hairy, upright-walking, ape-like creature that dwells in the wilderness
    uint8 internal constant Ogre = 73; // Large, hideous monster beings featured in mythology and fairy tales
    uint8 internal constant Orc = 74; // Corrupted humanoid creatures with foul appearances, known for their cruelty and viciousness, serving as minions of dark paymentToken, skilled in combat, and dwelling in gloomy places.
    uint8 internal constant Skeleton = 75; // A mythical creature portrayed in Classical times with the head and tail of a bull and the body of a man

    // If you add beasts, make sure to update MAX_ID below
    uint8 internal constant MAX_ID = 75;
}
