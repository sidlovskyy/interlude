// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {StatsLib} from  "../../../contracts/libraries/adventurer/Stats.sol";

contract StatsTest is Test {
    using StatsLib for Types.Stats;

    function test_apply_stats_all_positive() public pure {
        Types.Stats memory baseStats = Types.Stats({
            strength: 5,
            dexterity: 5,
            vitality: 5,
            intelligence: 5,
            wisdom: 5,
            charisma: 5,
            luck: 0
        });

        Types.Stats memory applyStats = Types.Stats({
            strength: 2,
            dexterity: 3,
            vitality: 1,
            intelligence: 4,
            wisdom: 2,
            charisma: 3,
            luck: 0
        });

        baseStats.applyStats(applyStats);

        assertEq(baseStats.strength, 7, "strength should be 7");
        assertEq(baseStats.dexterity, 8, "dexterity should be 8");
        assertEq(baseStats.vitality, 6, "vitality should be 6");
        assertEq(baseStats.intelligence, 9, "intelligence should be 9");
        assertEq(baseStats.wisdom, 7, "wisdom should be 7");
        assertEq(baseStats.charisma, 8, "charisma should be 8");
        assertEq(baseStats.luck, 0, "luck should remain 0");
    }

    function test_apply_stats_some_zero() public {
        Types.Stats memory baseStats = Types.Stats({
            strength: 5,
            dexterity: 5,
            vitality: 5,
            intelligence: 5,
            wisdom: 5,
            charisma: 5,
            luck: 0
        });

        Types.Stats memory applyStats = Types.Stats({
            strength: 0,
            dexterity: 3,
            vitality: 0,
            intelligence: 4,
            wisdom: 0,
            charisma: 2,
            luck: 0
        });

        baseStats.applyStats(applyStats);

        assertEq(baseStats.strength, 5, "strength should remain 5");
        assertEq(baseStats.dexterity, 8, "dexterity should be 8");
        assertEq(baseStats.vitality, 5, "vitality should remain 5");
        assertEq(baseStats.intelligence, 9, "intelligence should be 9");
        assertEq(baseStats.wisdom, 5, "wisdom should remain 5");
        assertEq(baseStats.charisma, 7, "charisma should be 7");
        assertEq(baseStats.luck, 0, "luck should remain 0");
    }

    function test_apply_stats_all_zero() public {
        Types.Stats memory baseStats = Types.Stats({
            strength: 5,
            dexterity: 5,
            vitality: 5,
            intelligence: 5,
            wisdom: 5,
            charisma: 5,
            luck: 0
        });

        Types.Stats memory applyStats = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 0,
            luck: 0
        });

        baseStats.applyStats(applyStats);

        assertEq(baseStats.strength, 5, "strength should remain 5");
        assertEq(baseStats.dexterity, 5, "dexterity should remain 5");
        assertEq(baseStats.vitality, 5, "vitality should remain 5");
        assertEq(baseStats.intelligence, 5, "intelligence should remain 5");
        assertEq(baseStats.wisdom, 5, "wisdom should remain 5");
        assertEq(baseStats.charisma, 5, "charisma should remain 5");
        assertEq(baseStats.luck, 0, "luck should remain 0");
    }
}
