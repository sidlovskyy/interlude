// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";
import "forge-std/console.sol";

import "../../../contracts/libraries/Types.sol";

import {BeastId, BeastSettings} from  "../../../contracts/libraries/beasts/BeastConstants.sol";
import {ItemUtils} from  "../../../contracts/libraries/loot/utils/ItemUtils.sol";
import {ItemId, ItemSuffix} from  "../../../contracts/libraries/loot/LootConstants.sol";
import {LootLib} from  "../../../contracts/libraries/loot/LootLib.sol";
import {AdventurerConstants} from  "../../../contracts/libraries/adventurer/constants/AdventurerConstants.sol";
import {BagLib} from  "../../../contracts/libraries/adventurer/Bag.sol";
import {ItemLib} from  "../../../contracts/libraries/adventurer/Item.sol";
import {StatsLib} from  "../../../contracts/libraries/adventurer/Stats.sol";
import {EquipmentLib} from  "../../../contracts/libraries/adventurer/Equipment.sol";
import {AdventurerLib} from  "../../../contracts/libraries/adventurer/Adventurer.sol";

contract AdventurerMetaTest is Test {
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using AdventurerLib for Types.Adventurer;

    function test_jewelry_gold_bonus() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        uint16 baseGoldAmount = 100;

        // No gold ring equipped, should get no bonus
        assertEq(
            AdventurerLib.jewelryGoldBonus(adventurer.equipment.ring, baseGoldAmount),
            0,
            "no bonus with no gold ring"
        );

        // Equip gold ring with greatness 1
        Types.Item memory goldRing = Types.Item({id: ItemId.GoldRing, xp: 1});
        adventurer.equipment.ring = goldRing;
        uint256 bonus = AdventurerLib.jewelryGoldBonus(adventurer.equipment.ring, baseGoldAmount);
        assertEq(bonus, 3, "bonus should be 3");

        // Increase greatness of gold ring to 10
        adventurer.equipment.ring.xp = 100;
        bonus = AdventurerLib.jewelryGoldBonus(adventurer.equipment.ring, baseGoldAmount);
        assertEq(bonus, 30, "bonus should be 30");

        // Increase greatness of gold ring to 20
        adventurer.equipment.ring.xp = 400;
        bonus = AdventurerLib.jewelryGoldBonus(adventurer.equipment.ring, baseGoldAmount);
        assertEq(bonus, 60, "bonus should be 60");

        // Zero base case
        bonus = AdventurerLib.jewelryGoldBonus(adventurer.equipment.ring, 0);
        assertEq(bonus, 0, "bonus should be 0");

        // Change to platinum ring
        Types.Item memory platinumRing = Types.Item({id: ItemId.PlatinumRing, xp: 1});
        adventurer.equipment.ring = platinumRing;
        bonus = AdventurerLib.jewelryGoldBonus(adventurer.equipment.ring, 0);
        assertEq(bonus, 0, "no bonus with platinum ring");
    }

    function test_get_bonus_luck() public pure {
        // Equip silver ring with greatness 1
        Types.Item memory silverRing = Types.Item({id: ItemId.SilverRing, xp: 1});
        assertEq(
            AdventurerLib.jewelryBonusLuck(silverRing),
            AdventurerConstants.SILVER_RING_LUCK_BONUS_PER_GREATNESS,
            "wrong g1 bonus luck"
        );

        // Increase greatness to 20
        silverRing.xp = 400;
        assertEq(
            AdventurerLib.jewelryBonusLuck(silverRing),
            AdventurerConstants.SILVER_RING_LUCK_BONUS_PER_GREATNESS * 20,
            "wrong g20 bonus luck"
        );

        // Verify none of the other rings provide a luck bonus
        Types.Item memory goldRing = Types.Item({id: ItemId.GoldRing, xp: 400});
        Types.Item memory bronzeRing = Types.Item({id: ItemId.BronzeRing, xp: 400});
        Types.Item memory platinumRing = Types.Item({id: ItemId.PlatinumRing, xp: 400});
        Types.Item memory titaniumRing = Types.Item({id: ItemId.TitaniumRing, xp: 400});

        assertEq(AdventurerLib.jewelryBonusLuck(goldRing), 0, "no bonus luck for gold ring");
        assertEq(AdventurerLib.jewelryBonusLuck(bronzeRing), 0, "no bonus luck for bronze ring");
        assertEq(AdventurerLib.jewelryBonusLuck(platinumRing), 0, "no bonus luck for platinum ring");
        assertEq(AdventurerLib.jewelryBonusLuck(titaniumRing), 0, "no bonus luck for titanium ring");
    }

    function test_unlocked_specials() public pure {
        uint8 previousLevel = 0;
        uint8 newLevel = 0;
        (bool suffixUnlocked, bool prefixesUnlocked) = AdventurerLib.unlockedSpecials(previousLevel, newLevel);
        assertFalse(suffixUnlocked, "suffix should not be unlocked");
        assertFalse(prefixesUnlocked, "prefixes should not be unlocked");

        previousLevel = 0;
        newLevel = 1;
        (suffixUnlocked, prefixesUnlocked) = AdventurerLib.unlockedSpecials(previousLevel, newLevel);
        assertFalse(suffixUnlocked, "suffix should not be unlocked");
        assertFalse(prefixesUnlocked, "prefixes should not be unlocked");

        previousLevel = 1;
        newLevel = 14;
        (suffixUnlocked, prefixesUnlocked) = AdventurerLib.unlockedSpecials(previousLevel, newLevel);
        assertFalse(suffixUnlocked, "suffix should not be unlocked");
        assertFalse(prefixesUnlocked, "prefixes should not be unlocked");

        previousLevel = 14;
        newLevel = 15;
        (suffixUnlocked, prefixesUnlocked) = AdventurerLib.unlockedSpecials(previousLevel, newLevel);
        assertTrue(suffixUnlocked, "suffix should be unlocked");
        assertFalse(prefixesUnlocked, "prefixes should not be unlocked");

        previousLevel = 15;
        newLevel = 18;
        (suffixUnlocked, prefixesUnlocked) = AdventurerLib.unlockedSpecials(previousLevel, newLevel);
        assertFalse(suffixUnlocked, "suffix should not be unlocked");
        assertFalse(prefixesUnlocked, "prefixes should not be unlocked");

        previousLevel = 18;
        newLevel = 19;
        (suffixUnlocked, prefixesUnlocked) = AdventurerLib.unlockedSpecials(previousLevel, newLevel);
        assertFalse(suffixUnlocked, "suffix should not be unlocked");
        assertTrue(prefixesUnlocked, "prefixes should be unlocked");

        previousLevel = 19;
        newLevel = 20;
        (suffixUnlocked, prefixesUnlocked) = AdventurerLib.unlockedSpecials(previousLevel, newLevel);
        assertFalse(suffixUnlocked, "suffix should not be unlocked");
        assertFalse(prefixesUnlocked, "prefixes should not be unlocked");

        previousLevel = 14;
        newLevel = 19;
        (suffixUnlocked, prefixesUnlocked) = AdventurerLib.unlockedSpecials(previousLevel, newLevel);
        assertTrue(suffixUnlocked, "suffix should be unlocked");
        assertTrue(prefixesUnlocked, "prefixes should be unlocked");
    }

    function test_jewelry_armor_bonus() public pure {
        // Amulet test cases
        Types.Item memory amulet = Types.Item({id: ItemId.Amulet, xp: 400});
        assertEq(
            AdventurerLib.getJewelryArmorBonus(amulet, Types.ItemType.None, 100),
            0,
            "None Type gets 0 bonus"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(amulet, Types.ItemType.Magic_or_Cloth, 100),
            AdventurerConstants.NECKLACE_ARMOR_BONUS * 20,
            "Amulet provides cloth bonus"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(amulet, Types.ItemType.Blade_or_Hide, 100),
            0,
            "Amulet does not boost hide"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(amulet, Types.ItemType.Bludgeon_or_Metal, 100),
            0,
            "Amulet does not boost metal"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(amulet, Types.ItemType.Necklace, 100),
            0,
            "Necklace Type gets 0 bonus"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(amulet, Types.ItemType.Ring, 100),
            0,
            "Ring Type gets 0 bonus"
        );

        // Pendant test cases
        Types.Item memory pendant = Types.Item({id: ItemId.Pendant, xp: 400});
        assertEq(
            AdventurerLib.getJewelryArmorBonus(pendant, Types.ItemType.None, 100),
            0,
            "None Type gets 0 bonus"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(pendant, Types.ItemType.Magic_or_Cloth, 100),
            0,
            "Pendant does not boost cloth"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(pendant, Types.ItemType.Blade_or_Hide, 100),
            AdventurerConstants.NECKLACE_ARMOR_BONUS * 20,
            "Pendant boosts hide"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(pendant, Types.ItemType.Bludgeon_or_Metal, 100),
            0,
            "Pendant does not boost metal"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(pendant, Types.ItemType.Necklace, 100),
            0,
            "Necklace Type gets 0 bonus"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(pendant, Types.ItemType.Ring, 100),
            0,
            "Ring Type gets 0 bonus"
        );

        // Necklace test cases
        Types.Item memory necklace = Types.Item({id: ItemId.Necklace, xp: 400});
        assertEq(
            AdventurerLib.getJewelryArmorBonus(necklace, Types.ItemType.None, 100),
            0,
            "None Type gets 0 bonus"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(necklace, Types.ItemType.Magic_or_Cloth, 100),
            0,
            "Necklace does not boost cloth"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(necklace, Types.ItemType.Blade_or_Hide, 100),
            0,
            "Necklace does not boost hide"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(necklace, Types.ItemType.Bludgeon_or_Metal, 100),
            AdventurerConstants.NECKLACE_ARMOR_BONUS * 20,
            "Necklace boosts metal"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(necklace, Types.ItemType.Necklace, 100),
            0,
            "Necklace Type gets 0 bonus"
        );
        assertEq(
            AdventurerLib.getJewelryArmorBonus(necklace, Types.ItemType.Ring, 100),
            0,
            "Ring Type gets 0 bonus"
        );

        // Test non-jewelry item (katana)
        Types.Item memory katana = Types.Item({id: ItemId.Katana, xp: 400});
        assertEq(
            AdventurerLib.getJewelryArmorBonus(katana, Types.ItemType.None, 100),
            0,
            "Katana does not boost armor"
        );
    }

    function test_name_match_bonus_damage() public pure {
        uint16 baseDamage = 100;

        // Test titanium ring (should give no bonus)
        Types.Item memory titaniumRing = Types.Item({id: ItemId.TitaniumRing, xp: 400});
        assertEq(
            AdventurerLib.nameMatchBonusDamage(titaniumRing, baseDamage),
            0,
            "no bonus for titanium ring"
        );

        // Test platinum ring with 0 greatness (should give minimum bonus)
        Types.Item memory platinumRing = Types.Item({id: ItemId.PlatinumRing, xp: 0});
        assertEq(
            AdventurerLib.nameMatchBonusDamage(platinumRing, baseDamage),
            AdventurerConstants.JEWELRY_BONUS_NAME_MATCH_PERCENT_PER_GREATNESS,
            "should be 3hp name bonus"
        );

        // Test platinum ring with 10 greatness
        platinumRing.xp = 100;
        assertEq(
            AdventurerLib.nameMatchBonusDamage(platinumRing, baseDamage),
            AdventurerConstants.JEWELRY_BONUS_NAME_MATCH_PERCENT_PER_GREATNESS * 10,
            "should be 30hp name bonus"
        );

        // Test platinum ring with 20 greatness
        platinumRing.xp = 400;
        assertEq(
            AdventurerLib.nameMatchBonusDamage(platinumRing, baseDamage),
            AdventurerConstants.JEWELRY_BONUS_NAME_MATCH_PERCENT_PER_GREATNESS * 20,
            "should be 60hp name bonus"
        );
    }

    function test_get_beast() public pure {
        // Fetch beast with initial parameters
        Types.Beast memory beast = AdventurerLib.getBeast(1, 12, 1, 1, 1, 1, 1);

        // Check initial beast parameters
        assertEq(beast.combatSpec.level, 1, "beast should be level 1");
        assertEq(beast.combatSpec.specials.special1, 0, "beast should have no special1");
        assertEq(beast.combatSpec.specials.special2, 0, "beast should have no special2");
        assertEq(beast.combatSpec.specials.special3, 0, "beast should have no special3");

        // Fetch beast again with same parameters to validate consistency
        beast = AdventurerLib.getBeast(1, 12, 1, 1, 1, 1, 1);

        // Check beast parameters again
        assertEq(beast.combatSpec.level, 1, "beast should be level 1");
        assertEq(beast.combatSpec.specials.special1, 0, "beast should have no special1");
        assertEq(beast.combatSpec.specials.special2, 0, "beast should have no special2");
        assertEq(beast.combatSpec.specials.special3, 0, "beast should have no special3");
    }

    function test_get_beast_distribution_fixed_entropy() public pure {
        uint32 warlockCount = 0;
        uint32 typhonCount = 0;
        uint32 jiangshiCount = 0;
        uint32 anansiCount = 0;
        uint32 basiliskCount = 0;
        uint32 gorgonCount = 0;
        uint32 kitsuneCount = 0;
        uint32 lichCount = 0;
        uint32 chimeraCount = 0;
        uint32 wendigoCount = 0;
        uint32 rakshasaCount = 0;
        uint32 werewolfCount = 0;
        uint32 bansheeCount = 0;
        uint32 draugrCount = 0;
        uint32 vampireCount = 0;
        uint32 goblinCount = 0;
        uint32 ghoulCount = 0;
        uint32 wraithCount = 0;
        uint32 spriteCount = 0;
        uint32 kappaCount = 0;
        uint32 fairyCount = 0;
        uint32 leprechaunCount = 0;
        uint32 kelpieCount = 0;
        uint32 pixieCount = 0;
        uint32 gnomeCount = 0;
        uint32 griffinCount = 0;
        uint32 manticoreCount = 0;
        uint32 phoenixCount = 0;
        uint32 dragonCount = 0;
        uint32 minotaurCount = 0;
        uint32 qilinCount = 0;
        uint32 ammitCount = 0;
        uint32 nueCount = 0;
        uint32 skinwalkerCount = 0;
        uint32 chupacabraCount = 0;
        uint32 weretigerCount = 0;
        uint32 wyvernCount = 0;
        uint32 rocCount = 0;
        uint32 harpyCount = 0;
        uint32 pegasusCount = 0;
        uint32 hippogriffCount = 0;
        uint32 fenrirCount = 0;
        uint32 jaguarCount = 0;
        uint32 satoriCount = 0;
        uint32 direwolfCount = 0;
        uint32 bearCount = 0;
        uint32 wolfCount = 0;
        uint32 mantisCount = 0;
        uint32 spiderCount = 0;
        uint32 ratCount = 0;
        uint32 krakenCount = 0;
        uint32 colossusCount = 0;
        uint32 balrogCount = 0;
        uint32 leviathanCount = 0;
        uint32 tarrasqueCount = 0;
        uint32 titanCount = 0;
        uint32 nephilimCount = 0;
        uint32 behemothCount = 0;
        uint32 hydraCount = 0;
        uint32 juggernautCount = 0;
        uint32 oniCount = 0;
        uint32 jotunnCount = 0;
        uint32 ettinCount = 0;
        uint32 cyclopsCount = 0;
        uint32 giantCount = 0;
        uint32 nemeanLionCount = 0;
        uint32 berserkerCount = 0;
        uint32 yetiCount = 0;
        uint32 golemCount = 0;
        uint32 entCount = 0;
        uint32 trollCount = 0;
        uint32 bigfootCount = 0;
        uint32 ogreCount = 0;
        uint32 orcCount = 0;
        uint32 skeletonCount = 0;

        uint32 totalBeasts = 0;
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        uint16 xp = 1;

        uint64 levelSeed = 123456789;
        while (xp < 2000) {
            adventurer.xp = xp;

            (
                uint32 beastSeed,
                ,
                uint16 beastHealthRnd,
                uint16 beastLevelRnd,
                uint8 beastSpecials1Rnd,
                uint8 beastSpecials2Rnd,
                ,
                uint8 exploreRnd
            ) = AdventurerLib.getRandomness(adventurer.xp, levelSeed);

            if (AdventurerLib.getRandomExplore(exploreRnd) == Types.ExploreResult.Beast) {
                totalBeasts++;

                Types.Beast memory beast = AdventurerLib.getBeast(
                    adventurer.getLevel(),
                    adventurer.equipment.weapon.id,
                    beastSeed,
                    beastHealthRnd,
                    beastLevelRnd,
                    beastSpecials1Rnd,
                    beastSpecials2Rnd
                );

                if (beast.id == BeastId.Warlock) {
                    warlockCount++;
                } else if (beast.id == BeastId.Typhon) {
                    typhonCount++;
                } else if (beast.id == BeastId.Jiangshi) {
                    jiangshiCount++;
                } else if (beast.id == BeastId.Anansi) {
                    anansiCount++;
                } else if (beast.id == BeastId.Basilisk) {
                    basiliskCount++;
                } else if (beast.id == BeastId.Gorgon) {
                    gorgonCount++;
                } else if (beast.id == BeastId.Kitsune) {
                    kitsuneCount++;
                } else if (beast.id == BeastId.Lich) {
                    lichCount++;
                } else if (beast.id == BeastId.Chimera) {
                    chimeraCount++;
                } else if (beast.id == BeastId.Wendigo) {
                    wendigoCount++;
                } else if (beast.id == BeastId.Rakshasa) {
                    rakshasaCount++;
                } else if (beast.id == BeastId.Werewolf) {
                    werewolfCount++;
                } else if (beast.id == BeastId.Banshee) {
                    bansheeCount++;
                } else if (beast.id == BeastId.Draugr) {
                    draugrCount++;
                } else if (beast.id == BeastId.Vampire) {
                    vampireCount++;
                } else if (beast.id == BeastId.Goblin) {
                    goblinCount++;
                } else if (beast.id == BeastId.Ghoul) {
                    ghoulCount++;
                } else if (beast.id == BeastId.Wraith) {
                    wraithCount++;
                } else if (beast.id == BeastId.Sprite) {
                    spriteCount++;
                } else if (beast.id == BeastId.Kappa) {
                    kappaCount++;
                } else if (beast.id == BeastId.Fairy) {
                    fairyCount++;
                } else if (beast.id == BeastId.Leprechaun) {
                    leprechaunCount++;
                } else if (beast.id == BeastId.Kelpie) {
                    kelpieCount++;
                } else if (beast.id == BeastId.Pixie) {
                    pixieCount++;
                } else if (beast.id == BeastId.Gnome) {
                    gnomeCount++;
                } else if (beast.id == BeastId.Griffin) {
                    griffinCount++;
                } else if (beast.id == BeastId.Manticore) {
                    manticoreCount++;
                } else if (beast.id == BeastId.Phoenix) {
                    phoenixCount++;
                } else if (beast.id == BeastId.Dragon) {
                    dragonCount++;
                } else if (beast.id == BeastId.Minotaur) {
                    minotaurCount++;
                } else if (beast.id == BeastId.Qilin) {
                    qilinCount++;
                } else if (beast.id == BeastId.Ammit) {
                    ammitCount++;
                } else if (beast.id == BeastId.Nue) {
                    nueCount++;
                } else if (beast.id == BeastId.Skinwalker) {
                    skinwalkerCount++;
                } else if (beast.id == BeastId.Chupacabra) {
                    chupacabraCount++;
                } else if (beast.id == BeastId.Weretiger) {
                    weretigerCount++;
                } else if (beast.id == BeastId.Wyvern) {
                    wyvernCount++;
                } else if (beast.id == BeastId.Roc) {
                    rocCount++;
                } else if (beast.id == BeastId.Harpy) {
                    harpyCount++;
                } else if (beast.id == BeastId.Pegasus) {
                    pegasusCount++;
                } else if (beast.id == BeastId.Hippogriff) {
                    hippogriffCount++;
                } else if (beast.id == BeastId.Fenrir) {
                    fenrirCount++;
                } else if (beast.id == BeastId.Jaguar) {
                    jaguarCount++;
                } else if (beast.id == BeastId.Satori) {
                    satoriCount++;
                } else if (beast.id == BeastId.DireWolf) {
                    direwolfCount++;
                } else if (beast.id == BeastId.Bear) {
                    bearCount++;
                } else if (beast.id == BeastId.Wolf) {
                    wolfCount++;
                } else if (beast.id == BeastId.Mantis) {
                    mantisCount++;
                } else if (beast.id == BeastId.Spider) {
                    spiderCount++;
                } else if (beast.id == BeastId.Rat) {
                    ratCount++;
                } else if (beast.id == BeastId.Kraken) {
                    krakenCount++;
                } else if (beast.id == BeastId.Colossus) {
                    colossusCount++;
                } else if (beast.id == BeastId.Balrog) {
                    balrogCount++;
                } else if (beast.id == BeastId.Leviathan) {
                    leviathanCount++;
                } else if (beast.id == BeastId.Tarrasque) {
                    tarrasqueCount++;
                } else if (beast.id == BeastId.Titan) {
                    titanCount++;
                } else if (beast.id == BeastId.Nephilim) {
                    nephilimCount++;
                } else if (beast.id == BeastId.Behemoth) {
                    behemothCount++;
                } else if (beast.id == BeastId.Hydra) {
                    hydraCount++;
                } else if (beast.id == BeastId.Juggernaut) {
                    juggernautCount++;
                } else if (beast.id == BeastId.Oni) {
                    oniCount++;
                } else if (beast.id == BeastId.Jotunn) {
                    jotunnCount++;
                } else if (beast.id == BeastId.Ettin) {
                    ettinCount++;
                } else if (beast.id == BeastId.Cyclops) {
                    cyclopsCount++;
                } else if (beast.id == BeastId.Giant) {
                    giantCount++;
                } else if (beast.id == BeastId.NemeanLion) {
                    nemeanLionCount++;
                } else if (beast.id == BeastId.Berserker) {
                    berserkerCount++;
                } else if (beast.id == BeastId.Yeti) {
                    yetiCount++;
                } else if (beast.id == BeastId.Golem) {
                    golemCount++;
                } else if (beast.id == BeastId.Ent) {
                    entCount++;
                } else if (beast.id == BeastId.Troll) {
                    trollCount++;
                } else if (beast.id == BeastId.Bigfoot) {
                    bigfootCount++;
                } else if (beast.id == BeastId.Ogre) {
                    ogreCount++;
                } else if (beast.id == BeastId.Orc) {
                    orcCount++;
                } else if (beast.id == BeastId.Skeleton) {
                    skeletonCount++;
                }
            }

            xp++;
        }

        uint32 warlockPercentage = (warlockCount * 1000) / totalBeasts;
        assertTrue(warlockPercentage >= 4 && warlockPercentage <= 23, "warlock distribution");

        uint32 typhonPercentage = (typhonCount * 1000) / totalBeasts;
        assertTrue(typhonPercentage >= 4 && typhonPercentage <= 23, "typhon distribution");

        uint32 jiangshiPercentage = (jiangshiCount * 1000) / totalBeasts;
        assertTrue(jiangshiPercentage >= 4 && jiangshiPercentage <= 23, "jiangshi distribution");

        uint32 anansiPercentage = (anansiCount * 1000) / totalBeasts;
        assertTrue(anansiPercentage >= 4 && anansiPercentage <= 23, "anansi distribution");

        uint32 basiliskPercentage = (basiliskCount * 1000) / totalBeasts;
        assertTrue(basiliskPercentage >= 4 && basiliskPercentage <= 23, "basilisk distribution");

        uint32 gorgonPercentage = (gorgonCount * 1000) / totalBeasts;
        assertTrue(gorgonPercentage >= 4 && gorgonPercentage <= 23, "gorgon distribution");

        uint32 kitsunePercentage = (kitsuneCount * 1000) / totalBeasts;
        assertTrue(kitsunePercentage >= 4 && kitsunePercentage <= 23, "kitsune distribution");

        uint32 lichPercentage = (lichCount * 1000) / totalBeasts;
        assertTrue(lichPercentage >= 4 && lichPercentage <= 23, "lich distribution");

        uint32 chimeraPercentage = (chimeraCount * 1000) / totalBeasts;
        assertTrue(chimeraPercentage >= 4 && chimeraPercentage <= 23, "chimera distribution");

        uint32 wendigoPercentage = (wendigoCount * 1000) / totalBeasts;
        assertTrue(wendigoPercentage >= 4 && wendigoPercentage <= 23, "wendigo distribution");

        uint32 rakshasaPercentage = (rakshasaCount * 1000) / totalBeasts;
        assertTrue(rakshasaPercentage >= 4 && rakshasaPercentage <= 23, "rakshasa distribution");

        uint32 werewolfPercentage = (werewolfCount * 1000) / totalBeasts;
        assertTrue(werewolfPercentage >= 4 && werewolfPercentage <= 23, "werewolf distribution");

        uint32 bansheePercentage = (bansheeCount * 1000) / totalBeasts;
        assertTrue(bansheePercentage >= 4 && bansheePercentage <= 23, "banshee distribution");

        uint32 draugrPercentage = (draugrCount * 1000) / totalBeasts;
        assertTrue(draugrPercentage >= 4 && draugrPercentage <= 23, "draugr distribution");

        uint32 vampirePercentage = (vampireCount * 1000) / totalBeasts;
        assertTrue(vampirePercentage >= 4 && vampirePercentage <= 23, "vampire distribution");

        uint32 goblinPercentage = (goblinCount * 1000) / totalBeasts;
        assertTrue(goblinPercentage >= 4 && goblinPercentage <= 23, "goblin distribution");

        uint32 ghoulPercentage = (ghoulCount * 1000) / totalBeasts;
        assertTrue(ghoulPercentage >= 4 && ghoulPercentage <= 23, "ghoul distribution");

        uint32 wraithPercentage = (wraithCount * 1000) / totalBeasts;
        assertTrue(wraithPercentage >= 4 && wraithPercentage <= 23, "wraith distribution");

        uint32 spritePercentage = (spriteCount * 1000) / totalBeasts;
        assertTrue(spritePercentage >= 4 && spritePercentage <= 23, "sprite distribution");

        uint32 kappaPercentage = (kappaCount * 1000) / totalBeasts;
        assertTrue(kappaPercentage >= 4 && kappaPercentage <= 23, "kappa distribution");

        uint32 fairyPercentage = (fairyCount * 1000) / totalBeasts;
        assertTrue(fairyPercentage >= 4 && fairyPercentage <= 23, "fairy distribution");

        uint32 leprechaunPercentage = (leprechaunCount * 1000) / totalBeasts;
        assertTrue(leprechaunPercentage >= 4 && leprechaunPercentage <= 23, "leprechaun distribution");

        uint32 kelpiePercentage = (kelpieCount * 1000) / totalBeasts;
        assertTrue(kelpiePercentage >= 4 && kelpiePercentage <= 23, "kelpie distribution");

        uint32 pixiePercentage = (pixieCount * 1000) / totalBeasts;
        assertTrue(pixiePercentage >= 4 && pixiePercentage <= 23, "pixie distribution");

        uint32 gnomePercentage = (gnomeCount * 1000) / totalBeasts;
        assertTrue(gnomePercentage >= 4 && gnomePercentage <= 23, "gnome distribution");

        uint32 griffinPercentage = (griffinCount * 1000) / totalBeasts;
        assertTrue(griffinPercentage >= 4 && griffinPercentage <= 23, "griffin distribution");

        uint32 manticorePercentage = (manticoreCount * 1000) / totalBeasts;
        assertTrue(manticorePercentage >= 4 && manticorePercentage <= 23, "manticore distribution");

        uint32 phoenixPercentage = (phoenixCount * 1000) / totalBeasts;
        assertTrue(phoenixPercentage >= 4 && phoenixPercentage <= 23, "phoenix distribution");

        uint32 dragonPercentage = (dragonCount * 1000) / totalBeasts;
        assertTrue(dragonPercentage >= 4 && dragonPercentage <= 23, "dragon distribution");

        uint32 minotaurPercentage = (minotaurCount * 1000) / totalBeasts;
        assertTrue(minotaurPercentage >= 4 && minotaurPercentage <= 23, "minotaur distribution");

        uint32 qilinPercentage = (qilinCount * 1000) / totalBeasts;
        assertTrue(qilinPercentage >= 4 && qilinPercentage <= 23, "qilin distribution");

        uint32 ammitPercentage = (ammitCount * 1000) / totalBeasts;
        assertTrue(ammitPercentage >= 4 && ammitPercentage <= 23, "ammit distribution");

        uint32 nuePercentage = (nueCount * 1000) / totalBeasts;
        assertTrue(nuePercentage >= 4 && nuePercentage <= 23, "nue distribution");

        uint32 skinwalkerPercentage = (skinwalkerCount * 1000) / totalBeasts;
        assertTrue(skinwalkerPercentage >= 4 && skinwalkerPercentage <= 23, "skinwalker distribution");

        uint32 chupacabraPercentage = (chupacabraCount * 1000) / totalBeasts;
        assertTrue(chupacabraPercentage >= 4 && chupacabraPercentage <= 23, "chupacabra distribution");

        uint32 weretigerPercentage = (weretigerCount * 1000) / totalBeasts;
        assertTrue(weretigerPercentage >= 4 && weretigerPercentage <= 23, "weretiger distribution");

        uint32 wyvernPercentage = (wyvernCount * 1000) / totalBeasts;
        assertTrue(wyvernPercentage >= 4 && wyvernPercentage <= 23, "wyvern distribution");

        uint32 rocPercentage = (rocCount * 1000) / totalBeasts;
        assertTrue(rocPercentage >= 4 && rocPercentage <= 23, "roc distribution");

        uint32 harpyPercentage = (harpyCount * 1000) / totalBeasts;
        assertTrue(harpyPercentage >= 4 && harpyPercentage <= 23, "harpy distribution");

        uint32 pegasusPercentage = (pegasusCount * 1000) / totalBeasts;
        assertTrue(pegasusPercentage >= 4 && pegasusPercentage <= 23, "pegasus distribution");

        uint32 hippogriffPercentage = (hippogriffCount * 1000) / totalBeasts;
        assertTrue(hippogriffPercentage >= 4 && hippogriffPercentage <= 23, "hippogriff distribution");

        uint32 fenrirPercentage = (fenrirCount * 1000) / totalBeasts;
        assertTrue(fenrirPercentage >= 4 && fenrirPercentage <= 23, "fenrir distribution");

        uint32 jaguarPercentage = (jaguarCount * 1000) / totalBeasts;
        assertTrue(jaguarPercentage >= 4 && jaguarPercentage <= 23, "jaguar distribution");

        uint32 satoriPercentage = (satoriCount * 1000) / totalBeasts;
        assertTrue(satoriPercentage >= 4 && satoriPercentage <= 23, "satori distribution");

        uint32 direwolfPercentage = (direwolfCount * 1000) / totalBeasts;
        assertTrue(direwolfPercentage >= 4 && direwolfPercentage <= 23, "direwolf distribution");

        uint32 bearPercentage = (bearCount * 1000) / totalBeasts;
        assertTrue(bearPercentage >= 4 && bearPercentage <= 23, "bear distribution");

        uint32 wolfPercentage = (wolfCount * 1000) / totalBeasts;
        assertTrue(wolfPercentage >= 4 && wolfPercentage <= 23, "wolf distribution");

        uint32 mantisPercentage = (mantisCount * 1000) / totalBeasts;
        assertTrue(mantisPercentage >= 4 && mantisPercentage <= 23, "mantis distribution");

        uint32 spiderPercentage = (spiderCount * 1000) / totalBeasts;
        assertTrue(spiderPercentage >= 4 && spiderPercentage <= 23, "spider distribution");

        uint32 ratPercentage = (ratCount * 1000) / totalBeasts;
        assertTrue(ratPercentage >= 4 && ratPercentage <= 23, "rat distribution");

        uint32 krakenPercentage = (krakenCount * 1000) / totalBeasts;
        assertTrue(krakenPercentage >= 4 && krakenPercentage <= 23, "kraken distribution");

        uint32 colossusPercentage = (colossusCount * 1000) / totalBeasts;
        assertTrue(colossusPercentage >= 4 && colossusPercentage <= 23, "colossus distribution");

        uint32 balrogPercentage = (balrogCount * 1000) / totalBeasts;
        assertTrue(balrogPercentage >= 4 && balrogPercentage <= 23, "balrog distribution");

        uint32 leviathanPercentage = (leviathanCount * 1000) / totalBeasts;
        assertTrue(leviathanPercentage >= 4 && leviathanPercentage <= 23, "leviathan distribution");

        uint32 tarrasquePercentage = (tarrasqueCount * 1000) / totalBeasts;
        assertTrue(tarrasquePercentage >= 4 && tarrasquePercentage <= 23, "tarrasque distribution");

        uint32 titanPercentage = (titanCount * 1000) / totalBeasts;
        assertTrue(titanPercentage >= 4 && titanPercentage <= 23, "titan distribution");

        uint32 nephilimPercentage = (nephilimCount * 1000) / totalBeasts;
        assertTrue(nephilimPercentage >= 4 && nephilimPercentage <= 23, "nephilim distribution");

        uint32 behemothPercentage = (behemothCount * 1000) / totalBeasts;
        assertTrue(behemothPercentage >= 4 && behemothPercentage <= 23, "behemoth distribution");

        uint32 hydraPercentage = (hydraCount * 1000) / totalBeasts;
        assertTrue(hydraPercentage >= 4 && hydraPercentage <= 23, "hydra distribution");

        uint32 juggernautPercentage = (juggernautCount * 1000) / totalBeasts;
        assertTrue(juggernautPercentage >= 4 && juggernautPercentage <= 23, "juggernaut distribution");

        uint32 oniPercentage = (oniCount * 1000) / totalBeasts;
        assertTrue(oniPercentage >= 4 && oniPercentage <= 23, "oni distribution");

        uint32 jotunnPercentage = (jotunnCount * 1000) / totalBeasts;
        assertTrue(jotunnPercentage >= 4 && jotunnPercentage <= 23, "jotunn distribution");

        uint32 ettinPercentage = (ettinCount * 1000) / totalBeasts;
        assertTrue(ettinPercentage >= 4 && ettinPercentage <= 23, "ettin distribution");

        uint32 cyclopsPercentage = (cyclopsCount * 1000) / totalBeasts;
        assertTrue(cyclopsPercentage >= 4 && cyclopsPercentage <= 23, "cyclops distribution");

        uint32 giantPercentage = (giantCount * 1000) / totalBeasts;
        assertTrue(giantPercentage >= 4 && giantPercentage <= 23, "giant distribution");

        uint32 nemeanLionPercentage = (nemeanLionCount * 1000) / totalBeasts;
        assertTrue(nemeanLionPercentage >= 4 && nemeanLionPercentage <= 23, "nemean lion distribution");

        uint32 berserkerPercentage = (berserkerCount * 1000) / totalBeasts;
        assertTrue(berserkerPercentage >= 4 && berserkerPercentage <= 23, "berserker distribution");

        uint32 yetiPercentage = (yetiCount * 1000) / totalBeasts;
        assertTrue(yetiPercentage >= 4 && yetiPercentage <= 23, "yeti distribution");

        uint32 golemPercentage = (golemCount * 1000) / totalBeasts;
        assertTrue(golemPercentage >= 4 && golemPercentage <= 23, "golem distribution");

        uint32 entPercentage = (entCount * 1000) / totalBeasts;
        assertTrue(entPercentage >= 4 && entPercentage <= 23, "ent distribution");

        uint32 trollPercentage = (trollCount * 1000) / totalBeasts;
        assertTrue(trollPercentage >= 4 && trollPercentage <= 23, "troll distribution");

        uint32 bigfootPercentage = (bigfootCount * 1000) / totalBeasts;
        assertTrue(bigfootPercentage >= 4 && bigfootPercentage <= 23, "bigfoot distribution");

        uint32 ogrePercentage = (ogreCount * 1000) / totalBeasts;
        assertTrue(ogrePercentage >= 4 && ogrePercentage <= 23, "ogre distribution");

        uint32 orcPercentage = (orcCount * 1000) / totalBeasts;
        assertTrue(orcPercentage >= 4 && orcPercentage <= 23, "orc distribution");

        uint32 skeletonPercentage = (skeletonCount * 1000) / totalBeasts;
        assertTrue(skeletonPercentage >= 4 && skeletonPercentage <= 23, "skeleton distribution");
    }

    function test_get_beast_distribution_fixed_xp() public pure {
        uint32 warlockCount = 0;
        uint32 typhonCount = 0;
        uint32 jiangshiCount = 0;
        uint32 anansiCount = 0;
        uint32 basiliskCount = 0;
        uint32 gorgonCount = 0;
        uint32 kitsuneCount = 0;
        uint32 lichCount = 0;
        uint32 chimeraCount = 0;
        uint32 wendigoCount = 0;
        uint32 raksasaCount = 0;
        uint32 werewolfCount = 0;
        uint32 bansheeCount = 0;
        uint32 draugrCount = 0;
        uint32 vampireCount = 0;
        uint32 goblinCount = 0;
        uint32 ghoulCount = 0;
        uint32 wraithCount = 0;
        uint32 spriteCount = 0;
        uint32 kappaCount = 0;
        uint32 fairyCount = 0;
        uint32 leprechaunCount = 0;
        uint32 kelpieCount = 0;
        uint32 pixieCount = 0;
        uint32 gnomeCount = 0;
        uint32 griffinCount = 0;
        uint32 manticoreCount = 0;
        uint32 phoenixCount = 0;
        uint32 dragonCount = 0;
        uint32 minotaurCount = 0;
        uint32 qilinCount = 0;
        uint32 ammitCount = 0;
        uint32 nueCount = 0;
        uint32 skinwalkerCount = 0;
        uint32 chupacabraCount = 0;
        uint32 weretigerCount = 0;
        uint32 wyvernCount = 0;
        uint32 rocCount = 0;
        uint32 harpyCount = 0;
        uint32 pegasusCount = 0;
        uint32 hippogriffCount = 0;
        uint32 fenrirCount = 0;
        uint32 jaguarCount = 0;
        uint32 satoriCount = 0;
        uint32 direwolfCount = 0;
        uint32 bearCount = 0;
        uint32 wolfCount = 0;
        uint32 mantisCount = 0;
        uint32 spiderCount = 0;
        uint32 ratCount = 0;
        uint32 krakenCount = 0;
        uint32 colossusCount = 0;
        uint32 balrogCount = 0;
        uint32 leviathanCount = 0;
        uint32 tarrasqueCount = 0;
        uint32 titanCount = 0;
        uint32 nephilimCount = 0;
        uint32 behemothCount = 0;
        uint32 hydraCount = 0;
        uint32 juggernautCount = 0;
        uint32 oniCount = 0;
        uint32 jotunnCount = 0;
        uint32 ettinCount = 0;
        uint32 cyclopsCount = 0;
        uint32 giantCount = 0;
        uint32 nemeanLionCount = 0;
        uint32 berserkerCount = 0;
        uint32 yetiCount = 0;
        uint32 golemCount = 0;
        uint32 entCount = 0;
        uint32 trollCount = 0;
        uint32 bigfootCount = 0;
        uint32 ogreCount = 0;
        uint32 orcCount = 0;
        uint32 skeletonCount = 0;

        uint32 totalBeasts = 0;
        uint64 levelSeed = 1;

        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.xp = 200;

        while (levelSeed < 5000) {
            (
                uint32 beastSeed,
                ,
                uint16 beastHealthRnd,
                uint16 beastLevelRnd,
                uint8 beastSpecial1Rnd,
                uint8 beastSpecial2Rnd,
                ,
                uint8 exploreRnd
            ) = AdventurerLib.getRandomness(adventurer.xp, levelSeed);

            Types.ExploreResult exploreResult = AdventurerLib.getRandomExplore(exploreRnd);

            if (exploreResult == Types.ExploreResult.Beast) {
                totalBeasts++;
                Types.Beast memory beast = AdventurerLib.getBeast(
                    AdventurerLib.getLevel(adventurer),
                    adventurer.equipment.weapon.id,
                    beastSeed,
                    beastHealthRnd,
                    beastLevelRnd,
                    beastSpecial1Rnd,
                    beastSpecial2Rnd
                );

                if (beast.id == BeastId.Warlock) warlockCount++;
                else if (beast.id == BeastId.Typhon) typhonCount++;
                else if (beast.id == BeastId.Jiangshi) jiangshiCount++;
                else if (beast.id == BeastId.Anansi) anansiCount++;
                else if (beast.id == BeastId.Basilisk) basiliskCount++;
                else if (beast.id == BeastId.Gorgon) gorgonCount++;
                else if (beast.id == BeastId.Kitsune) kitsuneCount++;
                else if (beast.id == BeastId.Lich) lichCount++;
                else if (beast.id == BeastId.Chimera) chimeraCount++;
                else if (beast.id == BeastId.Wendigo) wendigoCount++;
                else if (beast.id == BeastId.Rakshasa) raksasaCount++;
                else if (beast.id == BeastId.Werewolf) werewolfCount++;
                else if (beast.id == BeastId.Banshee) bansheeCount++;
                else if (beast.id == BeastId.Draugr) draugrCount++;
                else if (beast.id == BeastId.Vampire) vampireCount++;
                else if (beast.id == BeastId.Goblin) goblinCount++;
                else if (beast.id == BeastId.Ghoul) ghoulCount++;
                else if (beast.id == BeastId.Wraith) wraithCount++;
                else if (beast.id == BeastId.Sprite) spriteCount++;
                else if (beast.id == BeastId.Kappa) kappaCount++;
                else if (beast.id == BeastId.Fairy) fairyCount++;
                else if (beast.id == BeastId.Leprechaun) leprechaunCount++;
                else if (beast.id == BeastId.Kelpie) kelpieCount++;
                else if (beast.id == BeastId.Pixie) pixieCount++;
                else if (beast.id == BeastId.Gnome) gnomeCount++;
                else if (beast.id == BeastId.Griffin) griffinCount++;
                else if (beast.id == BeastId.Manticore) manticoreCount++;
                else if (beast.id == BeastId.Phoenix) phoenixCount++;
                else if (beast.id == BeastId.Dragon) dragonCount++;
                else if (beast.id == BeastId.Minotaur) minotaurCount++;
                else if (beast.id == BeastId.Qilin) qilinCount++;
                else if (beast.id == BeastId.Ammit) ammitCount++;
                else if (beast.id == BeastId.Nue) nueCount++;
                else if (beast.id == BeastId.Skinwalker) skinwalkerCount++;
                else if (beast.id == BeastId.Chupacabra) chupacabraCount++;
                else if (beast.id == BeastId.Weretiger) weretigerCount++;
                else if (beast.id == BeastId.Wyvern) wyvernCount++;
                else if (beast.id == BeastId.Roc) rocCount++;
                else if (beast.id == BeastId.Harpy) harpyCount++;
                else if (beast.id == BeastId.Pegasus) pegasusCount++;
                else if (beast.id == BeastId.Hippogriff) hippogriffCount++;
                else if (beast.id == BeastId.Fenrir) fenrirCount++;
                else if (beast.id == BeastId.Jaguar) jaguarCount++;
                else if (beast.id == BeastId.Satori) satoriCount++;
                else if (beast.id == BeastId.DireWolf) direwolfCount++;
                else if (beast.id == BeastId.Bear) bearCount++;
                else if (beast.id == BeastId.Wolf) wolfCount++;
                else if (beast.id == BeastId.Mantis) mantisCount++;
                else if (beast.id == BeastId.Spider) spiderCount++;
                else if (beast.id == BeastId.Rat) ratCount++;
                else if (beast.id == BeastId.Kraken) krakenCount++;
                else if (beast.id == BeastId.Colossus) colossusCount++;
                else if (beast.id == BeastId.Balrog) balrogCount++;
                else if (beast.id == BeastId.Leviathan) leviathanCount++;
                else if (beast.id == BeastId.Tarrasque) tarrasqueCount++;
                else if (beast.id == BeastId.Titan) titanCount++;
                else if (beast.id == BeastId.Nephilim) nephilimCount++;
                else if (beast.id == BeastId.Behemoth) behemothCount++;
                else if (beast.id == BeastId.Hydra) hydraCount++;
                else if (beast.id == BeastId.Juggernaut) juggernautCount++;
                else if (beast.id == BeastId.Oni) oniCount++;
                else if (beast.id == BeastId.Jotunn) jotunnCount++;
                else if (beast.id == BeastId.Ettin) ettinCount++;
                else if (beast.id == BeastId.Cyclops) cyclopsCount++;
                else if (beast.id == BeastId.Giant) giantCount++;
                else if (beast.id == BeastId.NemeanLion) nemeanLionCount++;
                else if (beast.id == BeastId.Berserker) berserkerCount++;
                else if (beast.id == BeastId.Yeti) yetiCount++;
                else if (beast.id == BeastId.Golem) golemCount++;
                else if (beast.id == BeastId.Ent) entCount++;
                else if (beast.id == BeastId.Troll) trollCount++;
                else if (beast.id == BeastId.Bigfoot) bigfootCount++;
                else if (beast.id == BeastId.Ogre) ogreCount++;
                else if (beast.id == BeastId.Orc) orcCount++;
                else if (beast.id == BeastId.Skeleton) skeletonCount++;
            }

            levelSeed++;
        }

        // Assert beasts distributions are reasonably uniform
        uint32 warlockPercentage = (warlockCount * 1000) / totalBeasts;
        assertTrue(warlockPercentage >= 4 && warlockPercentage <= 23, "warlock distribution");

        uint32 typhonPercentage = (typhonCount * 1000) / totalBeasts;
        assertTrue(typhonPercentage >= 4 && typhonPercentage <= 23, "typhon distribution");

        uint32 jiangshiPercentage = (jiangshiCount * 1000) / totalBeasts;
        assertTrue(jiangshiPercentage >= 4 && jiangshiPercentage <= 23, "jiangshi distribution");

        uint32 anansiPercentage = (anansiCount * 1000) / totalBeasts;
        assertTrue(anansiPercentage >= 4 && anansiPercentage <= 23, "anansi distribution");

        uint32 basiliskPercentage = (basiliskCount * 1000) / totalBeasts;
        assertTrue(basiliskPercentage >= 4 && basiliskPercentage <= 23, "basilisk distribution");

        uint32 gorgonPercentage = (gorgonCount * 1000) / totalBeasts;
        assertTrue(gorgonPercentage >= 4 && gorgonPercentage <= 23, "gorgon distribution");

        uint32 kitsunePercentage = (kitsuneCount * 1000) / totalBeasts;
        assertTrue(kitsunePercentage >= 4 && kitsunePercentage <= 23, "kitsune distribution");

        uint32 lichPercentage = (lichCount * 1000) / totalBeasts;
        assertTrue(lichPercentage >= 4 && lichPercentage <= 23, "lich distribution");

        uint32 chimeraPercentage = (chimeraCount * 1000) / totalBeasts;
        assertTrue(chimeraPercentage >= 4 && chimeraPercentage <= 23, "chimera distribution");

        uint32 wendigoPercentage = (wendigoCount * 1000) / totalBeasts;
        assertTrue(wendigoPercentage >= 4 && wendigoPercentage <= 23, "wendigo distribution");

        uint32 raksasaPercentage = (raksasaCount * 1000) / totalBeasts;
        assertTrue(raksasaPercentage >= 4 && raksasaPercentage <= 23, "raksasa distribution");

        uint32 werewolfPercentage = (werewolfCount * 1000) / totalBeasts;
        assertTrue(werewolfPercentage >= 4 && werewolfPercentage <= 23, "werewolf distribution");

        uint32 bansheePercentage = (bansheeCount * 1000) / totalBeasts;
        assertTrue(bansheePercentage >= 4 && bansheePercentage <= 23, "banshee distribution");

        uint32 draugrPercentage = (draugrCount * 1000) / totalBeasts;
        assertTrue(draugrPercentage >= 4 && draugrPercentage <= 23, "draugr distribution");

        uint32 vampirePercentage = (vampireCount * 1000) / totalBeasts;
        assertTrue(vampirePercentage >= 4 && vampirePercentage <= 23, "vampire distribution");

        uint32 goblinPercentage = (goblinCount * 1000) / totalBeasts;
        assertTrue(goblinPercentage >= 4 && goblinPercentage <= 23, "goblin distribution");

        uint32 ghoulPercentage = (ghoulCount * 1000) / totalBeasts;
        assertTrue(ghoulPercentage >= 4 && ghoulPercentage <= 23, "ghoul distribution");

        uint32 wraithPercentage = (wraithCount * 1000) / totalBeasts;
        assertTrue(wraithPercentage >= 4 && wraithPercentage <= 23, "wraith distribution");

        uint32 spritePercentage = (spriteCount * 1000) / totalBeasts;
        assertTrue(spritePercentage >= 4 && spritePercentage <= 23, "sprite distribution");

        uint32 kappaPercentage = (kappaCount * 1000) / totalBeasts;
        assertTrue(kappaPercentage >= 4 && kappaPercentage <= 23, "kappa distribution");

        uint32 fairyPercentage = (fairyCount * 1000) / totalBeasts;
        assertTrue(fairyPercentage >= 4 && fairyPercentage <= 23, "fairy distribution");

        uint32 leprechaunPercentage = (leprechaunCount * 1000) / totalBeasts;
        assertTrue(leprechaunPercentage >= 4 && leprechaunPercentage <= 23, "leprechaun distribution");

        uint32 kelpiePercentage = (kelpieCount * 1000) / totalBeasts;
        assertTrue(kelpiePercentage >= 4 && kelpiePercentage <= 23, "kelpie distribution");

        uint32 pixiePercentage = (pixieCount * 1000) / totalBeasts;
        assertTrue(pixiePercentage >= 4 && pixiePercentage <= 23, "pixie distribution");

        uint32 gnomePercentage = (gnomeCount * 1000) / totalBeasts;
        assertTrue(gnomePercentage >= 4 && gnomePercentage <= 23, "gnome distribution");

        uint32 griffinPercentage = (griffinCount * 1000) / totalBeasts;
        assertTrue(griffinPercentage >= 4 && griffinPercentage <= 23, "griffin distribution");

        uint32 manticorePercentage = (manticoreCount * 1000) / totalBeasts;
        assertTrue(manticorePercentage >= 4 && manticorePercentage <= 23, "manticore distribution");

        uint32 phoenixPercentage = (phoenixCount * 1000) / totalBeasts;
        assertTrue(phoenixPercentage >= 4 && phoenixPercentage <= 23, "phoenix distribution");

        uint32 dragonPercentage = (dragonCount * 1000) / totalBeasts;
        assertTrue(dragonPercentage >= 4 && dragonPercentage <= 23, "dragon distribution");

        uint32 minotaurPercentage = (minotaurCount * 1000) / totalBeasts;
        assertTrue(minotaurPercentage >= 4 && minotaurPercentage <= 23, "minotaur distribution");

        uint32 qilinPercentage = (qilinCount * 1000) / totalBeasts;
        assertTrue(qilinPercentage >= 4 && qilinPercentage <= 23, "qilin distribution");

        uint32 ammitPercentage = (ammitCount * 1000) / totalBeasts;
        assertTrue(ammitPercentage >= 4 && ammitPercentage <= 23, "ammit distribution");

        uint32 nuePercentage = (nueCount * 1000) / totalBeasts;
        assertTrue(nuePercentage >= 4 && nuePercentage <= 23, "nue distribution");

        uint32 skinwalkerPercentage = (skinwalkerCount * 1000) / totalBeasts;
        assertTrue(skinwalkerPercentage >= 4 && skinwalkerPercentage <= 23, "skinwalker distribution");

        uint32 chupacabraPercentage = (chupacabraCount * 1000) / totalBeasts;
        assertTrue(chupacabraPercentage >= 4 && chupacabraPercentage <= 23, "chupacabra distribution");

        uint32 weretigerPercentage = (weretigerCount * 1000) / totalBeasts;
        assertTrue(weretigerPercentage >= 4 && weretigerPercentage <= 23, "weretiger distribution");

        uint32 wyvernPercentage = (wyvernCount * 1000) / totalBeasts;
        assertTrue(wyvernPercentage >= 4 && wyvernPercentage <= 23, "wyvern distribution");

        uint32 rocPercentage = (rocCount * 1000) / totalBeasts;
        assertTrue(rocPercentage >= 4 && rocPercentage <= 23, "roc distribution");

        uint32 harpyPercentage = (harpyCount * 1000) / totalBeasts;
        assertTrue(harpyPercentage >= 4 && harpyPercentage <= 23, "harpy distribution");

        uint32 pegasusPercentage = (pegasusCount * 1000) / totalBeasts;
        assertTrue(pegasusPercentage >= 4 && pegasusPercentage <= 23, "pegasus distribution");

        uint32 hippogriffPercentage = (hippogriffCount * 1000) / totalBeasts;
        assertTrue(hippogriffPercentage >= 4 && hippogriffPercentage <= 23, "hippogriff distribution");

        uint32 fenrirPercentage = (fenrirCount * 1000) / totalBeasts;
        assertTrue(fenrirPercentage >= 4 && fenrirPercentage <= 23, "fenrir distribution");

        uint32 jaguarPercentage = (jaguarCount * 1000) / totalBeasts;
        assertTrue(jaguarPercentage >= 4 && jaguarPercentage <= 23, "jaguar distribution");

        uint32 satoriPercentage = (satoriCount * 1000) / totalBeasts;
        assertTrue(satoriPercentage >= 4 && satoriPercentage <= 23, "satori distribution");

        uint32 direwolfPercentage = (direwolfCount * 1000) / totalBeasts;
        assertTrue(direwolfPercentage >= 4 && direwolfPercentage <= 23, "direwolf distribution");

        uint32 bearPercentage = (bearCount * 1000) / totalBeasts;
        assertTrue(bearPercentage >= 4 && bearPercentage <= 23, "bear distribution");

        uint32 wolfPercentage = (wolfCount * 1000) / totalBeasts;
        assertTrue(wolfPercentage >= 4 && wolfPercentage <= 23, "wolf distribution");

        uint32 mantisPercentage = (mantisCount * 1000) / totalBeasts;
        assertTrue(mantisPercentage >= 4 && mantisPercentage <= 23, "mantis distribution");

        uint32 spiderPercentage = (spiderCount * 1000) / totalBeasts;
        assertTrue(spiderPercentage >= 4 && spiderPercentage <= 23, "spider distribution");

        uint32 ratPercentage = (ratCount * 1000) / totalBeasts;
        assertTrue(ratPercentage >= 4 && ratPercentage <= 23, "rat distribution");

        uint32 krakenPercentage = (krakenCount * 1000) / totalBeasts;
        assertTrue(krakenPercentage >= 4 && krakenPercentage <= 23, "kraken distribution");

        uint32 colossusPercentage = (colossusCount * 1000) / totalBeasts;
        assertTrue(colossusPercentage >= 4 && colossusPercentage <= 23, "colossus distribution");

        uint32 balrogPercentage = (balrogCount * 1000) / totalBeasts;
        assertTrue(balrogPercentage >= 4 && balrogPercentage <= 23, "balrog distribution");

        uint32 leviathanPercentage = (leviathanCount * 1000) / totalBeasts;
        assertTrue(leviathanPercentage >= 4 && leviathanPercentage <= 23, "leviathan distribution");

        uint32 tarrasquePercentage = (tarrasqueCount * 1000) / totalBeasts;
        assertTrue(tarrasquePercentage >= 4 && tarrasquePercentage <= 23, "tarrasque distribution");

        uint32 titanPercentage = (titanCount * 1000) / totalBeasts;
        assertTrue(titanPercentage >= 4 && titanPercentage <= 23, "titan distribution");

        uint32 nephilimPercentage = (nephilimCount * 1000) / totalBeasts;
        assertTrue(nephilimPercentage >= 4 && nephilimPercentage <= 23, "nephilim distribution");

        uint32 behemothPercentage = (behemothCount * 1000) / totalBeasts;
        assertTrue(behemothPercentage >= 4 && behemothPercentage <= 23, "behemoth distribution");

        uint32 hydraPercentage = (hydraCount * 1000) / totalBeasts;
        assertTrue(hydraPercentage >= 4 && hydraPercentage <= 23, "hydra distribution");

        uint32 juggernautPercentage = (juggernautCount * 1000) / totalBeasts;
        assertTrue(juggernautPercentage >= 4 && juggernautPercentage <= 23, "juggernaut distribution");

        uint32 oniPercentage = (oniCount * 1000) / totalBeasts;
        assertTrue(oniPercentage >= 4 && oniPercentage <= 23, "oni distribution");

        uint32 jotunnPercentage = (jotunnCount * 1000) / totalBeasts;
        assertTrue(jotunnPercentage >= 4 && jotunnPercentage <= 23, "jotunn distribution");

        uint32 ettinPercentage = (ettinCount * 1000) / totalBeasts;
        assertTrue(ettinPercentage >= 4 && ettinPercentage <= 23, "ettin distribution");

        uint32 cyclopsPercentage = (cyclopsCount * 1000) / totalBeasts;
        assertTrue(cyclopsPercentage >= 4 && cyclopsPercentage <= 23, "cyclops distribution");

        uint32 giantPercentage = (giantCount * 1000) / totalBeasts;
        assertTrue(giantPercentage >= 4 && giantPercentage <= 23, "giant distribution");

        uint32 nemeanLionPercentage = (nemeanLionCount * 1000) / totalBeasts;
        assertTrue(nemeanLionPercentage >= 4 && nemeanLionPercentage <= 23, "nemean_lion distribution");

        uint32 berserkerPercentage = (berserkerCount * 1000) / totalBeasts;
        assertTrue(berserkerPercentage >= 4 && berserkerPercentage <= 23, "berserker distribution");

        uint32 yetiPercentage = (yetiCount * 1000) / totalBeasts;
        assertTrue(yetiPercentage >= 4 && yetiPercentage <= 23, "yeti distribution");

        uint32 golemPercentage = (golemCount * 1000) / totalBeasts;
        assertTrue(golemPercentage >= 4 && golemPercentage <= 23, "golem distribution");

        uint32 entPercentage = (entCount * 1000) / totalBeasts;
        assertTrue(entPercentage >= 4 && entPercentage <= 23, "ent distribution");

        uint32 trollPercentage = (trollCount * 1000) / totalBeasts;
        assertTrue(trollPercentage >= 4 && trollPercentage <= 23, "troll distribution");

        uint32 bigfootPercentage = (bigfootCount * 1000) / totalBeasts;
        assertTrue(bigfootPercentage >= 4 && bigfootPercentage <= 23, "bigfoot distribution");

        uint32 ogrePercentage = (ogreCount * 1000) / totalBeasts;
        assertTrue(ogrePercentage >= 4 && ogrePercentage <= 23, "ogre distribution");

        uint32 orcPercentage = (orcCount * 1000) / totalBeasts;
        assertTrue(orcPercentage >= 4 && orcPercentage <= 23, "orc distribution");

        uint32 skeletonPercentage = (skeletonCount * 1000) / totalBeasts;
        assertTrue(skeletonPercentage >= 4 && skeletonPercentage <= 23, "skeleton distribution");
    }

    function test_charisma_adjusted_item_price() public pure {
        Types.Stats memory stats = StatsLib.newStats();

        // Zero case
        uint16 itemPrice = AdventurerLib.charismaAdjustedItemPrice(stats, 0);
        assertTrue(itemPrice == AdventurerConstants.MINIMUM_ITEM_PRICE, "Item should be min price");

        // Above minimum price, no charisma (base case)
        itemPrice = AdventurerLib.charismaAdjustedItemPrice(stats, 10);
        assertTrue(itemPrice == 10, "Price should not change");

        // Above minimum price, 1 charisma (base case)
        stats.charisma = 1;
        itemPrice = AdventurerLib.charismaAdjustedItemPrice(stats, 10);
        assertTrue(itemPrice == 10 - AdventurerConstants.CHARISMA_ITEM_DISCOUNT, "price should not change");

        // Underflow case
        stats.charisma = 31;
        itemPrice = AdventurerLib.charismaAdjustedItemPrice(stats, 15);
        assertTrue(itemPrice == AdventurerConstants.MINIMUM_ITEM_PRICE, "Price should be minimum");
    }

    function test_charisma_adjusted_potion_price() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Default case (no charisma discount)
        uint16 potionPrice = AdventurerLib.charismaAdjustedPotionPrice(adventurer);
        assertTrue(potionPrice == AdventurerConstants.BASE_POTION_PRICE, "Potion should be base price");

        // Advance adventurer to level 2 (potion cost should double)
        adventurer.xp = 4;
        potionPrice = AdventurerLib.charismaAdjustedPotionPrice(adventurer);
        assertTrue(potionPrice == AdventurerConstants.BASE_POTION_PRICE * 2, "Potion should cost double base");

        // Give adventurer 1 charisma (potion cost should go back to base price)
        adventurer.stats.charisma = 1;
        potionPrice = AdventurerLib.charismaAdjustedPotionPrice(adventurer);
        assertTrue(potionPrice == AdventurerConstants.BASE_POTION_PRICE, "Potion should be base price");

        // Give adventurer 2 charisma which would result in a 0 cost potion
        // But since potion cost cannot be 0, it should be minimum price
        adventurer.stats.charisma = 2;
        potionPrice = AdventurerLib.charismaAdjustedPotionPrice(adventurer);
        assertTrue(potionPrice == AdventurerConstants.MINIMUM_POTION_PRICE, "Potion should be minimum price");

        // Give adventurer 31 charisma which would result in an underflow
        adventurer.stats.charisma = 31;
        potionPrice = AdventurerLib.charismaAdjustedPotionPrice(adventurer);
        assertTrue(potionPrice == AdventurerConstants.MINIMUM_POTION_PRICE, "Potion should be minimum price");
    }

    function test_new_adventurer() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Assert starting values
        assertTrue(adventurer.health == AdventurerConstants.STARTING_HEALTH, "Wrong starting health");
        assertTrue(adventurer.gold == AdventurerConstants.STARTING_GOLD, "Wrong starting gold");
        assertTrue(adventurer.xp == 0, "Wrong starting XP");
    }

    function test_increase_health() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Test stock max health is 100
        AdventurerLib.increaseHealth(adventurer, 5);
        assertTrue(adventurer.health == 100, "Max health with 0 vitality is 100");

        // Increase max health via vitality boost
        adventurer.stats.vitality = 1;
        AdventurerLib.increaseHealth(adventurer, 5);
        assertTrue(adventurer.health == 105, "Health should be 105");

        // Verify max health is starting health + vitality boost
        AdventurerLib.increaseHealth(adventurer, 50);
        assertTrue(
            adventurer.health == AdventurerConstants.STARTING_HEALTH + AdventurerConstants.HEALTH_INCREASE_PER_VITALITY,
            "Max health error"
        );
    }

    function test_increase_gold() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Assert starting state
        assertTrue(adventurer.gold == AdventurerConstants.STARTING_GOLD, "Wrong adventurer starting gold");

        // Base case
        AdventurerLib.increaseGold(adventurer, 5);
        assertTrue(adventurer.gold == AdventurerConstants.STARTING_GOLD + 5, "Gold should be +5");

        // At max value case
        AdventurerLib.increaseGold(adventurer, AdventurerConstants.MAX_GOLD);
        assertTrue(adventurer.gold == AdventurerConstants.MAX_GOLD, "Gold should be max");
    }

    function test_decrease_health() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        uint16 startingHealth = adventurer.health;
        uint16 deductAmount = 5;

        // Base case
        AdventurerLib.decreaseHealth(adventurer, deductAmount);
        assertTrue(adventurer.health == startingHealth - deductAmount, "Wrong health");

        // Underflow case
        AdventurerLib.decreaseHealth(adventurer, 65535);
        assertTrue(adventurer.health == 0, "Health should be 0");
    }

    function test_deduct_gold() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        uint16 startingGold = adventurer.gold;
        uint16 deductAmount = 5;

        // Base case
        AdventurerLib.deductGold(adventurer, deductAmount);
        assertTrue(adventurer.gold == startingGold - deductAmount, "Wrong gold");

        // Test underflow
        AdventurerLib.deductGold(adventurer, 65535);
        assertTrue(adventurer.gold == 0, "Gold should be 0");
    }

    function test_increase_adventurer_xp() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Base case level increase
        (uint16 previousLevel, uint16 newLevel) = AdventurerLib.increaseAdventurerXp(adventurer, 4);
        assertTrue(adventurer.xp == 4, "XP should be 4");
        assertTrue(previousLevel == 1, "Previous level should be 1");
        assertTrue(newLevel == 2, "New level should be 2");

        // Base case no level increase
        (previousLevel, newLevel) = AdventurerLib.increaseAdventurerXp(adventurer, 1);
        assertTrue(adventurer.xp == 5, "XP should be 5");
        assertTrue(previousLevel == 2, "Previous level should be 2");
        assertTrue(newLevel == 2, "New level should still be 2");

        // Multi-level and exceed max XP case
        (previousLevel, newLevel) = AdventurerLib.increaseAdventurerXp(adventurer, AdventurerConstants.MAX_ADVENTURER_XP + 10);
        assertTrue(adventurer.xp == AdventurerConstants.MAX_ADVENTURER_XP, "XP should stop at max XP");
        assertTrue(previousLevel == 2, "Previous level should be 2");
        assertTrue(newLevel == 181, "New level should be max 181");
    }

    function test_increase_stat_upgrades_available() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        uint16 originalStatPoints = adventurer.statUpgradesAvailable;

        // Zero case
        AdventurerLib.increaseStatUpgradesAvailable(adventurer, 0);
        assertTrue(adventurer.statUpgradesAvailable == originalStatPoints, "Stat points should not change");

        // Base case - adding 1 stat point (no need to pack and unpack this test case)
        AdventurerLib.increaseStatUpgradesAvailable(adventurer, 1);
        assertTrue(adventurer.statUpgradesAvailable == 1 + originalStatPoints, "Stat points should be +1");

        // Max stat upgrade value case
        AdventurerLib.increaseStatUpgradesAvailable(adventurer, AdventurerConstants.MAX_STAT_UPGRADES_AVAILABLE);
        assertTrue(adventurer.statUpgradesAvailable == AdventurerConstants.MAX_STAT_UPGRADES_AVAILABLE, "Stat points should be max");
    }

    function test_get_equipped_items() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        Types.Item[] memory startingEquipment = AdventurerLib.getEquippedItems(adventurer);
        assertTrue(startingEquipment.length == 1, "Adventurer starts with 1 item");
        assertTrue(startingEquipment[0].id == ItemId.Wand, "Adventurer starts with Wand");

        // Equip chest armor
        Types.Item memory chest = Types.Item({id: ItemId.DivineRobe, xp: 1});
        adventurer.equipment.chest = chest;

        // Assert we now have two items equipped
        Types.Item[] memory equippedItems = AdventurerLib.getEquippedItems(adventurer);
        assertTrue(equippedItems.length == 2, "Should have 2 items equipped");
        assertTrue(equippedItems[0].id == ItemId.Wand, "Should have Wand equipped");
        assertTrue(equippedItems[1].id == ItemId.DivineRobe, "Should have Robe equipped");

        // Equip head armor
        Types.Item memory head = Types.Item({id: ItemId.Crown, xp: 1});
        adventurer.equipment.head = head;

        // Assert we now have three items equipped
        equippedItems = AdventurerLib.getEquippedItems(adventurer);
        assertTrue(equippedItems.length == 3, "Should have 3 items equipped");
        assertTrue(equippedItems[0].id == ItemId.Wand, "Should have Wand equipped");
        assertTrue(equippedItems[1].id == ItemId.DivineRobe, "Should have Robe equipped");
        assertTrue(equippedItems[2].id == ItemId.Crown, "Should have Crown equipped");

        // Equip waist armor
        Types.Item memory waist = Types.Item({id: ItemId.DemonhideBelt, xp: 1});
        adventurer.equipment.waist = waist;

        // Assert we now have four items equipped
        equippedItems = AdventurerLib.getEquippedItems(adventurer);
        assertTrue(equippedItems.length == 4, "Should have 4 items equipped");
        assertTrue(equippedItems[0].id == ItemId.Wand, "Should have Wand equipped");
        assertTrue(equippedItems[1].id == ItemId.DivineRobe, "Should have Robe equipped");
        assertTrue(equippedItems[2].id == ItemId.Crown, "Should have Crown equipped");
        assertTrue(equippedItems[3].id == ItemId.DemonhideBelt, "Should have Belt equipped");

        // Equip foot armor
        Types.Item memory foot = Types.Item({id: ItemId.LeatherBoots, xp: 1});
        adventurer.equipment.foot = foot;

        // Assert we now have five items equipped
        equippedItems = AdventurerLib.getEquippedItems(adventurer);
        assertTrue(equippedItems.length == 5, "Should have 5 items equipped");
        assertTrue(equippedItems[0].id == ItemId.Wand, "Should have Wand equipped");
        assertTrue(equippedItems[1].id == ItemId.DivineRobe, "Should have Robe equipped");
        assertTrue(equippedItems[2].id == ItemId.Crown, "Should have Crown equipped");
        assertTrue(equippedItems[3].id == ItemId.DemonhideBelt, "Should have Belt equipped");
        assertTrue(equippedItems[4].id == ItemId.LeatherBoots, "Should have Boots equipped");

        // Equip hand armor
        Types.Item memory hand = Types.Item({id: ItemId.LeatherGloves, xp: 1});
        adventurer.equipment.hand = hand;

        // Assert we now have six items equipped
        equippedItems = AdventurerLib.getEquippedItems(adventurer);
        assertTrue(equippedItems.length == 6, "Should have 6 items equipped");
        assertTrue(equippedItems[0].id == ItemId.Wand, "Should have Wand equipped");
        assertTrue(equippedItems[1].id == ItemId.DivineRobe, "Should have Robe equipped");
        assertTrue(equippedItems[2].id == ItemId.Crown, "Should have Crown equipped");
        assertTrue(equippedItems[3].id == ItemId.DemonhideBelt, "Should have Belt equipped");
        assertTrue(equippedItems[4].id == ItemId.LeatherBoots, "Should have Boots equipped");
        assertTrue(equippedItems[5].id == ItemId.LeatherGloves, "Should have Gloves equipped");

        // Equip necklace
        Types.Item memory neck = Types.Item({id: ItemId.Amulet, xp: 1});
        adventurer.equipment.neck = neck;

        // Assert we now have seven items equipped
        equippedItems = AdventurerLib.getEquippedItems(adventurer);
        assertTrue(equippedItems.length == 7, "Should have 7 items equipped");
        assertTrue(equippedItems[0].id == ItemId.Wand, "Should have Wand equipped");
        assertTrue(equippedItems[1].id == ItemId.DivineRobe, "Should have Robe equipped");
        assertTrue(equippedItems[2].id == ItemId.Crown, "Should have Crown equipped");
        assertTrue(equippedItems[3].id == ItemId.DemonhideBelt, "Should have Belt equipped");
        assertTrue(equippedItems[4].id == ItemId.LeatherBoots, "Should have Boots equipped");
        assertTrue(equippedItems[5].id == ItemId.LeatherGloves, "Should have Gloves equipped");
        assertTrue(equippedItems[6].id == ItemId.Amulet, "Should have Amulet equipped");

        // Equip ring
        Types.Item memory ring = Types.Item({id: ItemId.GoldRing, xp: 1});
        adventurer.equipment.ring = ring;

        // Assert we now have eight items equipped
        equippedItems = AdventurerLib.getEquippedItems(adventurer);
        assertTrue(equippedItems.length == 8, "Should have 8 items equipped");
        assertTrue(equippedItems[0].id == ItemId.Wand, "Should have Wand equipped");
        assertTrue(equippedItems[1].id == ItemId.DivineRobe, "Should have Robe equipped");
        assertTrue(equippedItems[2].id == ItemId.Crown, "Should have Crown equipped");
        assertTrue(equippedItems[3].id == ItemId.DemonhideBelt, "Should have Belt equipped");
        assertTrue(equippedItems[4].id == ItemId.LeatherBoots, "Should have Boots equipped");
        assertTrue(equippedItems[5].id == ItemId.LeatherGloves, "Should have Gloves equipped");
        assertTrue(equippedItems[6].id == ItemId.Amulet, "Should have Amulet equipped");
        assertTrue(equippedItems[7].id == ItemId.GoldRing, "Should have Ring equipped");

        // Equip a different weapon
        Types.Item memory weapon = Types.Item({id: ItemId.Katana, xp: 1});
        adventurer.equipment.weapon = weapon;

        // Assert we still have eight items equipped
        equippedItems = AdventurerLib.getEquippedItems(adventurer);
        assertTrue(equippedItems.length == 8, "Should have 8 items equipped");
        assertTrue(equippedItems[0].id == ItemId.Katana, "Should have Katana equipped");
        assertTrue(equippedItems[1].id == ItemId.DivineRobe, "Should have Robe equipped");
        assertTrue(equippedItems[2].id == ItemId.Crown, "Should have Crown equipped");
        assertTrue(equippedItems[3].id == ItemId.DemonhideBelt, "Should have Belt equipped");
        assertTrue(equippedItems[4].id == ItemId.LeatherBoots, "Should have Boots equipped");
        assertTrue(equippedItems[5].id == ItemId.LeatherGloves, "Should have Gloves equipped");
        assertTrue(equippedItems[6].id == ItemId.Amulet, "Should have Amulet equipped");
        assertTrue(equippedItems[7].id == ItemId.GoldRing, "Should have Ring equipped");
    }

    function test_set_beast_health() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Base case
        AdventurerLib.setBeastHealth(adventurer, 100);
        assertTrue(adventurer.beastHealth == 100, "Wrong beast health");

        // Overflow case
        AdventurerLib.setBeastHealth(adventurer, 65535);
        assertTrue(adventurer.beastHealth == BeastSettings.MAXIMUM_HEALTH, "Beast health should be max");
    }

    function test_deduct_beast_health() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Stage beast with 100 health
        AdventurerLib.setBeastHealth(adventurer, 100);

        // Deduct 5 (base case)
        AdventurerLib.deductBeastHealth(adventurer, 5);
        assertTrue(adventurer.beastHealth == 95, "Beast should have 95 HP");

        // Deduct 2^16 - 1 (overflow case)
        AdventurerLib.deductBeastHealth(adventurer, 65535);
        assertTrue(adventurer.beastHealth == 0, "Beast should have 0 HP");
    }

    function test_get_item_at_slot() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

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
        adventurer.equipment.equipWeapon(weapon);
        adventurer.equipment.equipChestArmor(chest);
        adventurer.equipment.equipHeadArmor(head);
        adventurer.equipment.equipWaistArmor(waist);
        adventurer.equipment.equipFootArmor(foot);
        adventurer.equipment.equipHandArmor(hand);
        adventurer.equipment.equipNecklace(neck);
        adventurer.equipment.equipRing(ring);

        // Verify getting item by slot returns correct items
        assertEq(
            adventurer.equipment.getItemAtSlot(Types.Slot.Weapon).id,
            weapon.id,
            "Wrong weapon"
        );
        assertEq(
            adventurer.equipment.getItemAtSlot(Types.Slot.Chest).id,
            chest.id,
            "Wrong chest armor"
        );
        assertEq(
            adventurer.equipment.getItemAtSlot(Types.Slot.Head).id,
            head.id,
            "Wrong head armor"
        );
        assertEq(
            adventurer.equipment.getItemAtSlot(Types.Slot.Waist).id,
            waist.id,
            "Wrong waist armor"
        );
        assertEq(
            adventurer.equipment.getItemAtSlot(Types.Slot.Foot).id,
            foot.id,
            "Wrong foot armor"
        );
        assertEq(
            adventurer.equipment.getItemAtSlot(Types.Slot.Hand).id,
            hand.id,
            "Wrong hand armor"
        );
        assertEq(
            adventurer.equipment.getItemAtSlot(Types.Slot.Neck).id,
            neck.id,
            "Wrong necklace"
        );
        assertEq(
            adventurer.equipment.getItemAtSlot(Types.Slot.Ring).id,
            ring.id,
            "Wrong ring"
        );
    }

    function test_is_slot_free() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Stage items
        Types.Item memory weapon = Types.Item({id: ItemId.Katana, xp: 1});
        Types.Item memory chest = Types.Item({id: ItemId.DivineRobe, xp: 1});
        Types.Item memory head = Types.Item({id: ItemId.Crown, xp: 1});
        Types.Item memory waist = Types.Item({id: ItemId.DemonhideBelt, xp: 1});
        Types.Item memory foot = Types.Item({id: ItemId.LeatherBoots, xp: 1});
        Types.Item memory hand = Types.Item({id: ItemId.LeatherGloves, xp: 1});
        Types.Item memory neck = Types.Item({id: ItemId.Amulet, xp: 1});
        Types.Item memory ring = Types.Item({id: ItemId.GoldRing, xp: 1});

        // Equip half the items, adventurer will have nothing equipped for the other slots
        adventurer.equipment.equipWeapon(weapon);
        adventurer.equipment.equipHeadArmor(head);
        adventurer.equipment.equipFootArmor(foot);
        adventurer.equipment.equipNecklace(neck);

        // Verify isSlotFree returns correct values
        assertEq(
            adventurer.equipment.isSlotFree(weapon),
            false,
            "Weapon slot should be occupied"
        );
        assertEq(
            adventurer.equipment.isSlotFree(chest),
            true,
            "Chest slot should be free"
        );
        assertEq(
            adventurer.equipment.isSlotFree(head),
            false,
            "Head slot should be occupied"
        );
        assertEq(
            adventurer.equipment.isSlotFree(waist),
            true,
            "Waist slot should be free"
        );
        assertEq(
            adventurer.equipment.isSlotFree(foot),
            false,
            "Foot slot should be occupied"
        );
        assertEq(
            adventurer.equipment.isSlotFree(hand),
            true,
            "Hand slot should be free"
        );
        assertEq(
            adventurer.equipment.isSlotFree(neck),
            false,
            "Neck slot should be occupied"
        );
        assertEq(
            adventurer.equipment.isSlotFree(ring),
            true,
            "Ring slot should be free"
        );
    }

    function test_get_level() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        assertEq(AdventurerLib.getLevel(adventurer), 1, "Level should be 1");

        adventurer.xp = 4;
        assertEq(AdventurerLib.getLevel(adventurer), 2, "Level should be 2");

        adventurer.xp = 9;
        assertEq(AdventurerLib.getLevel(adventurer), 3, "Level should be 3");

        adventurer.xp = 16;
        assertEq(AdventurerLib.getLevel(adventurer), 4, "Level should be 4");

        // Max XP available for packing (2^13 - 1)
        adventurer.xp = 8191;
        assertEq(AdventurerLib.getLevel(adventurer), 90, "Level should be 90");

        // Max u16 value
        adventurer.xp = 65535;
        assertEq(AdventurerLib.getLevel(adventurer), 255, "Level should be 255");
    }

    function test_charisma_health_discount_overflow() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Max charisma
        adventurer.stats.charisma = 255;
        uint16 discount = AdventurerLib.charismaAdjustedPotionPrice(adventurer);
        assertEq(discount, AdventurerConstants.MINIMUM_POTION_PRICE, "Discount should be minimum price");

        // Set charisma to 0
        adventurer.stats.charisma = 0;
        discount = AdventurerLib.charismaAdjustedPotionPrice(adventurer);
        assertEq(
            discount,
            uint16(AdventurerConstants.MINIMUM_POTION_PRICE) * AdventurerLib.getLevel(adventurer),
            "No charisma potion price"
        );
    }

    function test_charisma_item_discount_overflow() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        uint16 itemPrice = 15;

        // No charisma case
        adventurer.stats.charisma = 0;
        assertEq(
            AdventurerLib.charismaAdjustedItemPrice(adventurer.stats, itemPrice),
            15,
            "Should be no discount"
        );

        // Small discount case
        adventurer.stats.charisma = 1;
        assertEq(
            AdventurerLib.charismaAdjustedItemPrice(adventurer.stats, itemPrice),
            itemPrice - AdventurerConstants.CHARISMA_ITEM_DISCOUNT,
            "Wrong discounted price"
        );

        // Underflow case
        adventurer.stats.charisma = 255;
        assertEq(
            AdventurerLib.charismaAdjustedItemPrice(adventurer.stats, itemPrice),
            AdventurerConstants.MINIMUM_ITEM_PRICE,
            "Item should be minimum price"
        );
    }

    function test_increase_xp() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Increase adventurer XP by 4, should level up to 2
        AdventurerLib.increaseAdventurerXp(adventurer, 4);
        assertEq(AdventurerLib.getLevel(adventurer), 2, "Adventurer should be level 2");

        // Double level up without spending previous stat point
        AdventurerLib.increaseAdventurerXp(adventurer, 12);
        assertEq(AdventurerLib.getLevel(adventurer), 4, "Adventurer should be level 4");
    }

    function test_apply_suffix_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Apply suffix boost for 'of Power'
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Power);
        assertEq(adventurer.stats.strength, 3, "Strength should be 3");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");

        // Apply suffix boost for 'of Giant'
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Giant);
        assertEq(adventurer.stats.strength, 3, "Strength should be 3");
        assertEq(adventurer.stats.vitality, 3, "Vitality should be 3");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");

        // Apply suffix boost for 'of Perfection'
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Perfection);
        assertEq(adventurer.stats.strength, 4, "Strength should be 4");
        assertEq(adventurer.stats.vitality, 4, "Vitality should be 4");
        assertEq(adventurer.stats.dexterity, 1, "Dexterity should be 1");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");

        // Apply suffix boost for 'of Rage'
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Rage);
        assertEq(adventurer.stats.strength, 5, "Strength should be 5");
        assertEq(adventurer.stats.vitality, 4, "Vitality should be 4");
        assertEq(adventurer.stats.dexterity, 1, "Dexterity should be 1");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 1, "Wisdom should be 1");
        assertEq(adventurer.stats.charisma, 1, "Charisma should be 1");

        // Apply suffix boost for 'of Fury'
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Fury);
        assertEq(adventurer.stats.strength, 5, "Strength should be 5");
        assertEq(adventurer.stats.vitality, 5, "Vitality should be 5");
        assertEq(adventurer.stats.dexterity, 1, "Dexterity should be 1");
        assertEq(adventurer.stats.intelligence, 1, "Intelligence should be 1");
        assertEq(adventurer.stats.wisdom, 1, "Wisdom should be 1");
        assertEq(adventurer.stats.charisma, 2, "Charisma should be 2");
    }

    function test_remove_suffix_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.strength = 4;
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Power);
        assertEq(adventurer.stats.strength, 1, "Strength should be 1");
    }

    function test_apply_power_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Power);
        assertEq(adventurer.stats.strength, 3, "Strength should be 3");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_giant_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Giant);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 3, "Vitality should be 3");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_skill_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Skill);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 3, "Dexterity should be 3");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_perfection_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Perfection);
        assertEq(adventurer.stats.strength, 1, "Strength should be 1");
        assertEq(adventurer.stats.vitality, 1, "Vitality should be 1");
        assertEq(adventurer.stats.dexterity, 1, "Dexterity should be 1");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_brilliance_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Brilliance);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 3, "Intelligence should be 3");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_enlightenment_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Enlightenment);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 3, "Wisdom should be 3");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_protection_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Protection);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 2, "Vitality should be 2");
        assertEq(adventurer.stats.dexterity, 1, "Dexterity should be 1");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_anger_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Anger);
        assertEq(adventurer.stats.strength, 2, "Strength should be 2");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 1, "Dexterity should be 1");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_rage_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Rage);
        assertEq(adventurer.stats.strength, 1, "Strength should be 1");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 1, "Wisdom should be 1");
        assertEq(adventurer.stats.charisma, 1, "Charisma should be 1");
    }

    function test_apply_fury_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Fury);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 1, "Vitality should be 1");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 1, "Intelligence should be 1");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 1, "Charisma should be 1");
    }

    function test_apply_vitriol_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Vitriol);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 2, "Intelligence should be 2");
        assertEq(adventurer.stats.wisdom, 1, "Wisdom should be 1");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_fox_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_the_Fox);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 2, "Dexterity should be 2");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 1, "Charisma should be 1");
    }

    function test_apply_detection_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Detection);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 1, "Dexterity should be 1");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 2, "Wisdom should be 2");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_reflection_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Reflection);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 1, "Intelligence should be 1");
        assertEq(adventurer.stats.wisdom, 2, "Wisdom should be 2");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_twins_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_the_Twins);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 3, "Charisma should be 3");
    }

    function test_apply_and_remove_power_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Power);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Power);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_giant_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Giant);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Giant);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_titans_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Titans);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Titans);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_skill_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Skill);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Skill);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_perfection_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Perfection);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Perfection);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_brilliance_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Brilliance);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Brilliance);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_enlightenment_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Enlightenment);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Enlightenment);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_protection_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Protection);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Protection);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_anger_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Anger);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Anger);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_rage_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Rage);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Rage);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_fury_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Fury);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Fury);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_vitriol_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Vitriol);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Vitriol);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_fox_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_the_Fox);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_the_Fox);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_detection_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Detection);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Detection);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_reflection_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_Reflection);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_Reflection);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_and_remove_twins_boost() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        adventurer.stats.applySuffixBoost(ItemSuffix.of_the_Twins);
        adventurer.stats.removeSuffixBoost(ItemSuffix.of_the_Twins);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_get_and_apply_stats() public pure {
        Types.Adventurer memory adventurer = Types.Adventurer({
            health: 100,
            xp: 1,
            stats: Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 0,
            luck: 0
        }),
            gold: 40,
            equipment: Types.Equipment({
            weapon: Types.Item({id: ItemId.Wand, xp: 225}),
            chest: Types.Item({id: ItemId.DivineRobe, xp: 65535}),
            head: Types.Item({id: ItemId.DivineHood, xp: 225}),
            waist: Types.Item({id: ItemId.BrightsilkSash, xp: 225}),
            foot: Types.Item({id: ItemId.DivineSlippers, xp: 1000}),
            hand: Types.Item({id: ItemId.DivineGloves, xp: 224}),
            neck: Types.Item({id: ItemId.Amulet, xp: 1}),
            ring: Types.Item({id: ItemId.GoldRing, xp: 1})
        }),
            beastHealth: 20,
            statUpgradesAvailable: 0,
            battleActionCount: 0,
            mutated: false,
            awaitingItemSpecials: false
        });

        Types.Stats memory statBoosts = adventurer.equipment.getStatBoosts(1);
        assertEq(statBoosts.strength, 1, "Wrong strength");
        assertEq(statBoosts.vitality, 2, "Wrong vitality");
        assertEq(statBoosts.dexterity, 4, "Wrong dexterity");
        assertEq(statBoosts.intelligence, 2, "Wrong intelligence");
        assertEq(statBoosts.wisdom, 5, "Wrong wisdom");
        assertEq(statBoosts.charisma, 1, "Wrong charisma");
        assertEq(statBoosts.luck, 0, "Wrong luck");
    }

    function test_apply_stats() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        Types.Stats memory boostStats = Types.Stats({
            strength: 5, dexterity: 1, vitality: 5, intelligence: 1, wisdom: 1, charisma: 2, luck: 1
        });

        adventurer.stats.applyStats(boostStats);
        assertEq(adventurer.stats.strength, 5, "Strength should be 5");
        assertEq(adventurer.stats.dexterity, 1, "Dexterity should be 1");
        assertEq(adventurer.stats.vitality, 5, "Vitality should be 5");
        assertEq(adventurer.stats.intelligence, 1, "Intelligence should be 1");
        assertEq(adventurer.stats.wisdom, 1, "Wisdom should be 1");
        assertEq(adventurer.stats.charisma, 2, "Charisma should be 2");
    }

    function test_apply_stats_zero() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        Types.Stats memory boostStats = Types.Stats({
            strength: 0, dexterity: 0, vitality: 0, intelligence: 0, wisdom: 0, charisma: 0, luck: 0
        });

        adventurer.stats.applyStats(boostStats);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_apply_stats_max() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        Types.Stats memory boostStats = Types.Stats({
            strength: 255, dexterity: 255, vitality: 255, intelligence: 255, wisdom: 255, charisma: 255, luck: 255
        });

        adventurer.stats.applyStats(boostStats);
        assertEq(adventurer.stats.strength, 255, "Strength should be max");
        assertEq(adventurer.stats.dexterity, 255, "Dexterity should be max");
        assertEq(adventurer.stats.vitality, 255, "Vitality should be max");
        assertEq(adventurer.stats.intelligence, 255, "Intelligence should be max");
        assertEq(adventurer.stats.wisdom, 255, "Wisdom should be max");
        assertEq(adventurer.stats.charisma, 255, "Charisma should be max");
    }

    function test_remove_stats() public pure {
        Types.Adventurer memory adventurer = Types.Adventurer({
            health: 100,
            xp: 1,
            stats: Types.Stats({
            strength: 5,
            dexterity: 4,
            vitality: 3,
            intelligence: 2,
            wisdom: 1,
            charisma: 0,
            luck: 0
        }),
            gold: 40,
            equipment: Types.Equipment({
            weapon: Types.Item({id: 1, xp: 225}),
            chest: Types.Item({id: 2, xp: 65535}),
            head: Types.Item({id: 3, xp: 225}),
            waist: Types.Item({id: 4, xp: 225}),
            foot: Types.Item({id: 5, xp: 1000}),
            hand: Types.Item({id: 6, xp: 224}),
            neck: Types.Item({id: 7, xp: 1}),
            ring: Types.Item({id: 8, xp: 1})
        }),
            beastHealth: 20,
            statUpgradesAvailable: 0,
            battleActionCount: 0,
            mutated: false,
            awaitingItemSpecials: false
        });

        Types.Stats memory boostStats = Types.Stats({
            strength: 5, dexterity: 4, vitality: 3, intelligence: 2, wisdom: 1, charisma: 0, luck: 1
        });

        adventurer.stats.removeStats(boostStats);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_remove_stats_zero() public pure {
        Types.Adventurer memory adventurer = Types.Adventurer({
            health: 100,
            xp: 1,
            stats: Types.Stats({
            strength: 5,
            dexterity: 4,
            vitality: 3,
            intelligence: 2,
            wisdom: 1,
            charisma: 0,
            luck: 0
        }),
            gold: 40,
            equipment: Types.Equipment({
            weapon: Types.Item({id: 1, xp: 225}),
            chest: Types.Item({id: 2, xp: 65535}),
            head: Types.Item({id: 3, xp: 225}),
            waist: Types.Item({id: 4, xp: 225}),
            foot: Types.Item({id: 5, xp: 1000}),
            hand: Types.Item({id: 6, xp: 224}),
            neck: Types.Item({id: 7, xp: 1}),
            ring: Types.Item({id: 8, xp: 1})
        }),
            beastHealth: 20,
            statUpgradesAvailable: 0,
            battleActionCount: 0,
            mutated: false,
            awaitingItemSpecials: false
        });

        Types.Stats memory boostStats = Types.Stats({
            strength: 0, dexterity: 0, vitality: 0, intelligence: 0, wisdom: 0, charisma: 0, luck: 0
        });

        adventurer.stats.removeStats(boostStats);
        assertEq(adventurer.stats.strength, 5, "Strength should be 5");
        assertEq(adventurer.stats.dexterity, 4, "Dexterity should be 4");
        assertEq(adventurer.stats.vitality, 3, "Vitality should be 3");
        assertEq(adventurer.stats.intelligence, 2, "Intelligence should be 2");
        assertEq(adventurer.stats.wisdom, 1, "Wisdom should be 1");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_remove_stats_max() public pure {
        Types.Adventurer memory adventurer = Types.Adventurer({
            health: 100,
            xp: 1,
            stats: Types.Stats({
            strength: 255,
            dexterity: 255,
            vitality: 255,
            intelligence: 255,
            wisdom: 255,
            charisma: 255,
            luck: 0
        }),
            gold: 40,
            equipment: Types.Equipment({
            weapon: Types.Item({id: 1, xp: 225}),
            chest: Types.Item({id: 2, xp: 65535}),
            head: Types.Item({id: 3, xp: 225}),
            waist: Types.Item({id: 4, xp: 225}),
            foot: Types.Item({id: 5, xp: 1000}),
            hand: Types.Item({id: 6, xp: 224}),
            neck: Types.Item({id: 7, xp: 1}),
            ring: Types.Item({id: 8, xp: 1})
        }),
            beastHealth: 20,
            statUpgradesAvailable: 0,
            battleActionCount: 0,
            mutated: false,
            awaitingItemSpecials: false
        });

        Types.Stats memory boostStats = Types.Stats({
            strength: 255, dexterity: 255, vitality: 255, intelligence: 255, wisdom: 255, charisma: 255, luck: 255
        });

        adventurer.stats.removeStats(boostStats);
        assertEq(adventurer.stats.strength, 0, "Strength should be 0");
        assertEq(adventurer.stats.dexterity, 0, "Dexterity should be 0");
        assertEq(adventurer.stats.vitality, 0, "Vitality should be 0");
        assertEq(adventurer.stats.intelligence, 0, "Intelligence should be 0");
        assertEq(adventurer.stats.wisdom, 0, "Wisdom should be 0");
        assertEq(adventurer.stats.charisma, 0, "Charisma should be 0");
    }

    function test_get_discovery() public pure {
        uint8 adventurerLevel = 1;
        uint8 discoveryRnd = 1;
        uint8 discoveryAmountRnd1 = 2;
        uint8 discoveryAmountRnd2 = 3;

        // discover gold
        (Types.DiscoveryType discoveryType, uint16 amount, uint8 loot) = AdventurerLib.getDiscovery(
            adventurerLevel, discoveryRnd, discoveryAmountRnd1, discoveryAmountRnd2
        );
        assertTrue(discoveryType == Types.DiscoveryType.Gold, "Should have found gold");
        assertEq(amount, 1, "Should have found 1 gold");

        // discover health
        discoveryRnd = 140;
        (discoveryType, amount, loot) = AdventurerLib.getDiscovery(
            adventurerLevel, discoveryRnd, discoveryAmountRnd1, discoveryAmountRnd2
        );
        assertTrue(discoveryType == Types.DiscoveryType.Health, "Should have found health");
        assertEq(amount, 2, "Should have found 2 health");

        // discover non-rare loot (low RNG)
        discoveryRnd = 255;
        (discoveryType, amount, loot) = AdventurerLib.getDiscovery(
            adventurerLevel, discoveryRnd, discoveryAmountRnd1, discoveryAmountRnd2
        );
        if (discoveryType == Types.DiscoveryType.Loot) {
            uint8[] memory t5Items = ItemUtils.getT5Items();
            bool found = false;
            for (uint256 index = 0; index < t5Items.length; index++) {
                if (loot == t5Items[index]) {
                    found = true;
                    break;
                }
            }
            assertTrue(found, "Should have found T5 loot");
        } else {
            revert("Should have found T5 loot");
        }

        // increase discoveryAmountRnd1 above 50% of u8 range to get to next loot tier
        discoveryAmountRnd1 = 128;
        (discoveryType, amount, loot) = AdventurerLib.getDiscovery(
            adventurerLevel, discoveryRnd, discoveryAmountRnd1, discoveryAmountRnd2
        );
        if (discoveryType == Types.DiscoveryType.Loot) {
            uint8[] memory t4Items = ItemUtils.getT4Items();
            bool found = false;
            for (uint256 index = 0; index < t4Items.length; index++) {
                if (loot == t4Items[index]) {
                    found = true;
                    break;
                }
            }
            require(found, "Should have found T4 loot");
        } else {
            revert("Should have found T4 loot");
        }

        // increase discoveryAmountRnd1 above 80% of u8 range (255) to get to next loot tier
        discoveryAmountRnd1 = 204;
        (discoveryType, amount, loot) = AdventurerLib.getDiscovery(
            adventurerLevel, discoveryRnd, discoveryAmountRnd1, discoveryAmountRnd2
        );
        if (discoveryType == Types.DiscoveryType.Loot) {
            uint8[] memory t3Items = ItemUtils.getT3Items();
            bool found = false;
            for (uint256 index = 0; index < t3Items.length; index++) {
                if (loot == t3Items[index]) {
                    found = true;
                    break;
                }
            }
            require(found, "Should have found T3 loot");
        } else {
            revert("Should have found T3 loot");
        }

        // increase discoveryAmountRnd1 above 92% of u8 range (255) to get to next loot tier
        discoveryAmountRnd1 = 235;
        (discoveryType, amount, loot) = AdventurerLib.getDiscovery(
            adventurerLevel, discoveryRnd, discoveryAmountRnd1, discoveryAmountRnd2
        );
        if (discoveryType == Types.DiscoveryType.Loot) {
            uint8[] memory t2Items = ItemUtils.getT2Items();
            bool found = false;
            for (uint256 index = 0; index < t2Items.length; index++) {
                if (loot == t2Items[index]) {
                    found = true;
                    break;
                }
            }
            require(found, "Should have found T2 loot");
        } else {
            revert("Should have found T2 loot");
        }

        // increase discoveryAmountRnd1 above 98% of u8 range (255) to get to next loot tier
        discoveryAmountRnd1 = 250;
        (discoveryType, amount, loot) = AdventurerLib.getDiscovery(
            adventurerLevel, discoveryRnd, discoveryAmountRnd1, discoveryAmountRnd2
        );
        if (discoveryType == Types.DiscoveryType.Loot) {
            uint8[] memory t1Items = ItemUtils.getT1Items();
            bool found = false;
            for (uint256 index = 0; index < t1Items.length; index++) {
                if (loot == t1Items[index]) {
                    found = true;
                    break;
                }
            }
            require(found, "Should have found T1 loot");
        } else {
            revert("Should have found T1 loot");
        }
    }

    function test_calculate_luck() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Bag memory bag = BagLib.newBag();
        assertEq(AdventurerLib.calculateLuck(adventurer.equipment, bag), 2, "Start with 2 luck");

        // equip a greatness 1 necklace
        Types.Item memory neck = Types.Item({id: ItemId.Amulet, xp: 1});
        EquipmentLib.equipNecklace(adventurer.equipment, neck);
        assertEq(AdventurerLib.calculateLuck(adventurer.equipment, bag), 2, "Still 2 luck");

        // equip a greatness 1 ring
        Types.Item memory ring = Types.Item({id: ItemId.GoldRing, xp: 1});
        EquipmentLib.equipRing(adventurer.equipment, ring);
        assertEq(AdventurerLib.calculateLuck(adventurer.equipment, bag), 2, "Still 2 luck");

        // equip a greatness 19 silver ring
        Types.Item memory silverRing = Types.Item({id: ItemId.SilverRing, xp: 399});
        EquipmentLib.equipRing(adventurer.equipment, silverRing);
        assertEq(AdventurerLib.calculateLuck(adventurer.equipment, bag), 39, "Should be 39 luck");

        // increase silver ring to greatness 20 to unlock extra 20 luck
        adventurer.equipment.ring.xp = 400;
        assertEq(AdventurerLib.calculateLuck(adventurer.equipment, bag), 41, "Should be 41 luck");

        // overflow case
        adventurer.equipment.ring.xp = 65535;
        adventurer.equipment.neck.xp = 65535;
        uint256 luck = AdventurerLib.calculateLuck(adventurer.equipment, bag);
        assertEq(
            luck,
            (AdventurerConstants.ITEM_MAX_GREATNESS * 2) + AdventurerConstants.SILVER_RING_G20_LUCK_BONUS,
            "Should be 60 luck"
        );
    }

    function test_in_battle() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        assertEq(AdventurerLib.inBattle(adventurer), true, "New adventurer starts in battle");

        adventurer.beastHealth = 0;
        assertEq(AdventurerLib.inBattle(adventurer), false, "Adventurer not in battle");

        // overflow check
        adventurer.beastHealth = 65535;
        assertEq(AdventurerLib.inBattle(adventurer), true, "Adventurer in battle");
    }

    function test_is_ambushed() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // without any wisdom, should get ambushed by all entropy
        assertTrue(
            AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 1),
            "No wisdom should get ambushed"
        );
        assertTrue(
            AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 2),
            "No wisdom should get ambushed"
        );
        assertTrue(
            AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 3),
            "No wisdom should get ambushed"
        );
        assertTrue(
            AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 4),
            "No wisdom should get ambushed"
        );
        assertTrue(
            AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 5),
            "No wisdom should get ambushed"
        );

        // level 1 adventurer with 1 wisdom should never get ambushed
        adventurer.stats.wisdom = 1;
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 1),
            "Wise adventurer avoids ambush"
        );
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 2),
            "Wise adventurer avoids ambush"
        );
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 3),
            "Wise adventurer avoids ambush"
        );
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 4),
            "Wise adventurer avoids ambush"
        );
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 5),
            "Wise adventurer avoids ambush"
        );
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 6),
            "Wise adventurer avoids ambush"
        );

        // increase adventurer to level 2, now chance is 50%
        adventurer.xp = 4;

        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 1),
            "Should not be ambushed at 1"
        );
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 2),
            "Should not be ambushed at 2"
        );
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 3),
            "Should not be ambushed at 3"
        );
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 4),
            "Should not be ambushed at 4"
        );
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 5),
            "Should not be ambushed at 5"
        );
        assertTrue(
            !AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 127),
            "Should not be ambushed at 127"
        );

        // for the top half of the u8 range (128-255)
        assertTrue(
            AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 128),
            "Should be ambushed at 128"
        );
        assertTrue(
            AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 129),
            "Should be ambushed at 129"
        );
        assertTrue(
            AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 254),
            "Should be ambushed at 254"
        );
        assertTrue(
            AdventurerLib.isAmbushed(adventurer.getLevel(), adventurer.stats.wisdom, 255),
            "Should be ambushed at 255"
        );
    }

    function test_get_gold_discovery() public pure {
        uint8 adventurerLevel = 1;
        uint8 entropy = 0;
        uint16 goldDiscovery = AdventurerLib.getGoldDiscovery(adventurerLevel, entropy);
        assertEq(goldDiscovery, 1, "Gold discovery should be 1");
    }

    function test_get_health_discovery() public pure {
        uint8 adventurerLevel = 1;
        uint8 entropy = 0;
        uint16 healthDiscovery = AdventurerLib.getHealthDiscovery(adventurerLevel, entropy);
        assertEq(healthDiscovery, 2, "Health discovery should be 2");
    }

    function isItemInSet(uint8 itemId, uint8[] memory itemSet) public pure returns (bool) {
        for (uint256 i = 0; i < itemSet.length; i++) {
            if (itemSet[i] == itemId) {
                return true;
            }
        }
        return false;
    }

    function test_is_item_in_set_found() public pure {
        uint8[] memory itemSet = new uint8[](3);
        itemSet[0] = ItemId.Cap;
        itemSet[1] = ItemId.Club;
        itemSet[2] = ItemId.Sash;

        uint8 itemId = ItemId.Club;
        assertTrue(isItemInSet(itemId, itemSet), "Item should be in set");
    }

    function test_is_item_in_set_not_found() public pure {
        uint8[] memory itemSet = new uint8[](3);
        itemSet[0] = ItemId.Cap;
        itemSet[1] = ItemId.Club;
        itemSet[2] = ItemId.Sash;

        uint8 itemId = ItemId.Helm;
        assertTrue(!isItemInSet(itemId, itemSet), "Item should not be in set");
    }

    function test_is_item_in_set_empty_set() public pure {
        uint8[] memory itemSet = new uint8[](0);

        uint8 itemId = ItemId.Cap;
        assertTrue(!isItemInSet(itemId, itemSet), "Item should not be in empty set");
    }

    function test_is_item_in_set_single_item_found() public pure {
        uint8[] memory itemSet = new uint8[](1);
        itemSet[0] = ItemId.Cap;

        uint8 itemId = ItemId.Cap;
        assertTrue(isItemInSet(itemId, itemSet), "Single item should be in set");
    }

    function test_is_item_in_set_single_item_not_found() public pure {
        uint8[] memory itemSet = new uint8[](1);
        itemSet[0] = ItemId.Cap;

        uint8 itemId = ItemId.Club;
        assertTrue(!isItemInSet(itemId, itemSet), "Single item should not be in set");
    }

    function test_loot_discovery_distribution() public pure {
        uint32 t5Count = 0;
        uint32 t4Count = 0;
        uint32 t3Count = 0;
        uint32 t2Count = 0;
        uint32 t1Count = 0;

        uint8 rnd1 = 0;
        uint8 rnd2 = 0;

        while (rnd1 < 255) {
            uint8[] memory t5Items = ItemUtils.getT5Items();
            uint8[] memory t4Items = ItemUtils.getT4Items();
            uint8[] memory t3Items = ItemUtils.getT3Items();
            uint8[] memory t2Items = ItemUtils.getT2Items();
            uint8[] memory t1Items = ItemUtils.getT1Items();
            uint8[] memory jewelryItems = ItemUtils.getJewelryItems();

            uint8 itemId = AdventurerLib.getLootDiscovery(rnd1, rnd2);

            // Ensure no jewelry is found
            assertTrue(!isItemInSet(itemId, jewelryItems), "No finding jewelry");

            // Count the loot distribution
            if (isItemInSet(itemId, t5Items)) {
                t5Count++;
            } else if (isItemInSet(itemId, t4Items)) {
                t4Count++;
            } else if (isItemInSet(itemId, t3Items)) {
                t3Count++;
            } else if (isItemInSet(itemId, t2Items)) {
                t2Count++;
            } else if (isItemInSet(itemId, t1Items)) {
                t1Count++;
            }

            rnd1++;
        }

        // Assert loot tier counts
        assertTrue(t5Count > t4Count, "T5 should be more than T4");
        assertTrue(t4Count > t3Count, "T4 should be more than T3");
        assertTrue(t3Count > t2Count, "T3 should be more than T2");
        assertTrue(t2Count > t1Count, "T2 should be more than T1");

        // Calculate percentages
        uint32 totalCount = t5Count + t4Count + t3Count + t2Count + t1Count;
        uint32 t5Percentage = (t5Count * 100) / totalCount;
        uint32 t4Percentage = (t4Count * 100) / totalCount;
        uint32 t3Percentage = (t3Count * 100) / totalCount;
        uint32 t2Percentage = (t2Count * 100) / totalCount;
        uint32 t1Percentage = (t1Count * 100) / totalCount;

        // Assert distribution percentages
        assertEq(t5Percentage, 49, "Wrong T5 percentage");
        assertEq(t4Percentage, 29, "Wrong T4 percentage");
        assertEq(t3Percentage, 12, "Wrong T3 percentage");
        assertEq(t2Percentage, 5, "Wrong T2 percentage");
        assertEq(t1Percentage, 2, "Wrong T1 percentage");
    }

    function test_get_random_discovery_distribution() public pure {
        uint32 goldCount = 0;
        uint32 healthCount = 0;
        uint32 lootCount = 0;

        uint8 adventurerLevel = 1;
        uint8 discoveryTypeRnd = 0;

        while (adventurerLevel < 50) {
            while (discoveryTypeRnd < 255) {
                (Types.DiscoveryType discoveryType,,) = AdventurerLib.getDiscovery(
                    adventurerLevel, discoveryTypeRnd, 1, 1
                );

                // Increment discovery counts based on type
                if (discoveryType == Types.DiscoveryType.Gold) {
                    goldCount++;
                } else if (discoveryType == Types.DiscoveryType.Health) {
                    healthCount++;
                } else if (discoveryType == Types.DiscoveryType.Loot) {
                    lootCount++;
                }

                discoveryTypeRnd++;
            }

            // Reset for next level
            discoveryTypeRnd = 0;
            adventurerLevel++;
        }

        // Calculate total count
        uint32 totalCount = goldCount + healthCount + lootCount;

        // Calculate percentages
        uint32 goldPercentage = (goldCount * 100) / totalCount;
        uint32 healthPercentage = (healthCount * 100) / totalCount;
        uint32 lootPercentage = (lootCount * 100) / totalCount;

        // Assert percentages
        assertEq(goldPercentage, 44, "Wrong gold percentage");
        assertEq(healthPercentage, 45, "Wrong health percentage");
        assertEq(lootPercentage, 10, "Wrong loot percentage");
    }

    function test_get_item_simple() public pure {
        Types.Equipment memory equipment = Types.Equipment({
            weapon: Types.Item({id: ItemId.Katana, xp: 15}),
            chest: Types.Item({id: ItemId.DivineRobe, xp: 25}),
            head: Types.Item({id: ItemId.Crown, xp: 35}),
            waist: Types.Item({id: ItemId.BrightsilkSash, xp: 45}),
            foot: Types.Item({id: ItemId.DivineSlippers, xp: 55}),
            hand: Types.Item({id: ItemId.DivineGloves, xp: 65}),
            neck: Types.Item({id: ItemId.Amulet, xp: 75}),
            ring: Types.Item({id: ItemId.GoldRing, xp: 85})
        });

        Types.Item memory item = EquipmentLib.getItem(equipment, ItemId.Katana);
        assertTrue(item.id == ItemId.Katana, "Wrong item id");
        assertEq(item.xp, 15, "Wrong item xp");
    }

    function test_get_item_extended() public pure {
        Types.Equipment memory equipment = Types.Equipment({
            weapon: Types.Item({id: ItemId.Katana, xp: 15}),
            chest: Types.Item({id: ItemId.DivineRobe, xp: 25}),
            head: Types.Item({id: ItemId.Crown, xp: 35}),
            waist: Types.Item({id: ItemId.BrightsilkSash, xp: 45}),
            foot: Types.Item({id: ItemId.DivineSlippers, xp: 55}),
            hand: Types.Item({id: ItemId.DivineGloves, xp: 65}),
            neck: Types.Item({id: ItemId.Amulet, xp: 75}),
            ring: Types.Item({id: ItemId.GoldRing, xp: 85})
        });

        Types.Item memory weapon = EquipmentLib.getItem(equipment, ItemId.Katana);
        assertTrue(weapon.id == ItemId.Katana, "Wrong weapon id");
        assertEq(weapon.xp, 15, "Wrong weapon xp");
        assertTrue(LootLib.getSlot(weapon.id) == Types.Slot.Weapon, "Wrong weapon slot");

        Types.Item memory chest = EquipmentLib.getItem(equipment, ItemId.DivineRobe);
        assertTrue(chest.id == ItemId.DivineRobe, "Wrong chest id");
        assertEq(chest.xp, 25, "Wrong chest xp");
        assertTrue(LootLib.getSlot(chest.id) == Types.Slot.Chest, "Wrong chest slot");

        Types.Item memory head = EquipmentLib.getItem(equipment, ItemId.Crown);
        assertTrue(head.id == ItemId.Crown, "Wrong head id");
        assertEq(head.xp, 35, "Wrong head xp");
        assertTrue(LootLib.getSlot(head.id) == Types.Slot.Head, "Wrong head slot");

        Types.Item memory waist = EquipmentLib.getItem(equipment, ItemId.BrightsilkSash);
        assertTrue(waist.id == ItemId.BrightsilkSash, "Wrong waist id");
        assertEq(waist.xp, 45, "Wrong waist xp");
        assertTrue(LootLib.getSlot(waist.id) == Types.Slot.Waist, "Wrong waist slot");

        Types.Item memory foot = EquipmentLib.getItem(equipment, ItemId.DivineSlippers);
        assertTrue(foot.id == ItemId.DivineSlippers, "Wrong foot id");
        assertEq(foot.xp, 55, "Wrong foot xp");
        assertTrue(LootLib.getSlot(foot.id) == Types.Slot.Foot, "Wrong foot slot");

        Types.Item memory hand = EquipmentLib.getItem(equipment, ItemId.DivineGloves);
        assertTrue(hand.id == ItemId.DivineGloves, "Wrong hand id");
        assertEq(hand.xp, 65, "Wrong hand xp");
        assertTrue(LootLib.getSlot(hand.id) == Types.Slot.Hand, "Wrong hand slot");

        Types.Item memory neck = EquipmentLib.getItem(equipment, ItemId.Amulet);
        assertTrue(neck.id == ItemId.Amulet, "Wrong neck id");
        assertEq(neck.xp, 75, "Wrong neck xp");
        assertTrue(LootLib.getSlot(neck.id) == Types.Slot.Neck, "Wrong neck slot");

        Types.Item memory ring = EquipmentLib.getItem(equipment, ItemId.GoldRing);
        assertTrue(ring.id == ItemId.GoldRing, "Wrong ring id");
        assertEq(ring.xp, 85, "Wrong ring xp");
        assertTrue(LootLib.getSlot(ring.id) == Types.Slot.Ring, "Wrong ring slot");
    }

    function test_get_item_no_match() public pure {
        Types.Equipment memory equipment = Types.Equipment({
            weapon: Types.Item({id: 10, xp: 10}),
            chest: Types.Item({id: 20, xp: 20}),
            head: Types.Item({id: 30, xp: 30}),
            waist: Types.Item({id: 40, xp: 40}),
            foot: Types.Item({id: 50, xp: 50}),
            hand: Types.Item({id: 60, xp: 60}),
            neck: Types.Item({id: 70, xp: 70}),
            ring: Types.Item({id: 80, xp: 80})
        });

        Types.Item memory item = EquipmentLib.getItem(equipment, 255);
        assertEq(item.id, 0, "Should be item id 0");
        assertEq(item.xp, 0, "Should be item xp 0");
    }

    function test_get_battle_randomness() public pure {
        // Test case 1: Basic functionality
        uint64 levelSeed = 1;
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        assertEq(adventurer.battleActionCount, 0, "Battle action should start at 0");
        (uint8 rnd1, uint8 rnd2, uint8 rnd3, uint8 rnd4) = AdventurerLib.getBattleRandomness(
            adventurer.xp, adventurer.battleActionCount, levelSeed
        );
        assertTrue(rnd1 != 0 && rnd2 != 0 && rnd3 != 0 && rnd4 != 0, "Randomness should not be zero");
        assertTrue(rnd1 != rnd2, "rnd1 same as rnd2");
        assertTrue(rnd1 != rnd3, "rnd1 same as rnd3");
        assertTrue(rnd1 != rnd4, "rnd1 same as rnd4");
        assertTrue(rnd2 != rnd3, "rnd2 same as rnd3");
        assertTrue(rnd2 != rnd4, "rnd2 same as rnd4");
        assertTrue(rnd3 != rnd4, "rnd3 same as rnd4");

        // Test case 2: Different seed produces different results
        levelSeed = 2;
        (uint8 rnd5, uint8 rnd6, uint8 rnd7, uint8 rnd8) = AdventurerLib.getBattleRandomness(
            adventurer.xp, adventurer.battleActionCount, levelSeed
        );
        assertTrue(
            rnd1 != rnd5 || rnd2 != rnd6 || rnd3 != rnd7 || rnd4 != rnd8,
            "entropy should affect rnd"
        );

        // Test case 3: XP affects randomness
        adventurer.xp = 10;
        (uint8 rnd9, uint8 rnd10, uint8 rnd11, uint8 rnd12) = AdventurerLib.getBattleRandomness(
            adventurer.xp, adventurer.battleActionCount, levelSeed
        );
        adventurer.xp = 11;
        (uint8 rnd13, uint8 rnd14, uint8 rnd15, uint8 rnd16) = AdventurerLib.getBattleRandomness(
            adventurer.xp, adventurer.battleActionCount, levelSeed
        );
        assertTrue(
            rnd9 != rnd13 || rnd10 != rnd14 || rnd11 != rnd15 || rnd12 != rnd16,
            "XP should affect rnd"
        );

        // Test case 4: Battle action count affects randomness
        adventurer.battleActionCount = 1;
        (uint8 rnd17, uint8 rnd18, uint8 rnd19, uint8 rnd20) = AdventurerLib.getBattleRandomness(
            adventurer.xp, adventurer.battleActionCount, levelSeed
        );
        adventurer.battleActionCount = 2;
        (uint8 rnd21, uint8 rnd22, uint8 rnd23, uint8 rnd24) = AdventurerLib.getBattleRandomness(
            adventurer.xp, adventurer.battleActionCount, levelSeed
        );
        assertTrue(
            rnd17 != rnd21 || rnd18 != rnd22 || rnd19 != rnd23 || rnd20 != rnd24,
            "battle count should affect rnd"
        );

        // Test case 6: Battle action count overflow
        adventurer.battleActionCount = 255;
        AdventurerLib.incrementBattleActionCount(adventurer);
        assertEq(adventurer.battleActionCount, 0, "battle count should overflow");
    }

    function test_get_random_explore() public pure {
        // exploring with zero entropy will result in a beast discovery
        uint8 entropy = 0;
        Types.ExploreResult discovery = AdventurerLib.getRandomExplore(entropy);
        assertTrue(discovery == Types.ExploreResult.Beast, "adventurer should find beast");

        entropy = 1;
        discovery = AdventurerLib.getRandomExplore(entropy);
        assertTrue(discovery == Types.ExploreResult.Obstacle, "adventurer should find obstacle");

        entropy = 2;
        discovery = AdventurerLib.getRandomExplore(entropy);
        assertTrue(discovery == Types.ExploreResult.Discovery, "adventurer should find treasure");

        // rollover and verify beast discovery
        entropy = 3;
        discovery = AdventurerLib.getRandomExplore(entropy);
        assertTrue(discovery == Types.ExploreResult.Beast, "adventurer should find beast");
    }

    function test_get_random_attack_location() public pure {
        // base cases
        uint8 entropy = 0;
        Types.Slot armor = AdventurerLib.getAttackLocation(entropy);
        assertTrue(armor == Types.Slot.Chest, "should be chest");

        entropy = 1;
        armor = AdventurerLib.getAttackLocation(entropy);
        assertTrue(armor == Types.Slot.Head, "should be head");

        entropy = 2;
        armor = AdventurerLib.getAttackLocation(entropy);
        assertTrue(armor == Types.Slot.Waist, "should be waist");

        entropy = 3;
        armor = AdventurerLib.getAttackLocation(entropy);
        assertTrue(armor == Types.Slot.Foot, "should be foot");

        entropy = 4;
        armor = AdventurerLib.getAttackLocation(entropy);
        assertTrue(armor == Types.Slot.Hand, "should be hand");

        // rollover and verify armor goes back to chest
        entropy = 5;
        armor = AdventurerLib.getAttackLocation(entropy);
        assertTrue(armor == Types.Slot.Chest, "should be chest");
    }

    function test_get_max_health() public pure {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // assert starting state
        assertEq(AdventurerLib.getMaxHealth(adventurer.stats), AdventurerConstants.STARTING_HEALTH, "adventurer should have max health");

        // base case
        adventurer.stats.vitality = 1;
        // assert max health is starting health + single vitality increase
        assertEq(
            AdventurerLib.getMaxHealth(adventurer.stats),
            uint16(AdventurerConstants.STARTING_HEALTH) + AdventurerConstants.HEALTH_INCREASE_PER_VITALITY,
            "max health should be 120"
        );

        // extreme/overflow case
        adventurer.stats.vitality = 255;
        assertEq(AdventurerLib.getMaxHealth(adventurer.stats), AdventurerConstants.MAX_ADVENTURER_HEALTH, "wrong max health");
    }

    function test_apply_health_boost_from_vitality_unlock_gas() public {
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.SpecialPowers memory noBoostSpecials = Types.SpecialPowers({special1: ItemSuffix.of_Power, special2: 0, special3: 0});
        adventurer.applyHealthBoostFromVitalityUnlock(noBoostSpecials);
        assertEq(adventurer.health, 100, "health should not change");
    }

    function test_apply_health_boost_from_vitality_unlock() public {
        // Create a new adventurer
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        // Set initial health to a known value
        uint16 startingHealth = 10;
        adventurer.health = startingHealth;

        // Test case 1: No vitality boost
        Types.SpecialPowers memory noBoostSpecials = Types.SpecialPowers({special1: ItemSuffix.of_Power, special2: 0, special3: 0});
        uint16 previousHealth = adventurer.health;
        adventurer.applyHealthBoostFromVitalityUnlock(noBoostSpecials);
        assertEq(adventurer.health, previousHealth, "Health should not change");

        // Test case 2: Vitality boost from of_Giant (3 vitality)
        Types.SpecialPowers memory giantSpecials = Types.SpecialPowers({special1: ItemSuffix.of_Giant, special2: 0, special3: 0});
        previousHealth = adventurer.health;
        adventurer.applyHealthBoostFromVitalityUnlock(giantSpecials);
        uint16 healthIncrease = 3 * AdventurerConstants.HEALTH_INCREASE_PER_VITALITY;
        assertEq(adventurer.health, previousHealth + healthIncrease, "of giants, wrong hp increase");

        // Test case 3: Vitality boost from of_Protection (2 vitality)
        Types. SpecialPowers memory protectionSpecials = Types.SpecialPowers({special1: ItemSuffix.of_Protection, special2: 0, special3: 0});
        previousHealth = adventurer.health;
        adventurer.applyHealthBoostFromVitalityUnlock(protectionSpecials);
        healthIncrease = 2 * AdventurerConstants.HEALTH_INCREASE_PER_VITALITY;
        assertEq(adventurer.health, previousHealth + healthIncrease, "of protection, wrong hp");

        // Test case 4: Vitality boost from of_Perfection (1 vitality)
        Types.SpecialPowers memory perfectionSpecials = Types.SpecialPowers({special1: ItemSuffix.of_Perfection, special2: 0, special3: 0});
        previousHealth = adventurer.health;
        adventurer.applyHealthBoostFromVitalityUnlock(perfectionSpecials);
        healthIncrease = AdventurerConstants.HEALTH_INCREASE_PER_VITALITY;
        assertEq(adventurer.health, previousHealth + healthIncrease, "of perfection, wrong hp");

        // Test case 5: No additional boost when at max health
        adventurer.health = AdventurerLib.getMaxHealth(adventurer.stats);
        previousHealth = adventurer.health;
        adventurer.applyHealthBoostFromVitalityUnlock(giantSpecials);
        assertEq(adventurer.health, previousHealth, "Health should not exceed max");
    }
}
