// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../combat/CombatTypes.sol";

struct Loot {
    uint8 id;
    Tier tier;
    ItemType itemType;
    Slot slot;
}
