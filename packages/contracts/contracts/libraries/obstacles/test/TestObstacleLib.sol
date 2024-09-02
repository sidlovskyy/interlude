// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../../combat/CombatLib.sol";

import "../ObstacleLib.sol";

contract TestObstacleLib {
    function getTier(uint8 id) public pure returns (Types.Tier) {
        return ObstacleLib.getTier(id);
    }

    function getType(uint8 id) public pure returns (Types.ItemType) {
        return ObstacleLib.getType(id);
    }
}
