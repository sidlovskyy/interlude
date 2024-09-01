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

import "./interfaces/IRandomnessFacet.sol";

contract RandomnessFacet is WithStorage, IRandomnessFacet {
    using SafeERC20 for IERC20;

    using BeastLib for Types.Beast;
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;
    using ObstacleLib for Types.Obstacle;

    function receiveRandomWords(
        address requestorAddress,
        uint64 requestId,
        uint256[] memory randomWords,
        uint256[] memory data
    ) external override {
        // TODO: Review this oracle method. It should be rewritten
        // verify caller is the vrf contract
        if (msg.sender != gs().randomnessContractAddress) revert IGameErrors.CallerIsNotVRFContractError();

        // Verify requestor on mainnet
        // TODO: Figure out how to make this work for test with mock randomness contract
        uint256 chainId = block.chainid;
        if (LibGameUtils._networkSupportsVRF()) {
            if (requestorAddress != address(this)) revert IGameErrors.VRFRequestorInvalidError();
        }

        uint256 rnd = randomWords[0];
        uint256 adventurerId = data[0];
        uint256 isSpecialsEntropy = data[1];

        // get adventurer
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurer(adventurerId);

        if (isSpecialsEntropy == 0) {
            LibGameActions.processNewLevelSeed(
                requestorAddress,
                adventurer,
                adventurerId,
                rnd,
                requestId
            );
        } else {
            LibGameActions.processItemSpecialsSeed(
                adventurer,
                requestorAddress,
                adventurerId,
                rnd,
                requestId
            );
        }

        if (adventurer.mutated) {
            LibGameUtils._saveAdventurer(adventurer, adventurerId);
        }
    }

    // Increase VRF Allowance
    /// @notice Allows an adventurer to increase their VRF allowance.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param amount A uint128 representing the amount of VRF allowance to increase.
    function increaseVRFAllowance(uint256 adventurerId, uint128 amount) external {
        IERC20 ethDispatcher = IERC20(gs().ethAddress);
        ethDispatcher.safeTransferFrom(
            msg.sender,
            address(this),
            amount
        );
        uint128 currentAllowance = gs().playerVrfAllowance[adventurerId];
        gs().playerVrfAllowance[adventurerId] = currentAllowance + amount;
    }

    function getRandomnessAddress() external override view returns (address) {
        return gs().randomnessContractAddress;
    }

    function getPlayerVrfAllowance(uint256 adventurerId) external override view returns (uint128) {
        return gs().playerVrfAllowance[adventurerId];
    }
}