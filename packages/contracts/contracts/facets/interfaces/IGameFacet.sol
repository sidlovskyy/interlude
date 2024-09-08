// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IGameFacet {
    function newGame(
        address clientRewardAddress,
        uint8 weapon,
        string calldata name,
        bool delayReveal
    ) external returns (uint256);
}