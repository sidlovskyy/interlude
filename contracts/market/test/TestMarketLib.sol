// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../MarketLib.sol";

contract TestMarketLib {
    function getAvailableItems(uint64 seed, uint8 marketSize) external pure returns (uint8[] memory) {
        return MarketLib.getAvailableItems(seed, marketSize);
    }

    function isItemAvailable(uint8[] memory inventory, uint8 itemId) external pure returns (bool) {
        return MarketLib.isItemAvailable(inventory, itemId);
    }
}