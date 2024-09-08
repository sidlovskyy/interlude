// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Types} from "../../libraries/Types.sol";

interface IInfoFacet {
    function getGameCount() external view returns (uint256);

    function getDaoAddress() external view returns (address);

    function getPgAddress() external view returns (address);

    function getLordsAddress() external view returns (address);

    function getLeaderboard() external view returns (Types.Leaderboard memory);

    function getCostToPlay() external view returns (uint128);

    function getErc721Address() external view returns (address);
}