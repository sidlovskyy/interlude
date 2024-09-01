// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../../libraries/adventurer/Adventurer.sol";
import "../../libraries/adventurer/AdventurerMeta.sol";
import "../../libraries/adventurer/Stats.sol";
import "../../libraries/adventurer/Bag.sol";
import "../../libraries/adventurer/Item.sol";
import "../../libraries/market/MarketLib.sol";

interface IGameFacet {
    // Game Actions

    function newGame(
        address clientRewardAddress,
        uint8 weapon,
        bytes32 name,
        bool delayReveal
    ) external returns (uint256);

    function updateCostToPlay() external returns (uint128);

    // View Functions

    function getGameCount() external view returns (uint256);

    function getDaoAddress() external view returns (address);

    function getPgAddress() external view returns (address);

    function getLordsAddress() external view returns (address);

    function getLeaderboard() external view returns (Types.Leaderboard memory);

    function getCostToPlay() external view returns (uint128);
}