// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IRandomnessFacet {
    // Game Actions

    function receiveRandomWords(
        address requestorAddress,
        uint64 requestId,
        uint256[] calldata randomWords,
        uint256[] calldata calldata_
    ) external;

    function increaseVRFAllowance(uint256 adventurerId, uint128 amount) external;

    // View Functions

    function getRandomnessAddress() external view returns (address);

    function getAdventurerVrfAllowance(uint256 adventurerId) external view returns (uint128);
}