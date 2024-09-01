// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../../libraries/adventurer/Adventurer.sol";
import "../../libraries/adventurer/AdventurerMeta.sol";
import "../../libraries/adventurer/Stats.sol";
import "../../libraries/adventurer/Bag.sol";
import "../../libraries/adventurer/Item.sol";
import "../../libraries/market/MarketLib.sol";

interface IItemsFacet {
    function equip(uint256 adventurerId, uint8[] calldata items) external;

    function drop(uint256 adventurerId, uint8[] calldata items) external;
}