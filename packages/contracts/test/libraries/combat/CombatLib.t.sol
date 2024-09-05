// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import {CombatLib} from  "../../../contracts/libraries/combat/CombatLib.sol";

contract ContractBTest is Test {
    function test_get_enemy_starting_health_new() public {
        uint16 enemyStartingHealth = CombatLib.getRandomStartingHealth(1, 0);
        assertEq(enemyStartingHealth, 11);
    }
}