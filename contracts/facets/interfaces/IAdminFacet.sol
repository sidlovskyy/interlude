// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IAdminFacet {
    function updateCostToPlay() external returns (uint128);
}