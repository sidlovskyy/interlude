// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IItemsFacet {
    function equip(uint256 adventurerId, uint8[] calldata items) external;

    function drop(uint256 adventurerId, uint8[] calldata items) external;
}