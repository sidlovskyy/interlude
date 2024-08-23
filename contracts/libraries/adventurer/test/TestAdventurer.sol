// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../Adventurer.sol";

contract TestAdventurer {
    function createAdventurer(
        uint8 startingItem
    ) public pure returns (AdventurerLib.Adventurer memory) {
        return AdventurerLib.createAdventurer(startingItem);
    }
}