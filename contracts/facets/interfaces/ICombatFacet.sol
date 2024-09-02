// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface ICombatFacet {
    function attack(uint256 adventurerId, bool toTheDeath) external;

    function flee(uint256 adventurerId, bool toTheDeath) external;
}