// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {LibStorage, WithStorage} from  "../libraries/LibStorage.sol";

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {IERC721} from "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

import "../libraries/Types.sol";
import {LibGameUtils} from "../libraries/LibGameUtils.sol";
import {LibGameEvents} from "../libraries/LibGameEvents.sol";

import "../libraries/game/IGameEvents.sol";
import "../libraries/game/IGameErrors.sol";
import "../libraries/game/GameConstants.sol";
import {IGameERC721} from "../libraries/game/GameERC721.sol";

import "../vendor/libraries/LibDiamond.sol";
import "../vendor/interfaces/IDiamondLoupe.sol";
import "../vendor/interfaces/IERC165.sol";
import "../vendor/interfaces/IERC173.sol";


contract InitFacet is WithStorage {
    using SafeERC20 for IERC20;

    struct InitArgs {
        address lords;
        address ethAddress;
        address dao;
        address pgAddress;
        address collectibleBeasts;
        uint64 terminalTimestamp;
        address randomnessContractAddress;
        uint8 randomnessRotationInterval;
        address oracleAddress;
        address renderContract;
        address erc721Address;
    }

    // Initializer
    // @notice Initializes the contract
    // @param lords The address of the LORDS contract
    // @param ethAddress The address of the ETH contract
    // @param dao The address of the DAO contract
    // @param pgAddress The address of the PG contract
    // @param collectibleBeasts The address of the collectible beasts contract
    // @param terminalTimestamp The timestamp at which the game is terminal
    // @param randomnessContractAddress The address of the randomness contract
    // @param randomnessRotationInterval The interval at which the randomness contract rotates
    // @param oracleAddress The address of the price oracle contract
    // @param previousFirstPlace The address of the previous first place
    // @param previousSecondPlace The address of the previous second place
    // @param previousThirdPlace The address of the previous third place
    function init(InitArgs memory initArgs) external {
        // TODO: Review later on
        LibDiamond.DiamondStorage storage ds = LibDiamond.diamondStorage();
        ds.supportedInterfaces[type(IERC165).interfaceId] = true;
        ds.supportedInterfaces[type(IDiamondCut).interfaceId] = true;
        ds.supportedInterfaces[type(IDiamondLoupe).interfaceId] = true;
        ds.supportedInterfaces[type(IERC173).interfaceId] = true;

        // init storage
        gs().lords = initArgs.lords;
        gs().ethAddress = initArgs.ethAddress;
        gs().dao = initArgs.dao;
        gs().pgAddress = initArgs.pgAddress;
        gs().collectibleBeasts = initArgs.collectibleBeasts;
        gs().terminalTimestamp = initArgs.terminalTimestamp;
        gs().randomnessContractAddress = initArgs.randomnessContractAddress;
        gs().oracleAddress = initArgs.oracleAddress;

        // TODO: Setting offchain uri here for later use, however it is not used in the current implementation
        gs().erc721 = IGameERC721(initArgs.erc721Address);

        // On mainnet, set genesis timestamp to LSV1.0 genesis to preserve same reward distribution schedule for V1.1
        if (block.chainid == GameConstants.MAINNET_CHAIN_ID) {
            // TODO: This is wrong one
            gs().genesisTimestamp = 1699552291;
        } else {
            // on non-mainnet, use the current block timestamp so tests run correctly
            gs().genesisTimestamp = uint64(block.timestamp);
        }

        // set the cost to play
        gs().costToPlay = GameConstants.COST_TO_PLAY;

        // give VRF provider approval for all ETH in the contract since the only
        // reason ETH will be in the contract is to cover VRF costs
        if (LibGameUtils._networkSupportsVRF()) {
            IERC20(gs().ethAddress).approve(gs().randomnessContractAddress, type(uint256).max);
        }
    }
}