// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../LootLib.sol";

contract TestLootLib {
    function getItem(uint8 id) public pure returns (Loot memory) {
        return LootLib.getItem(id);
    }

    function getSpecials(
        uint8 id,
        uint8 greatness,
        uint16 seed
    ) external pure returns (SpecialPowers memory) {
        return LootLib.getSpecials(id, greatness, seed);
    }
}
