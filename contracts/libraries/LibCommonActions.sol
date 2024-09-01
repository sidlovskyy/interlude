// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./LibStorage.sol";
import "./LibGameUtils.sol";
import "./LibGameEvents.sol";

import "./Types.sol";

import "./beasts/BeastLib.sol";

import "./loot/LootLib.sol";

import "./market/MarketLib.sol";

import "./obstacles/ObstacleLib.sol";

import "./adventurer/Stats.sol";
import "./adventurer/Equipment.sol";
import "./adventurer/Bag.sol";
import "./adventurer/Bag.sol";
import "./adventurer/Item.sol";
import "./adventurer/Adventurer.sol";

import "./game/GameConstants.sol";
import "./game/IGameEvents.sol";

library LibCommonActions {
    using BeastLib for Types.Beast;
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;
    using ObstacleLib for Types.Obstacle;

    function gs() internal pure returns (GameStorage storage) {
        return LibStorage.gameStorage();
    }

    function gameConstants() internal pure returns (GamesConstants storage) {
        return LibStorage.gameConstants();
    }

    /// Request Randomness
    /// @notice Requests randomness for the adventurer and emits an event.
    /// @dev This function is called when the randomness for VRF is received.
    /// @param seed A uint64 representing the seed for the randomness.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param itemSpecials A uint8 representing the item specials.
    function _requestRandomness(
        uint64 seed,
        uint256 adventurerId,
        uint8 itemSpecials
    ) internal {
        // TODO: Implement oracle here
//        address randomnessAddress = gs().randomnessContractAddress;
//
//
//        // Request the randomness
//        IRandomness randomnessDispatcher = IRandomness(randomnessAddress);
//
//        // Get base vrf callback fee
//        uint128 maxCallbackFeeBase = _getVrfMaxCallbackFee();

        // Get adventurer specific vrf callback fee
        uint128 playerVrfAllowance = gs().playerVrfAllowance[adventurerId];

//        // Calculate total callback fee
//        uint128 maxCallbackFeeTotal = maxCallbackFeeBase + playerVrfAllowance;
//
//        bytes memory requestData = abi.encode(adventurerId, uint256(itemSpecials));
//
//        // Request the randomness
//        randomnessDispatcher.requestRandom(
//            seed,
//            address(this),
//            maxCallbackFeeTotal,
//            PRAGMA_PUBLISH_DELAY,
//            PRAGMA_NUM_WORDS,
//            requestData
//        );

        // zero out player vrf allowance
        if (playerVrfAllowance != 0) {
            gs().playerVrfAllowance[adventurerId] = 0;
        }
    }

    /// Process Starting Entropy
    /// @notice Processes the starting entropy for the adventurer and emits an event.
    /// @dev This function is called when the starting entropy for the adventurer is received.
    /// @param adventurer A reference to the Adventurer object.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A u64 representing the level seed for the adventurer.
    function _revealStartingStats(Types.Adventurer memory adventurer, uint256 adventurerId, uint64 levelSeed) internal pure {
        // reveal and apply starting stats
        adventurer.stats = StatsLib.generateStartingStats(levelSeed);

        // increase adventurer's health for any vitality they received
        uint16 maxHealth = AdventurerLib.getMaxHealth(adventurer.stats);
        adventurer.health += maxHealth - AdventurerConstants.STARTING_HEALTH;

        // flag adventurer as mutated so it gets saved at end of execution
        adventurer.mutated = true;
    }
}