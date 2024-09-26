// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {CombatSettings} from  "../../../contracts/libraries/combat/CombatConstants.sol";
import {CombatLib} from  "../../../contracts/libraries/combat/CombatLib.sol";

contract CombatLibTest is Test {
    function test_get_random_starting_health_max_values() public pure {
        // test max value case
        // no need to assert result just make sure it doesn't panic
        CombatLib.getRandomStartingHealth(255, type(uint16).max);
    }

    function test_get_random_starting_health_new() public pure {
        uint16 enemyStartingHealth = CombatLib.getRandomStartingHealth(1, 0);
        assertEq(enemyStartingHealth, 11);
    }

    function test_get_random_starting_health() public pure {
        uint8 adventurerLevel;
        uint16 minBeastHealth;
        uint16 maxBeastHealth;

        // Test for adventurer level 2
        adventurerLevel = 2;
        minBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 0);
        maxBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 29);
        assertEq(minBeastHealth, 11, "lvl2, min beast health is 11");
        assertEq(maxBeastHealth, 40, "lvl2, max beast health is 40");

        // Test for adventurer level 3
        adventurerLevel = 3;
        minBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 0);
        maxBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 44);
        assertEq(minBeastHealth, 11, "lvl3, min beast health is 11");
        assertEq(maxBeastHealth, 55, "lvl3, max beast health is 55");

        // Test for adventurer level 4
        adventurerLevel = 4;
        minBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 0);
        maxBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 59);
        assertEq(minBeastHealth, 11, "lvl4, min beast health is 11");
        assertEq(maxBeastHealth, 70, "lvl4, max beast health is 70");

        // Test for adventurer level 5
        adventurerLevel = 5;
        minBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 0);
        maxBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 74);
        assertEq(minBeastHealth, 11, "lvl5, min beast health is 11");
        assertEq(maxBeastHealth, 85, "lvl5, max beast health is 85");

        // Test for adventurer level 19
        adventurerLevel = 19;
        minBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 0);
        maxBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 284);
        assertEq(minBeastHealth, 11, "lvl19, min beast health is 11");
        assertEq(maxBeastHealth, 295, "lvl19, max beast health is 295");

        // Test for adventurer level 20
        adventurerLevel = 20;
        minBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 0);
        maxBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 299);
        assertEq(minBeastHealth, 101, "lvl20, min beast health is 101");
        assertEq(maxBeastHealth, 400, "lvl20, max beast health is 310");

        // Test for adventurer level 29
        adventurerLevel = 29;
        minBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 0);
        maxBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 434);
        assertEq(minBeastHealth, 101, "lvl29, min beast health is 101");
        assertEq(maxBeastHealth, 535, "lvl29, max beast health is 535");

        // Test for adventurer level 30
        adventurerLevel = 30;
        minBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 0);
        maxBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 449);
        assertEq(minBeastHealth, 201, "lvl30, min beast health is 201");
        assertEq(maxBeastHealth, 650, "lvl30, max beast health is 650");

        // Test for adventurer level 40
        adventurerLevel = 40;
        minBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 0);
        maxBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 599);
        assertEq(minBeastHealth, 401, "lvl40, min beast health is 401");
        assertEq(maxBeastHealth, 1000, "lvl40, max beast health is 1000");

        // Test for adventurer level 50
        adventurerLevel = 50;
        minBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 0);
        maxBeastHealth = CombatLib.getRandomStartingHealth(adventurerLevel, 749);
        assertEq(minBeastHealth, 501, "lvl50, min beast health is 501");
        assertEq(maxBeastHealth, 1250, "lvl50, max beast health is 1250");
    }

    function test_get_level_from_xp() public pure {
        assertEq(CombatLib.getLevelFromXp(0), 1, "XP 0 should return Level 1");
        assertEq(CombatLib.getLevelFromXp(1), 1, "XP 1 should return Level 1");
        assertEq(CombatLib.getLevelFromXp(2), 1, "XP 2 should return Level 1");
        assertEq(CombatLib.getLevelFromXp(3), 1, "XP 3 should return Level 1");
        assertEq(CombatLib.getLevelFromXp(4), 2, "XP 4 should return Level 2");
        assertEq(CombatLib.getLevelFromXp(8), 2, "XP 8 should return Level 2");
        assertEq(CombatLib.getLevelFromXp(9), 3, "XP 9 should return Level 3");
        assertEq(CombatLib.getLevelFromXp(15), 3, "XP 15 should return Level 3");
        assertEq(CombatLib.getLevelFromXp(16), 4, "XP 16 should return Level 4");
        assertEq(CombatLib.getLevelFromXp(24), 4, "XP 24 should return Level 4");
        assertEq(CombatLib.getLevelFromXp(25), 5, "XP 25 should return Level 5");
        assertEq(CombatLib.getLevelFromXp(35), 5, "XP 35 should return Level 5");
        assertEq(CombatLib.getLevelFromXp(36), 6, "XP 36 should return Level 6");
        assertEq(CombatLib.getLevelFromXp(48), 6, "XP 48 should return Level 6");
        assertEq(CombatLib.getLevelFromXp(49), 7, "XP 49 should return Level 7");
        assertEq(CombatLib.getLevelFromXp(63), 7, "XP 63 should return Level 7");
        assertEq(CombatLib.getLevelFromXp(64), 8, "XP 64 should return Level 8");
        assertEq(CombatLib.getLevelFromXp(80), 8, "XP 80 should return Level 8");
        assertEq(CombatLib.getLevelFromXp(81), 9, "XP 81 should return Level 9");
        assertEq(CombatLib.getLevelFromXp(99), 9, "XP 99 should return Level 9");
        assertEq(CombatLib.getLevelFromXp(100), 10, "XP 100 should return Level 10");
        assertEq(CombatLib.getLevelFromXp(120), 10, "XP 120 should return Level 10");
        assertEq(CombatLib.getLevelFromXp(121), 11, "XP 121 should return Level 11");
        assertEq(CombatLib.getLevelFromXp(143), 11, "XP 143 should return Level 11");
        assertEq(CombatLib.getLevelFromXp(144), 12, "XP 144 should return Level 12");
        assertEq(CombatLib.getLevelFromXp(167), 12, "XP 167 should return Level 12");
        assertEq(CombatLib.getLevelFromXp(192), 13, "XP 192 should return Level 13");
        assertEq(CombatLib.getLevelFromXp(219), 14, "XP 219 should return Level 14");
        assertEq(CombatLib.getLevelFromXp(247), 15, "XP 247 should return Level 15");
        assertEq(CombatLib.getLevelFromXp(276), 16, "XP 276 should return Level 16");
        assertEq(CombatLib.getLevelFromXp(306), 17, "XP 306 should return Level 17");
        assertEq(CombatLib.getLevelFromXp(337), 18, "XP 337 should return Level 18");
        assertEq(CombatLib.getLevelFromXp(369), 19, "XP 369 should return Level 19");
        assertEq(CombatLib.getLevelFromXp(400), 20, "XP 400 should return Level 20");
        assertEq(CombatLib.getLevelFromXp(440), 20, "XP 440 should return Level 20");
        assertEq(CombatLib.getLevelFromXp(441), 21, "XP 441 should return Level 21");
        assertEq(CombatLib.getLevelFromXp(65535), 255, "XP 65535 should return Level 255");
    }

    function test_get_attack_hp() public pure {
        // Initialize weapon struct
        // for this test we just need item tier and level so we can ignore other properties
        Types.CombatSpec memory weapon = Types.CombatSpec({
            itemType: Types.ItemType.Blade_or_Hide,
            tier: Types.Tier.T5,
            level: 0,
            specials: Types.SpecialPowers({special1: 0, special2: 0, special3: 0})
        });

        uint16 attackHp;

        // T5 Level 0 Weapon Deals 0HP of Damage
        weapon.tier = Types.Tier.T5;
        weapon.level = 0;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 0, "T5 LVL0 should deal 0HP");

        // T5 Level 1 Weapon Deals 1HP of Damage
        weapon.tier = Types.Tier.T5;
        weapon.level = 1;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 1, "T5 LVL1 should deal 1HP");

        // T5 Level 2 Weapon Deals 2HP of Damage
        weapon.tier = Types.Tier.T5;
        weapon.level = 2;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 2, "T5 LVL2 should deal 2HP");

        // T5 Level 20 Weapon Deals 20HP of Damage
        weapon.tier = Types.Tier.T5;
        weapon.level = 20;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 20, "T5 LVL20 should deal 20HP");

        // T4 Level 0 Weapon Deals 0HP of Damage
        weapon.tier = Types.Tier.T4;
        weapon.level = 0;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 0, "T4 LVL0 should deal 0HP");

        // T4 Level 1 Weapon Deals 2HP of Damage
        weapon.tier = Types.Tier.T4;
        weapon.level = 1;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 2, "T4 LVL1 should deal 2HP");

        // T4 Level 2 Weapon Deals 4HP of Damage
        weapon.tier = Types.Tier.T4;
        weapon.level = 2;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 4, "T4 LVL2 should deal 4HP");

        // T4 Level 20 Weapon Deals 40HP of Damage
        weapon.tier = Types.Tier.T4;
        weapon.level = 20;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 40, "T4 LVL20 should deal 40HP");

        // T3 Level 0 Weapon Deals 0HP of Damage
        weapon.tier = Types.Tier.T3;
        weapon.level = 0;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 0, "T3 LVL0 should deal 0HP");

        // T3 Level 1 Weapon Deals 3HP of Damage
        weapon.tier = Types.Tier.T3;
        weapon.level = 1;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 3, "T3 LVL1 should deal 3HP");

        // T3 Level 2 Weapon Deals 6HP of Damage
        weapon.tier = Types.Tier.T3;
        weapon.level = 2;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 6, "T3 LVL2 should deal 6HP");

        // T3 Level 20 Weapon Deals 60HP of Damage
        weapon.tier = Types.Tier.T3;
        weapon.level = 20;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 60, "T3 LVL20 should deal 60HP");

        // T2 Level 0 Weapon Deals 0HP of Damage
        weapon.tier = Types.Tier.T2;
        weapon.level = 0;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 0, "T2 LVL0 should deal 0HP");

        // T2 Level 1 Weapon Deals 4HP of Damage
        weapon.tier = Types.Tier.T2;
        weapon.level = 1;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 4, "T2 LVL1 should deal 4HP");

        // T2 Level 2 Weapon Deals 8HP of Damage
        weapon.tier = Types.Tier.T2;
        weapon.level = 2;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 8, "T2 LVL2 should deal 8HP");

        // T2 Level 20 Weapon Deals 80HP of Damage
        weapon.tier = Types.Tier.T2;
        weapon.level = 20;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 80, "T2 LVL20 should deal 80HP");

        // T1 Level 0 Weapon Deals 0HP of Damage
        weapon.tier = Types.Tier.T1;
        weapon.level = 0;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 0, "T1 LVL0 should deal 0HP");

        // T1 Level 1 Weapon Deals 5HP of Damage
        weapon.tier = Types.Tier.T1;
        weapon.level = 1;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 5, "T1 LVL1 should deal 5HP");

        // T1 Level 2 Weapon Deals 10HP of Damage
        weapon.tier = Types.Tier.T1;
        weapon.level = 2;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 10, "T1 LVL2 should deal 10HP");

        // T1 Level 20 Weapon Deals 100HP of Damage
        weapon.tier = Types.Tier.T1;
        weapon.level = 20;
        attackHp = CombatLib.getAttackHp(weapon);
        assertEq(attackHp, 100, "T1 LVL20 should deal 100HP");
    }

    function test_get_armor_hp() public pure {
        // T1 Level 20 Armor (no special powers)
        Types.CombatSpec memory armor = Types.CombatSpec({
            itemType: Types.ItemType.Blade_or_Hide,
            tier: Types.Tier.T1,
            level: 20,
            specials: Types.SpecialPowers({special1: 0, special2: 0, special3: 0})
        });

        uint16 armorHp;

        // T5 Level 0 Armor Provides 0HP
        armor.tier = Types.Tier.T5;
        armor.level = 0;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 0, "T5 LVL0 should provide 0HP");

        // T5 Level 1 Armor Provides 1HP
        armor.tier = Types.Tier.T5;
        armor.level = 1;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 1, "T5 LVL1 should provide 1HP");

        // T5 Level 2 Armor Provides 2HP
        armor.tier = Types.Tier.T5;
        armor.level = 2;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 2, "T5 LVL2 should provide 2HP");

        // T5 Level 20 Armor Provides 20HP
        armor.tier = Types.Tier.T5;
        armor.level = 20;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 20, "T5 LVL20 should provide 20HP");

        // T4 Level 0 Armor Provides 0HP
        armor.tier = Types.Tier.T4;
        armor.level = 0;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 0, "T4 LVL0 should provide 0HP");

        // T4 Level 1 Armor Provides 2HP
        armor.tier = Types.Tier.T4;
        armor.level = 1;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 2, "T4 LVL1 should provide 2HP");

        // T4 Level 2 Armor Provides 4HP
        armor.tier = Types.Tier.T4;
        armor.level = 2;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 4, "T4 LVL2 should provide 4HP");

        // T4 Level 20 Armor Provides 40HP
        armor.tier = Types.Tier.T4;
        armor.level = 20;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 40, "T4 LVL20 should provide 40HP");

        // T3 Level 0 Armor Provides 0HP
        armor.tier = Types.Tier.T3;
        armor.level = 0;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 0, "T3 LVL0 should provide 0HP");

        // T3 Level 1 Armor Provides 3HP
        armor.tier = Types.Tier.T3;
        armor.level = 1;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 3, "T3 LVL1 should provide 3HP");

        // T3 Level 2 Armor Provides 6HP
        armor.tier = Types.Tier.T3;
        armor.level = 2;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 6, "T3 LVL2 should provide 6HP");

        // T3 Level 20 Armor Provides 60HP
        armor.tier = Types.Tier.T3;
        armor.level = 20;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 60, "T3 LVL20 should provide 60HP");

        // T2 Level 0 Armor Provides 0HP
        armor.tier = Types.Tier.T2;
        armor.level = 0;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 0, "T2 LVL0 should provide 0HP");

        // T2 Level 1 Armor Provides 4HP
        armor.tier = Types.Tier.T2;
        armor.level = 1;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 4, "T2 LVL1 should provide 4HP");

        // T2 Level 2 Armor Provides 8HP
        armor.tier = Types.Tier.T2;
        armor.level = 2;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 8, "T2 LVL2 should provide 8HP");

        // T2 Level 20 Armor Provides 80HP
        armor.tier = Types.Tier.T2;
        armor.level = 20;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 80, "T2 LVL20 should provide 80HP");

        // T1 Level 0 Armor Provides 0HP
        armor.tier = Types.Tier.T1;
        armor.level = 0;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 0, "T1 LVL0 should provide 0HP");

        // T1 Level 1 Armor Provides 5HP
        armor.tier = Types.Tier.T1;
        armor.level = 1;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 5, "T1 LVL1 should provide 5HP");

        // T1 Level 2 Armor Provides 10HP
        armor.tier = Types.Tier.T1;
        armor.level = 2;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 10, "T1 LVL2 should provide 10HP");

        // T1 Level 20 Armor Provides 100HP
        armor.tier = Types.Tier.T1;
        armor.level = 20;
        armorHp = CombatLib.getArmorHp(armor);
        assertEq(armorHp, 100, "T1 LVL20 should provide 100HP");
    }

    function test_critical_hit_bonus() public pure {
        uint16 baseDamage = 100;
        uint8 criticalHitChance = 0;
        uint8 rnd = 0;
        uint16 criticalHitDamageBonus;

        // No critical hit
        criticalHitChance = 0;
        rnd = 0;
        criticalHitDamageBonus = CombatLib.getCriticalHitBonus(baseDamage, criticalHitChance, rnd);
        assertEq(criticalHitDamageBonus, 0, "should be no crit hit bonus");

        // 100% critical hit
        criticalHitChance = 100;
        criticalHitDamageBonus = CombatLib.getCriticalHitBonus(baseDamage, criticalHitChance, rnd);
        assertEq(criticalHitDamageBonus, 100, "should be crit hit bonus");

        // With a 1% chance
        criticalHitChance = 1;
        rnd = 0;
        criticalHitDamageBonus = CombatLib.getCriticalHitBonus(baseDamage, criticalHitChance, rnd);
        assertEq(criticalHitDamageBonus, 100, "should be crit hit bonus");

        rnd = 2;
        criticalHitDamageBonus = CombatLib.getCriticalHitBonus(baseDamage, criticalHitChance, rnd);
        assertEq(criticalHitDamageBonus, 0, "should be no crit hit bonus");

        rnd = 99;
        criticalHitDamageBonus = CombatLib.getCriticalHitBonus(baseDamage, criticalHitChance, rnd);
        assertEq(criticalHitDamageBonus, 0, "should be no crit hit bonus");
    }

    function test_is_critical_hit() public pure {
        // no critical hit without luck
        uint8 luck;
        uint8 rnd;
        bool isCriticalHit;

        // No critical hit without luck
        luck = 0;
        rnd = 0;
        isCriticalHit = CombatLib.isCriticalHit(luck, rnd);
        assertFalse(isCriticalHit, "no critical hit without luck");

        // 1 luck gets us a critical hit with 0 entropy
        luck = 1;
        isCriticalHit = CombatLib.isCriticalHit(luck, rnd);
        assertTrue(isCriticalHit, "should be critical hit");

        // With rnd = 2 and above, 1 luck does not provide critical hit
        rnd = 2;
        isCriticalHit = CombatLib.isCriticalHit(luck, rnd);
        assertFalse(isCriticalHit, "should not be critical hit");

        // Check for multiplication overflow errors with max u8 luck
        luck = 255;
        rnd = 0;
        isCriticalHit = CombatLib.isCriticalHit(luck, rnd);
        assertTrue(isCriticalHit, "should be critical hit");

        // With max luck, every attack is critical hit
        rnd = 255;
        isCriticalHit = CombatLib.isCriticalHit(luck, rnd);
        assertTrue(isCriticalHit, "should be critical hit");
    }

    function test_get_elemental_effectiveness() public pure {
        Types.ItemType weaponType;
        Types.ItemType armorType;
        Types.WeaponEffectiveness effectiveness;

        weaponType = Types.ItemType.Magic_or_Cloth;
        armorType = Types.ItemType.Bludgeon_or_Metal;
        effectiveness = CombatLib.getElementalEffectiveness(weaponType, armorType);
        assertTrue(effectiveness == Types.WeaponEffectiveness.Strong, "magic is strong against metal");

        weaponType = Types.ItemType.Magic_or_Cloth;
        armorType = Types.ItemType.Magic_or_Cloth;
        effectiveness = CombatLib.getElementalEffectiveness(weaponType, armorType);
        assertTrue(effectiveness == Types.WeaponEffectiveness.Fair, "magic is fair against cloth");

        weaponType = Types.ItemType.Magic_or_Cloth;
        armorType = Types.ItemType.Blade_or_Hide;
        effectiveness = CombatLib.getElementalEffectiveness(weaponType, armorType);
        assertTrue(effectiveness == Types.WeaponEffectiveness.Weak, "magic is weak against hide");

        weaponType = Types.ItemType.Blade_or_Hide;
        armorType = Types.ItemType.Magic_or_Cloth;
        effectiveness = CombatLib.getElementalEffectiveness(weaponType, armorType);
        assertTrue(effectiveness == Types.WeaponEffectiveness.Strong, "blade is strong against cloth");

        weaponType = Types.ItemType.Blade_or_Hide;
        armorType = Types.ItemType.Blade_or_Hide;
        effectiveness = CombatLib.getElementalEffectiveness(weaponType, armorType);
        assertTrue(effectiveness == Types.WeaponEffectiveness.Fair, "blade is fair against hide");

        weaponType = Types.ItemType.Blade_or_Hide;
        armorType = Types.ItemType.Bludgeon_or_Metal;
        effectiveness = CombatLib.getElementalEffectiveness(weaponType, armorType);
        assertTrue(effectiveness == Types.WeaponEffectiveness.Weak, "blade is weak against metal");

        weaponType = Types.ItemType.Bludgeon_or_Metal;
        armorType = Types.ItemType.Blade_or_Hide;
        effectiveness = CombatLib.getElementalEffectiveness(weaponType, armorType);
        assertTrue(effectiveness == Types.WeaponEffectiveness.Strong, "bludgeon is strong against hide");

        weaponType = Types.ItemType.Bludgeon_or_Metal;
        armorType = Types.ItemType.Bludgeon_or_Metal;
        effectiveness = CombatLib.getElementalEffectiveness(weaponType, armorType);
        assertTrue(effectiveness == Types.WeaponEffectiveness.Fair, "bludgeon is fair against metal");

        weaponType = Types.ItemType.Bludgeon_or_Metal;
        armorType = Types.ItemType.Magic_or_Cloth;
        effectiveness = CombatLib.getElementalEffectiveness(weaponType, armorType);
        assertTrue(effectiveness == Types.WeaponEffectiveness.Weak, "bludgeon is weak against cloth");
    }

    function test_elemental_adjusted_damage() public pure {
        // use 100 damage for easy math
        uint16 baseDamage = 100;
        uint16 adjustedDamage;

        // Magic deals +50% against metal
        adjustedDamage = CombatLib.getElementalAdjustedDamage(baseDamage, Types.ItemType.Magic_or_Cloth, Types.ItemType.Bludgeon_or_Metal);
        assertEq(adjustedDamage, 150, "strong bonus should be +50%");

        // Magic deals +0% against cloth
        adjustedDamage = CombatLib.getElementalAdjustedDamage(baseDamage, Types.ItemType.Magic_or_Cloth, Types.ItemType.Magic_or_Cloth);
        assertEq(adjustedDamage, 100, "fair bonus should be +0%");

        // Magic deals -50% against hide
        adjustedDamage = CombatLib.getElementalAdjustedDamage(baseDamage, Types.ItemType.Magic_or_Cloth, Types.ItemType.Blade_or_Hide);
        assertEq(adjustedDamage, 50, "weak bonus should be -50%");
    }

    function test_get_special2_bonus() public pure {
        uint16 baseDamage = 100;

        Types.SpecialPowers memory weaponSpecials = Types.SpecialPowers({special1: 0, special2: 0, special3: 0});
        Types.SpecialPowers memory armorSpecials = Types.SpecialPowers({special1: 0, special2: 0, special3: 0});

        uint16 special2Bonus;

        // Weapon without special should have no bonus
        special2Bonus = CombatLib.getSpecial2Bonus(baseDamage, weaponSpecials.special2, armorSpecials.special2);
        assertEq(special2Bonus, 0, "should be no bonus");

        // Assign armor a special2 name
        armorSpecials.special2 = 1;
        special2Bonus = CombatLib.getSpecial2Bonus(baseDamage, weaponSpecials.special2, armorSpecials.special2);
        assertEq(special2Bonus, 0, "should be no bonus");

        // Matching special2
        weaponSpecials.special2 = 1;
        special2Bonus = CombatLib.getSpecial2Bonus(baseDamage, weaponSpecials.special2, armorSpecials.special2);
        assertEq(special2Bonus, 800, "wrong special2 bonus");
    }

    function test_get_special3_bonus() public pure {
        uint16 baseDamage = 100;

        Types.SpecialPowers memory weaponSpecials = Types.SpecialPowers({special1: 0, special2: 0, special3: 0});
        Types.SpecialPowers memory armorSpecials = Types.SpecialPowers({special1: 0, special2: 0, special3: 0});

        uint16 special3Bonus;

        // Weapon without special should have no bonus
        special3Bonus = CombatLib.getSpecial3Bonus(baseDamage, weaponSpecials.special3, armorSpecials.special3);
        assertEq(special3Bonus, 0, "no special3 == no bonus");

        // Assign armor a special3 name
        armorSpecials.special3 = 1;
        special3Bonus = CombatLib.getSpecial3Bonus(baseDamage, weaponSpecials.special3, armorSpecials.special3);
        assertEq(special3Bonus, 0, "no matching special3 == no bonus");

        // Matching special3
        weaponSpecials.special3 = 1;
        special3Bonus = CombatLib.getSpecial3Bonus(baseDamage, weaponSpecials.special3, armorSpecials.special3);
        assertEq(special3Bonus, 200, "wrong special3 bonus");
    }

    function test_strength_bonus() public pure {
        // use 100 base damage for easy math
        uint16 baseDamage = 100;

        // Zero strength
        uint8 strength = 0;
        uint16 strengthBonus = CombatLib.getStrengthBonus(baseDamage, strength);
        assertEq(strengthBonus, 0, "no strength, no bonus");

        // Increase strength
        strength = 1;
        strengthBonus = CombatLib.getStrengthBonus(baseDamage, strength);
        assertEq(strengthBonus, CombatSettings.STRENGTH_DAMAGE_BONUS * strength, "wrong 1 strength");

        // Increase strength
        strength = 2;
        strengthBonus = CombatLib.getStrengthBonus(baseDamage, strength);
        assertEq(strengthBonus, CombatSettings.STRENGTH_DAMAGE_BONUS * strength, "wrong 2 strength");

        // Max strength
        strength = 31;
        strengthBonus = CombatLib.getStrengthBonus(baseDamage, strength);
        assertEq(strengthBonus, CombatSettings.STRENGTH_DAMAGE_BONUS * uint16(strength), "wrong 31 strength");
    }

    function test_calculate_damage() public pure {
        uint8 minimum_damage = 4;

        // initialize other combat parameters
        // start with simplest values to reduce number of variables to track
        uint8 attackerStrength = 0;
        uint8 defenderStrength = 0;
        uint8 criticalHitChance = 0;
        uint8 entropy = 0;

        // Start by simulating the starter beast battle
        Types.CombatSpec memory weapon = Types.CombatSpec({
            itemType: Types.ItemType.Blade_or_Hide,
            tier: Types.Tier.T5,
            level: 1,
            specials: Types.SpecialPowers({special1: 0, special2: 0, special3: 0})
        });

        Types.CombatSpec memory armor = Types.CombatSpec({
            itemType: Types.ItemType.Magic_or_Cloth,
            tier: Types.Tier.T5,
            level: 1,
            specials: Types.SpecialPowers({special1: 0, special2: 0, special3: 0})
        });

        Types.CombatResult memory damageResults = CombatLib.calculateDamage(
            weapon,
            armor,
            4,
            0,
            defenderStrength,
            criticalHitChance,
            entropy
        );

        // damage should be minimum plus elemental
        assertEq(damageResults.totalDamage, 4, "should be 4hp");

        // adventurer levels up their weapon to level 4
        weapon.level = 4;
        damageResults = CombatLib.calculateDamage(
            weapon,
            armor,
            minimum_damage,
            attackerStrength,
            defenderStrength,
            criticalHitChance,
            entropy
        );

        // this still produces an attack below the minimum so result is the same
        assertEq(damageResults.totalDamage, 5, "upgrade to lvl4: 5HP");

        // they then go to the store and upgrade to a Katana (will be level 1)
        weapon.tier = Types.Tier.T1;
        weapon.level = 1;
        damageResults = CombatLib.calculateDamage(
            weapon,
            armor,
            minimum_damage,
            attackerStrength,
            defenderStrength,
            criticalHitChance,
            entropy
        );
        // even on level 1, it deals more damage than their starter short sword
        assertEq(damageResults.totalDamage, 6, "upgrade to T1: 6HP");

        // same weapon but now with ineffective elemental
        weapon.itemType = Types.ItemType.Blade_or_Hide;
        armor.itemType = Types.ItemType.Bludgeon_or_Metal;
        damageResults = CombatLib.calculateDamage(
            weapon,
            armor,
            minimum_damage,
            attackerStrength,
            defenderStrength,
            criticalHitChance,
            entropy
        );
        // drops damage down to minimum
        assertEq(damageResults.totalDamage, 4, "weak elemental: 4HP");

        // fast forward to late game

        // Adventurer has 5 strength
        attackerStrength = 5;
        weapon.level = 20;
        weapon.tier = Types.Tier.T1;
        weapon.itemType = Types.ItemType.Blade_or_Hide;

        // Beast is T2 LVL 40 with Metal Armor (Strong against Blade)
        armor.level = 40;
        armor.tier = Types.Tier.T2;
        armor.itemType = Types.ItemType.Bludgeon_or_Metal;

        criticalHitChance = 100;
        damageResults = CombatLib.calculateDamage(
            weapon,
            armor,
            minimum_damage,
            attackerStrength,
            defenderStrength,
            criticalHitChance,
            entropy
        );

        // G20 Katana does minimum damage against the T2 LVL40 Metal armor
        assertEq(damageResults.totalDamage, 4, "T1 G20 vs T2 G40: 4hp");

        // Same battle but against a magical beast (cloth)
        armor.itemType = Types.ItemType.Magic_or_Cloth;
        damageResults = CombatLib.calculateDamage(
            weapon,
            armor,
            minimum_damage,
            attackerStrength,
            defenderStrength,
            criticalHitChance,
            entropy
        );
        // deals significantly more damage
        assertEq(damageResults.totalDamage, 215, "T1 G20 vs T2 G40: 215hp");
    }

    function test_get_random_level() public pure {
        uint8 adventurerLevel = 1;

        adventurerLevel = 2;
        uint16 minBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 0);
        uint16 maxBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 3);
        assertEq(minBeastLevel, 1, "on lvl2, min beast lvl is 1");
        assertEq(maxBeastLevel, 4, "on lvl2, max beast lvl is 4");

        adventurerLevel = 3;
        minBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 0);
        maxBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 5);
        assertEq(minBeastLevel, 1, "on lvl3, min beast lvl is 1");
        assertEq(maxBeastLevel, 6, "on lvl3, max beast lvl is 6");

        adventurerLevel = 19;
        minBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 0);
        maxBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 37);
        assertEq(minBeastLevel, 1, "on lvl19, min beast lvl is 1");
        assertEq(maxBeastLevel, 38, "on lvl19, max beast lvl is 38");

        adventurerLevel = 20;
        minBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 0);
        maxBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 39);
        assertEq(minBeastLevel, 11, "on lvl20, min beast lvl is 11");
        assertEq(maxBeastLevel, 50, "on lvl20, max beast lvl is 50");

        adventurerLevel = 30;
        minBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 0);
        maxBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 59);
        assertEq(minBeastLevel, 21, "on lvl30, min beast lvl is 21");
        assertEq(maxBeastLevel, 80, "on lvl30, max beast lvl is 80");

        adventurerLevel = 40;
        minBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 0);
        maxBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 79);
        assertEq(minBeastLevel, 41, "on lvl40, min beast lvl is 41");
        assertEq(maxBeastLevel, 120, "on lvl40, max beast lvl is 120");

        adventurerLevel = 50;
        minBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 0);
        maxBeastLevel = CombatLib.getRandomLevel(adventurerLevel, 99);
        assertEq(minBeastLevel, 81, "on lvl50, min beast lvl is 81");
        assertEq(maxBeastLevel, 180, "on lvl50, max beast lvl is 180");
    }

    function test_get_base_reward_overflow() public pure {
        Types.CombatSpec memory combat_spec = Types.CombatSpec({
            itemType: Types.ItemType.Blade_or_Hide,
            tier: Types.Tier.T1,
            level: 1,
            specials: Types.SpecialPowers({special1: 0, special2: 0, special3: 0})
        });

        CombatLib.getBaseReward(combat_spec, 255);
    }

    function test_get_base_reward() public pure {
        // Initialize CombatSpec struct
        Types.CombatSpec memory combat_spec = Types.CombatSpec({
            itemType: Types.ItemType.Blade_or_Hide,
            tier: Types.Tier.T1,
            level: 10,
            specials: Types.SpecialPowers({special1: 0, special2: 0, special3: 0})
        });

        // the xp reward for defeating a T1 level 10 beasts will decrease as the adventurer
        // increases in level
        uint8 adventurerLevel = 1;
        uint16 baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 24, "base reward should be 24");

        adventurerLevel = 5;
        baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 22, "base reward should be 22");

        adventurerLevel = 10;
        baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 20, "base reward should be 20");

        adventurerLevel = 15;
        baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 17, "base reward should be 17");

        adventurerLevel = 20;
        baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 15, "base reward should be 15");

        adventurerLevel = 25;
        baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 12, "base reward should be 12");

        adventurerLevel = 30;
        baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 10, "base reward should be 10");

        adventurerLevel = 35;
        baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 7, "base reward should be 7");

        adventurerLevel = 40;
        baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 5, "base reward should be 5");

        adventurerLevel = 45;
        baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 2, "base reward should be 2");

        adventurerLevel = 50;
        baseReward = CombatLib.getBaseReward(combat_spec, adventurerLevel);
        assertEq(baseReward, 1, "base reward should be 1");
    }

    function test_ability_based_avoid_threat() public pure {
        uint8 adventurerLevel = 10;
        uint8 relevant_stat = 10;
        uint8 rnd = 0;

        // Test case 1: Relevant stat is greater than or equal to adventurer level
        assertTrue(
            CombatLib.abilityBasedAvoidThreat(adventurerLevel, relevant_stat, rnd),
            "Should avoid, stat equals lvl"
        );

        adventurerLevel = 10;
        relevant_stat = 11;
        rnd = 0;
        assertTrue(
            CombatLib.abilityBasedAvoidThreat(adventurerLevel, relevant_stat, rnd),
            "Should avoid, stat exceeds lvl"
        );

        // Test case 2: Relevant stat is less than adventurer level, but avoids threat
        adventurerLevel = 10;
        relevant_stat = 9;
        rnd = 0;
        assertTrue(
            CombatLib.abilityBasedAvoidThreat(adventurerLevel, relevant_stat, rnd),
            "Should avoid, low rnd"
        );

        // Test case 3: Relevant stat is less than adventurer level and fails to avoid threat
        adventurerLevel = 10;
        relevant_stat = 5;
        rnd = 255;
        assertFalse(
            CombatLib.abilityBasedAvoidThreat(adventurerLevel, relevant_stat, rnd),
            "Should not avoid, max rnd"
        );

        // Test case 4: Edge case with minimum values
        adventurerLevel = 1;
        relevant_stat = 1;
        rnd = 0;
        assertTrue(
            CombatLib.abilityBasedAvoidThreat(adventurerLevel, relevant_stat, rnd),
            "Should avoid, min values"
        );

        // Test case 5: Edge case with maximum adventurer level
        adventurerLevel = 255;
        relevant_stat = 31;
        rnd = 128;
        assertFalse(
            CombatLib.abilityBasedAvoidThreat(adventurerLevel, relevant_stat, rnd),
            "Should not avoid, max lvl"
        );

        // Test case 6: Random middle ground test, with odds at 50%
        // 128 is the middle ground for a 50% chance
        adventurerLevel = 50;
        relevant_stat = 25;
        rnd = 128;
        assertFalse(
            CombatLib.abilityBasedAvoidThreat(adventurerLevel, relevant_stat, rnd),
            "Should not avoid, middle ground"
        );
        rnd = 127;
        assertTrue(
            CombatLib.abilityBasedAvoidThreat(adventurerLevel, relevant_stat, rnd),
            "Should avoid, middle ground"
        );
    }
}