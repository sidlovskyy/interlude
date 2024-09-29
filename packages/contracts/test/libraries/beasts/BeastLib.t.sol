// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {BeastId, BeastSettings} from  "../../../contracts/libraries/beasts/BeastConstants.sol";
import {BeastLib} from  "../../../contracts/libraries/beasts/BeastLib.sol";

contract BeastLibTest is Test {
    function test_get_tier_unknown_id() public pure {
        assertTrue(BeastLib.getTier(BeastId.MAX_ID + 1) == Types.Tier.T5, "unknown id gets T5");
    }

    function test_get_tier_max_value() public pure {
        assertTrue(BeastLib.getTier(255) == Types.Tier.T5, "should be unknown / T5");
    }

    function test_get_tier() public pure {
        Types.Tier warlock_tier = BeastLib.getTier(BeastId.Warlock);
        assertTrue(warlock_tier == Types.Tier.T1, "Warlock should be T1");

        Types.Tier juggernaut_tier = BeastLib.getTier(BeastId.Juggernaut);
        assertTrue(juggernaut_tier == Types.Tier.T2, "Juggernaut should be T2");

        Types.Tier pegasus_tier = BeastLib.getTier(BeastId.Pegasus);
        assertTrue(pegasus_tier == Types.Tier.T3, "Pegasus should be T3");

        Types.Tier goblin_tier = BeastLib.getTier(BeastId.Goblin);
        assertTrue(goblin_tier == Types.Tier.T4, "Goblin should be T4");

        Types.Tier bear_tier = BeastLib.getTier(BeastId.Bear);
        assertTrue(bear_tier == Types.Tier.T5, "Bear should be T5");
    }

    function test_get_type_invalid_id() public pure {
        assertTrue(BeastLib.getType(BeastId.MAX_ID + 1) == Types.ItemType.None, "unknown id is Type None");
    }

    function test_get_type_zero() public pure {
        assertTrue(BeastLib.getType(BeastId.MAX_ID + 1) == Types.ItemType.None, "zero is unknown / Type None");
    }

    function test_get_type_max_value() public pure {
        assertTrue(BeastLib.getType(255) == Types.ItemType.None, "max is unknown / Type None");
    }

    function test_get_type() public pure {
        Types.ItemType warlockType = BeastLib.getType(BeastId.Warlock);
        assertTrue(warlockType == Types.ItemType.Magic_or_Cloth, "Warlock is magical");

        Types.ItemType juggernautType = BeastLib.getType(BeastId.Juggernaut);
        assertTrue(juggernautType == Types.ItemType.Bludgeon_or_Metal, "Juggernaut is a brute");

        Types.ItemType pegasusType = BeastLib.getType(BeastId.Pegasus);
        assertTrue(pegasusType == Types.ItemType.Blade_or_Hide, "Pegasus is a hunter");

        Types.ItemType goblinType = BeastLib.getType(BeastId.Goblin);
        assertTrue(goblinType == Types.ItemType.Magic_or_Cloth, "Goblin is magical");

        Types.ItemType bearType = BeastLib.getType(BeastId.Bear);
        assertTrue(bearType == Types.ItemType.Blade_or_Hide, "Bear is a hunter");
    }

    function test_get_level() public pure {
        uint8 adventurerLevel = 1;

        // at level 1, we'll get a beast with level 1 or 2
        assertEq(BeastLib.getLevel(adventurerLevel, 0), 1, "lvl should equal advr lvl");
        assertEq(BeastLib.getLevel(adventurerLevel, 1), 2, "lvl should equal advr lvl");
        assertEq(BeastLib.getLevel(adventurerLevel, 2), 3, "lvl should equal advr lvl");
        assertEq(BeastLib.getLevel(adventurerLevel, 3), 1, "lvl should equal advr lvl");

        // advance adventurer to level 4
        adventurerLevel = 4;
        assertEq(BeastLib.getLevel(adventurerLevel, 0), 1, "beast lvl should be 1");
        assertEq(BeastLib.getLevel(adventurerLevel, 1), 2, "beast lvl should be 2");
        assertEq(BeastLib.getLevel(adventurerLevel, 2), 3, "beast lvl should be 3");
        assertEq(BeastLib.getLevel(adventurerLevel, 3), 4, "beast lvl should be 4");
        assertEq(BeastLib.getLevel(adventurerLevel, 4), 5, "beast lvl should be 5");
        assertEq(BeastLib.getLevel(adventurerLevel, 5), 6, "beast lvl should be 6");
        assertEq(BeastLib.getLevel(adventurerLevel, 6), 7, "beast lvl should be 7");
        assertEq(BeastLib.getLevel(adventurerLevel, 7), 8, "beast lvl should be 8");
        assertEq(BeastLib.getLevel(adventurerLevel, 8), 9, "beast lvl should be 9");
        assertEq(BeastLib.getLevel(adventurerLevel, 9), 10, "beast lvl should be 10");
        assertEq(BeastLib.getLevel(adventurerLevel, 10), 11, "beast lvl should be 11");
        assertEq(BeastLib.getLevel(adventurerLevel, 11), 12, "beast lvl should be 12");

        // verify we rollover back to 1 for our lvl4 adventurer
        assertEq(BeastLib.getLevel(adventurerLevel, 12), 1, "beast lvl should be 1");
    }

    function test_get_starting_health() public pure {
        uint8 adventurerLevel = 1;

        // test level 1 adventurer
        assertEq(BeastLib.getStartingHealth(adventurerLevel, 0), 11, "minimum beast health is 11");

        // test with adventurer at 4x difficulty cliff
        // entropy 0 gives us minimum beast health
        adventurerLevel = 12;
        assertEq(BeastLib.getStartingHealth(adventurerLevel, 0), 11, "beast health should be 11");

        // test upper end up beast health at 4x difficulty cliff
        assertEq(BeastLib.getStartingHealth(adventurerLevel, 74), 85, "beast health should be 85");

        // test extremes
        adventurerLevel = 255; // max uint8
        assertEq(BeastLib.getStartingHealth(adventurerLevel, 1022), BeastSettings.MAXIMUM_HEALTH, "beast health should be max");
    }

    function test_get_beast_id() public pure {
        uint32 zeroCheck = 0;
        uint8 beastId = BeastLib.getBeastId(zeroCheck);
        assertTrue(beastId != 0, "beast should not be zero");
        assertTrue(beastId <= BeastId.MAX_ID, "beast higher than max beast id");

        uint8 maxBeastId = BeastId.MAX_ID;
        beastId = BeastLib.getBeastId(maxBeastId);
        assertTrue(beastId != 0, "beast should not be zero");
        assertTrue(beastId <= BeastId.MAX_ID, "beast higher than max beast id");

        uint8 aboveMaxBeastId = BeastId.MAX_ID + 1;
        beastId = BeastLib.getBeastId(aboveMaxBeastId);
        assertTrue(beastId != 0, "beast should not be zero");
        assertTrue(beastId <= BeastId.MAX_ID, "beast higher than max beast id");
    }

    function test_get_gold_reward() public pure {
        Types.Beast memory beast = Types.Beast({
            id: 1,
            startingHealth: 100,
            combatSpec: Types.CombatSpec({
            tier: Types.Tier.T1,
            itemType: Types.ItemType.Magic_or_Cloth,
            level: 1,
            specials: Types.SpecialPowers({special1: 3, special2: 1, special3: 2})
        })
        });

        uint16 goldReward = BeastLib.getGoldReward(beast);
        assertEq(goldReward, 2, "gold reward should be 2");

        // Increase beast to level 10
        beast.combatSpec.level = 10;
        goldReward = BeastLib.getGoldReward(beast);
        assertEq(goldReward, 25, "gold reward should be 25");

        // Increase beast to level 15
        beast.combatSpec.level = 15;
        goldReward = BeastLib.getGoldReward(beast);
        assertEq(goldReward, 37, "gold reward should be 37");

        // Increase beast to level 20
        beast.combatSpec.level = 20;
        goldReward = BeastLib.getGoldReward(beast);
        assertEq(goldReward, 50, "gold reward should be 50");
    }

    function test_get_critical_hit_chance_no_ambush() public pure {
        uint8 adventurerLevel = 10;
        bool isAmbush = false;
        uint8 chance = BeastLib.getCriticalHitChance(adventurerLevel, isAmbush);
        uint8 expectedChance = adventurerLevel * BeastSettings.CRITICAL_HIT_LEVEL_MULTIPLIER;
        assertEq(chance, expectedChance, "crit hit chance no ambush");
    }

    function test_get_critical_hit_chance_with_ambush() public pure {
        uint8 adventurerLevel = 10;
        bool isAmbush = true;
        uint8 chance = BeastLib.getCriticalHitChance(adventurerLevel, isAmbush);
        uint8 expectedChance = adventurerLevel * BeastSettings.CRITICAL_HIT_AMBUSH_MULTIPLIER;
        assertEq(chance, expectedChance, "crit hit chance for ambush");
    }

    function test_get_critical_hit_chance_cap() public pure {
        uint8 adventurerLevel = 105;
        bool isAmbush = true;
        uint8 chance = BeastLib.getCriticalHitChance(adventurerLevel, isAmbush);
        assertEq(chance, 100, "crit hit exceeded 100");
    }

    function test_get_critical_hit_chance_no_ambush_cap() public pure {
        uint8 adventurerLevel = 105;
        bool isAmbush = false;
        uint8 chance = BeastLib.getCriticalHitChance(adventurerLevel, isAmbush);
        assertEq(chance, 100, "crit hit ambush exceeded 100");
    }

    function test_get_critical_hit_chance_mul_overflow() public pure {
        uint8 adventurerLevel = 255;
        bool isAmbush = false;
        uint8 chance = BeastLib.getCriticalHitChance(adventurerLevel, isAmbush);
        assertEq(chance, 100, "crit hit ambush exceeded 100");
    }
}