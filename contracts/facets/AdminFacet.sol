// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import { LibStorage, WithStorage } from  "../libraries/LibStorage.sol";

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {IERC721} from "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

import "../libraries/Types.sol";
import {LibGameUtils} from "../libraries/LibGameUtils.sol";
import {LibGameEvents} from "../libraries/LibGameEvents.sol";
import {LibGameActions} from "../libraries/LibGameActions.sol";

import "../libraries/beasts/BeastLib.sol";

import "../libraries/loot/LootLib.sol";

import "../libraries/market/MarketLib.sol";

import "../libraries/obstacles/ObstacleLib.sol";

import "../libraries/adventurer/Stats.sol";
import "../libraries/adventurer/Equipment.sol";
import "../libraries/adventurer/Bag.sol";
import "../libraries/adventurer/Bag.sol";
import "../libraries/adventurer/Item.sol";
import "../libraries/adventurer/Adventurer.sol";

import "../libraries/game/IGameEvents.sol";
import "../libraries/game/IGameErrors.sol";
import "../libraries/game/GameConstants.sol";
import {IGameERC721} from "../libraries/game/GameERC721.sol";

import "./interfaces/IAdminFacet.sol";

contract AdventurerFacet is WithStorage, IAdminFacet {
    using SafeERC20 for IERC20;

    using BeastLib for Types.Beast;
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;
    using ObstacleLib for Types.Obstacle;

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

        // new price is the target price (in cents) divided by the current lords price (in cents)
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