// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../CombatLib.sol";

contract TestCombatLib {
    function getRandomStartingHealth(
        uint8 adventurerLevel,
        uint16 seed
    ) public pure returns (uint16) {
        return CombatLib.getRandomStartingHealth(adventurerLevel, seed);
    }

    function getLevelFromXp(uint16 xp) public pure returns (uint8) {
        return CombatLib.getLevelFromXp(xp);
    }
}