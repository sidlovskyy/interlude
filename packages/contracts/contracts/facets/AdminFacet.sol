// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {LibStorage, WithStorage} from  "../libraries/LibStorage.sol";

import {IGameErrors} from "../libraries/game/IGameErrors.sol";
import {IGameEvents} from "../libraries/game/IGameEvents.sol";

import {GameConstants} from "../libraries/game/GameConstants.sol";
import {LibGameEvents} from "../libraries/LibGameEvents.sol";

import {IAdminFacet} from "./interfaces/IAdminFacet.sol";

contract AdminFacet is WithStorage, IAdminFacet {
    /// Update Cost to Play
    /// @notice Updates the cost to play the game based on the current price of LORDS.
    /// @dev This function fetches the current price of LORDS from the oracle and recalculates the cost to play the game.
    /// @return The new cost to play the game in uint128.
    function updateCostToPlay() external returns (uint128) {
        uint256 previousPrice = gs().costToPlay;
        address oracleAddress = gs().oracleAddress;
        // TODO: Change this one, it's wrong
        uint256 lordsPrice = _getAssetPriceMedian(oracleAddress, keccak256(abi.encodePacked(GameConstants.PRAGMA_LORDS_KEY)));

        // target price is the target price in cents * 10^8 because pragma uses 8 decimals for LORDS price
        uint256 targetPrice = GameConstants.TARGET_PRICE_USD_CENTS * 1e8;

        // new price is the target price (in cents) divided by the current paymentToken price (in cents)
        uint128 newPrice = uint128((targetPrice / (lordsPrice * 100)) * 1e18);

        gs().costToPlay = newPrice;
        emit IGameEvents.PriceChangeEvent(previousPrice, newPrice, lordsPrice, msg.sender);

        return newPrice;
    }

    // ------------------------------------------ //
    // ------------ Internal Functions ---------- //
    // ------------------------------------------ //

    /// Get Asset Price Median
    /// @notice Retrieves the median price of an asset from the Pragma Oracle.
    /// @dev This function fetches the median price of an asset from the Pragma Oracle.
    /// @param oracleAddress A ContractAddress representing the address of the Pragma Oracle.
    /// @param asset A DataType representing the asset to retrieve the price for.
    /// @return A uint128 representing the median price of the asset.
    function _getAssetPriceMedian(address oracleAddress, bytes32 asset) internal pure returns (uint128) {
        // TODO: Implement oracle here
        uint128 price = 1;
        if (price <= 0) revert IGameErrors.PriceFetchingError();
        return price;
    }
}