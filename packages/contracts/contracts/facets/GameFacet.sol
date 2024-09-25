// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

import {LibStorage, WithStorage} from  "../libraries/LibStorage.sol";

import {Types} from "../libraries/Types.sol";

import {BeastLib} from "../libraries/beasts/BeastLib.sol";

import {LootLib} from "../libraries/loot/LootLib.sol";

import {AdventurerConstants} from "../libraries/adventurer/constants/AdventurerConstants.sol";
import {AdventurerMetadataLib} from "../libraries/adventurer/AdventurerMeta.sol";
import {AdventurerLib} from "../libraries/adventurer/Adventurer.sol";

import {LibGameUtils} from "../libraries/LibGameUtils.sol";
import {LibGameEvents} from "../libraries/LibGameEvents.sol";
import {LibCommonActions} from "../libraries/LibCommonActions.sol";

import {IGameErrors} from "../libraries/game/IGameErrors.sol";
import {IGameEvents} from "../libraries/game/IGameEvents.sol";
import {IGameERC721} from "../libraries/game/GameERC721.sol";
import {GameConstants, REWARD_DISTRIBUTION} from "../libraries/game/GameConstants.sol";

import {IGameFacet} from "./interfaces/IGameFacet.sol";

contract GameFacet is WithStorage, IGameFacet {
    using SafeERC20 for IERC20;

    using AdventurerLib for Types.Adventurer;

    // ------------------------------------------ //
    // ------------ Impl ------------------------ //
    // ------------------------------------------ //

    /// New Game
    /// @notice Creates a new game of Loot Survivor
    /// @dev Starts a new game of Loot Survivor with the provided weapon and name.
    /// @param clientRewardAddress Address where client rewards should be sent.
    /// @param weapon A uint8 representing the weapon to start the game with. Valid options are: {wand: 12, book: 17, short sword: 46, club: 76}
    /// @param name A string value representing the player's name.
    /// @param delayReveal Whether the game should wait to reveal starting stats till after starter beast is defeated
    /// @return A uint256 representing the adventurer id.
    function newGame(
        address clientRewardAddress,
        uint8 weapon,
        string calldata name,
        bool delayReveal
    ) external returns (uint256) {
        // assert game terminal time has not been reached
        LibGameUtils._assertTerminalTimeNotReached();

        // assert provided weapon
        LibGameUtils._assertValidStarterWeapon(weapon);

        // don't process payment distributions on Katana
        uint256 chainId = block.chainid;
        if (LibGameUtils._networkSupportsVRF()) {
            // process payment for game and distribute rewards
            _processPaymentAndDistributeRewards(clientRewardAddress);

            // Pay Pragma $1 in ETH for VRF services for the game
            _payForVRF();
        }

        // start the game
        return _startGame(weapon, name, delayReveal);
    }

    // ------------------------------------------ //
    // ------------ Internal Functions ---------- //
    // ------------------------------------------ //

    function _paymentTokenDispatcher() internal view returns (IERC20) {
        return IERC20(gs().paymentToken);
    }

    function _calculatePayout(uint128 bp, uint128 price) internal pure returns (uint128) {
        return (bp * price) / 1000;
    }

    /// Get Reward Distribution
    /// @notice Retrieves the reward distribution for the game and emits an event.
    /// @dev This function calculates the reward distribution based on the cost to play and the game count.
    /// @return Rewards The reward distribution for the game.
    function _getRewardDistribution() internal view returns (Types.Rewards memory) {
        uint128 costToPlay = gs().costToPlay;

        Types.Rewards memory rewards = Types.Rewards({
            BIBLIO: _calculatePayout(REWARD_DISTRIBUTION.CREATOR_BP, costToPlay),
            PG: 0,
            CLIENT_PROVIDER: _calculatePayout(REWARD_DISTRIBUTION.CLIENT_PROVIDER_BP, costToPlay),
            FIRST_PLACE: _calculatePayout(REWARD_DISTRIBUTION.FIRST_PLACE_BP, costToPlay),
            SECOND_PLACE: _calculatePayout(REWARD_DISTRIBUTION.SECOND_PLACE_BP, costToPlay),
            THIRD_PLACE: _calculatePayout(REWARD_DISTRIBUTION.THIRD_PLACE_BP, costToPlay)
        });

        // alternate contract rewards between pg and bibio
        // @dev this is functional equivalent to splitting rewards but saves an erc20 transfer
        uint256 gameCount = gs().gameCount;
        if (gameCount % 2 == 1) {
            rewards.PG = rewards.BIBLIO;
            rewards.BIBLIO = 0;
        }

        return rewards;
    }

    /// Pay for VRF
    /// @notice Pays for VRF and emits an event.
    /// @dev This function transfers $1 worth of ETH from the caller to the game contract to cover VRF premiums and gas for callbacks.
    function _payForVRF() internal {
        IERC20 ethDispatcher = IERC20(gs().ethAddress);
        uint128 oneDollarWei = LibGameUtils._dollarToWei(GameConstants.VRF_COST_PER_GAME);

        // transfer $1 worth of ETH from user to game contract to cover VRF premiums and gas for callbacks
        ethDispatcher.safeTransferFrom(msg.sender, address(this), oneDollarWei);
    }

    /// Process Payment and Distribute Rewards
    /// @notice Processes the payment and distributes the rewards to the appropriate addresses.
    /// @dev This function is called when the payment is processed and the rewards are distributed.
    /// @param clientAddress A ContractAddress representing the address of the client.
    function _processPaymentAndDistributeRewards(address clientAddress) internal {
        address caller = msg.sender;
        Types.Leaderboard storage leaderboard = gs().leaderboard;

        // if the third place score is less than the minimum score for payouts
        if (leaderboard.third.xp < GameConstants.MINIMUM_SCORE_FOR_PAYOUTS) {
            // send tokens to PG address
            // @dev this is expected to be a trivial amount and exists to remove incentive to play and die fast
            _paymentTokenDispatcher().safeTransferFrom(caller, gs().pgAddress, gs().costToPlay);
        } else {
            // if payouts are active, calculate rewards
            Types.Rewards memory rewards = _getRewardDistribution();

            address firstPlaceAddress = LibGameUtils._getOwner(gs().leaderboard.first.adventurerId);
            address secondPlaceAddress = LibGameUtils._getOwner(gs().leaderboard.second.adventurerId);
            address thirdPlaceAddress = LibGameUtils._getOwner(gs().leaderboard.third.adventurerId);

            // if client provider is not zero, transfer rewards
            if (rewards.CLIENT_PROVIDER != 0) {
                _paymentTokenDispatcher().safeTransferFrom(caller, clientAddress, rewards.CLIENT_PROVIDER);
            }

            if (rewards.BIBLIO != 0) {
                _paymentTokenDispatcher().safeTransferFrom(caller, gs().daoAddress, rewards.BIBLIO);
            }

            // if pg is not zero, transfer rewards
            if (rewards.PG != 0) {
                _paymentTokenDispatcher().safeTransferFrom(caller, gs().pgAddress, rewards.PG);
            }

            // if first place is not zero, transfer rewards
            if (rewards.FIRST_PLACE != 0) {
                _paymentTokenDispatcher().safeTransferFrom(caller, firstPlaceAddress, rewards.FIRST_PLACE);
            }

            // if second place is not zero, transfer rewards
            if (rewards.SECOND_PLACE != 0) {
                _paymentTokenDispatcher().safeTransferFrom(caller, secondPlaceAddress, rewards.SECOND_PLACE);
            }

            // if third place is not zero, transfer rewards
            if (rewards.THIRD_PLACE != 0) {
                _paymentTokenDispatcher().safeTransferFrom(caller, thirdPlaceAddress, rewards.THIRD_PLACE);
            }

            // emit event
            LibGameEvents._eventRewardDistribution(rewards, leaderboard, clientAddress);
        }
    }

    /// Start Game
    /// @notice Starts a new game and emits an event.
    /// @dev This function is called when a new game is started.
    /// @param weapon A uint8 representing the weapon for the adventurer.
    /// @param name A bytes32 representing the name of the adventurer.
    /// @return A uint256 representing the adventurer id.
    function _startGame(
        uint8 weapon,
        string calldata name,
        bool delayStatReveal
    ) internal returns (uint256) {
        // increment adventurer id (first adventurer is id 1)
        uint256 adventurerId = gs().gameCount + 1;

        // generate a new adventurer using the provided started weapon
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(weapon);

        // create meta data for the adventurer
        Types.AdventurerMetadata memory adventurerMeta = AdventurerMetadataLib.newAdventurer(
            uint64(block.timestamp),
            delayStatReveal
        );

        IGameEvents.BattleDetails memory beastBattleDetails = _starterBeastAmbush(
            adventurer,
            adventurerId,
            weapon
        );

        // if we're not running on Katana, request randomness from VRF as soon as game starts
        uint256 chainId = block.chainid;
        if (!delayStatReveal && LibGameUtils._networkSupportsVRF()) {
            LibCommonActions._requestRandomness(uint64(adventurerId), adventurerId, 0);
        }

        // increment the adventurer id counter
        gs().gameCount = adventurerId;

        // store the original minter of the adventurer
        gs().adventurerMinter[adventurerId] = msg.sender;

        // mint erc721 token to wrap the game
        gs().erc721.mint(msg.sender, adventurerId);

        // emit events
        LibGameEvents._eventStartGame(
            adventurer,
            adventurerId,
            adventurerMeta,
            name
        );
        LibGameEvents._eventAmbushedByBeast(
            adventurer,
            adventurerId,
            beastBattleDetails
        );

        // save adventurer details
        LibGameUtils._saveAdventurerName(adventurerId, name);
        LibGameUtils._saveAdventurerMetadata(adventurerId, adventurerMeta);
        LibGameUtils._saveAdventurerNoBoosts(adventurer, adventurerId);

        // return the adventurer id
        return adventurerId;
    }

    /// Starter Beast Ambush
    /// @notice Simulates a beast ambush for the adventurer and returns the battle details.
    /// @dev This function simulates a beast ambush for the adventurer and returns the battle details.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param startingWeapon A uint8 representing the starting weapon for the adventurer.
    /// @return BattleDetails The battle details for the ambush.
    function _starterBeastAmbush(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 startingWeapon
    ) internal pure returns (IGameEvents.BattleDetails memory) {
        uint32 beastSeed = uint32(adventurerId % AdventurerConstants.TWO_POW_32);

        // generate starter beast which will have weak armor against the adventurers starter weapon
        Types.Beast memory starterBeast = BeastLib.getStarterBeast(
            LootLib.getType(startingWeapon), beastSeed
        );

        // spoof a beast ambush by deducting health from the adventurer
        adventurer.decreaseHealth(GameConstants.STARTER_BEAST_ATTACK_DAMAGE);

        // return battle details
        return IGameEvents.BattleDetails({
            seed: beastSeed,
            id: starterBeast.id,
            beastSpecs: starterBeast.combatSpec,
            damage: GameConstants.STARTER_BEAST_ATTACK_DAMAGE,
            criticalHit: false,
            location: 2
        });
    }

    function _aliveNoBeastNoUpgrades(Types.Adventurer memory self) internal pure returns (bool) {
        return self.health != 0 && self.beastHealth == 0 && self.statUpgradesAvailable == 0;
    }

    // ------------------------------------------ //
    // ------------ Helper Functions ------------ //
    // ------------------------------------------ //

    /// Get VRF Max Callback Fee
    /// @notice Gets the maximum VRF callback fee based on the chain ID.
    /// @dev This function is called when the maximum VRF callback fee is needed.
    /// @return A uint128 representing the maximum VRF callback fee.
    function getVrfMaxCallbackFee() internal view returns (uint128) {
        if (block.chainid == GameConstants.MAINNET_CHAIN_ID) {
            return LibGameUtils._dollarToWei(GameConstants.VRF_MAX_CALLBACK_MAINNET);
        } else if (block.chainid == GameConstants.SEPOLIA_CHAIN_ID) {
            return LibGameUtils._dollarToWei(GameConstants.VRF_MAX_CALLBACK_TESTNET);
        } else {
            revert IGameErrors.VRFIsNotSupportedError();
        }
    }
}