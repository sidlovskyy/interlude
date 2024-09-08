// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import {CombatLib} from  "../../../contracts/libraries/combat/CombatLib.sol";

contract CombatLibTest is Test {
    function test_get_enemy_starting_health_new() public pure {
        uint16 enemyStartingHealth = CombatLib.getRandomStartingHealth(1, 0);
        assertEq(enemyStartingHealth, 11);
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
        // TODO: Fix this one
        // assertEq(CombatLib.getLevelFromXp(65535), 255, "XP 65535 should return Level 255");
    }
}