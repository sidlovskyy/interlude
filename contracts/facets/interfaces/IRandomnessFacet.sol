// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../../libraries/adventurer/Adventurer.sol";
import "../../libraries/adventurer/AdventurerMeta.sol";
import "../../libraries/adventurer/Stats.sol";
import "../../libraries/adventurer/Bag.sol";
import "../../libraries/adventurer/Item.sol";
import "../../libraries/market/MarketLib.sol";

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

    function getPlayerVrfAllowance(uint256 adventurerId) external view returns (uint128);
}