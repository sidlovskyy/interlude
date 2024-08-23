// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../combat/CombatTypes.sol";

struct Beast {
    uint8 id;
    uint16 startingHealth;
    CombatSpec combatSpec;
}
