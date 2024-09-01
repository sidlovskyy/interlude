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

import {LibCommonActions} from "./LibCommonActions.sol";

library LibAdventurerActions {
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


    /// Process Level Up
    /// @notice Processes the level up event and returns the adventurer.
    /// @dev This function is called when the adventurer levels up.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param previousLevel A uint8 representing the previous level of the adventurer.
    /// @param newLevel A uint8 representing the new level of the adventurer.
    function _processLevelUp(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 previousLevel,
        uint8 newLevel
    ) public {
        uint64 currentLevelSeed = LibGameUtils._getLevelSeed(adventurerId);

        // if adventurer is leveling up from the starter beast
        if (previousLevel == 1) {
            // emit leveled up event
            LibGameEvents._eventAdventurerLeveledUp(adventurer, adventurerId, previousLevel, newLevel);

            // if the network we're running on supports vrf
            if (LibGameUtils._networkSupportsVRF()) {
                // else contract is running on mainnet or sepolia
                // check to see if we have vrf seed for the next level
                if (currentLevelSeed != 0) {
                    // process initial entropy which will reveal starting stats and emit starting market
                    LibCommonActions._revealStartingStats(adventurer, adventurerId, currentLevelSeed);
                    // emit UpgradesAvailable event
                    LibGameEvents._eventUpgradesAvailable(adventurer, adventurerId);
                } else {
                    // if we're leveling up from the starter beast and we don't have starting entropy yet
                    // it may be because we didn't request it due to the player setting the delay_stat_reveal option
                    bool delayStatReveal = LibGameUtils._loadAdventurerMetadata(adventurerId).delayStatReveal;
                    if (delayStatReveal) {
                        // if so, request vrf
                        LibCommonActions._requestRandomness(uint64(adventurerId), adventurerId, 0);
                    }
                }
            } else {
                // generate local randomness instead of requesting vrf
                processNewLevelSeed(
                    address(this),
                    adventurer,
                    adventurerId,
                    AdventurerLib.getSimpleEntropy(adventurer.xp, adventurerId),
                    0
                );
            }
        } else if (newLevel > previousLevel) {
            // if this is any level up beyond the starter beast
            if (LibGameUtils._networkSupportsVRF()) {
                // zero out level seed to freeze game state till vrf comes back
                LibGameUtils._setLevelSeed(adventurerId, 0);

                // request new entropy
                LibCommonActions._requestRandomness(currentLevelSeed, adventurerId, 0);

                // emit RequestedLevelSeed event to let clients know the contract is fetching new entropy
                LibGameEvents._eventRequestedLevelSeed(adventurerId, currentLevelSeed);
            } else {
                // if contract is running on katana, we don't do full vrf, and instead use basic entropy which is hash of adventurer id and xp
                processNewLevelSeed(
                    address(this),
                    adventurer,
                    adventurerId,
                    AdventurerLib.getSimpleEntropy(adventurer.xp, adventurerId),
                    0
                );
            }

            // emit the leveled up event
            LibGameEvents._eventAdventurerLeveledUp(adventurer, adventurerId, previousLevel, newLevel);
        }
    }

    /// Process Adventurer Death
    /// @notice Processes the death of an adventurer and emits an event.
    /// @dev This function is called when an adventurer dies.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param beastId A uint8 representing the ID of the beast that killed the adventurer.
    /// @param obstacleId A uint8 representing the ID of the obstacle that killed the adventurer.
    function _processAdventurerDeath(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 beastId,
        uint8 obstacleId,
        bool killedByOldAge
    ) public {
        uint64 levelSeed = LibGameUtils._getLevelSeed(adventurerId);
        IGameEvents.AdventurerState memory adventurerState = IGameEvents.AdventurerState({
            owner: LibGameUtils._getOwner(adventurerId),
            adventurerId: adventurerId,
            levelSeed: levelSeed,
            adventurer: adventurer
        });

        IGameEvents.DeathDetails memory deathDetails = IGameEvents.DeathDetails({
            killedByBeast: beastId,
            killedByObstacle: obstacleId,
            killedByOldAge: killedByOldAge
        });

        _setDeathDate(adventurerId);

        LibGameEvents._eventAdventurerDied(adventurerState, deathDetails);

        // and adventurer got a top score
        if (_isTopScore(adventurer.xp)) {
            // update the leaderboard
            _updateLeaderboard(adventurerId, adventurer);
        }
    }

    function _setDeathDate(uint256 adventurerId) internal {
        Types.AdventurerMetadata memory adventurerMeta = gs().adventurerMeta[adventurerId];
        adventurerMeta.deathDate = uint64(block.timestamp);
        gs().adventurerMeta[adventurerId] = adventurerMeta;
    }

    function _isTopScore(uint16 score) internal view returns (bool) {
        return score > gs().leaderboard.third.xp;
    }

    /// Update Leaderboard
    /// @notice Updates the leaderboard and emits an event.
    /// @dev This function is called when the leaderboard is updated.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param adventurer A reference to the adventurer.
    function _updateLeaderboard(uint256 adventurerId, Types.Adventurer memory adventurer) internal {
        Types.Leaderboard memory leaderboard = gs().leaderboard;

        // create a score struct for the players score
        Types.Score memory playerScore = Types.Score({
            adventurerId: uint64(adventurerId),
            xp: adventurer.xp,
            gold: adventurer.gold
        });

        uint8 playerRank = 0;

        // shift leaderboard based on players placement
        if (playerScore.xp > leaderboard.first.xp) {
            leaderboard.third = leaderboard.second;
            leaderboard.second = leaderboard.first;
            leaderboard.first = playerScore;
            playerRank = 1;
        } else if (playerScore.xp > leaderboard.second.xp) {
            leaderboard.third = leaderboard.second;
            leaderboard.second = playerScore;
            playerRank = 2;
        } else if (playerScore.xp > leaderboard.third.xp) {
            leaderboard.third = playerScore;
            playerRank = 3;
        }

        // store rank at death so this can be used for future onchain fun
        _recordAdventurerRankAtDeath(adventurerId, playerRank);

        // emit new high score event
        LibGameEvents._eventNewHighScore(adventurerId, adventurer, playerRank);

        // save leaderboard
        gs().leaderboard = leaderboard;
    }

    /// Set Adventurer Rank at Death (internal)
    /// @notice Allows an adventurer to set their rank at death.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param rankAtDeath A uint8 representing the rank at death of the adventurer.
    function _recordAdventurerRankAtDeath(uint256 adventurerId, uint8 rankAtDeath) internal {
        Types.AdventurerMetadata memory adventurerMeta = LibGameUtils._loadAdventurerMetadata(adventurerId);
        adventurerMeta.rankAtDeath = rankAtDeath;
        gs().adventurerMeta[adventurerId] = adventurerMeta;
    }

    /// Process VRF Randomness
    /// @notice Processes the randomness for VRF and emits an event.
    /// @dev This function is called when the randomness for VRF is received.
    /// @param requestorAddress A ContractAddress representing the address of the requestor.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A uint256 representing the entropy for the adventurer.
    /// @param requestId A uint64 representing the request ID.
    function processNewLevelSeed(
        address requestorAddress,
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint256 levelSeed,
        uint64 requestId
    ) internal {
        uint64 levelSeedUint64 = uint64(levelSeed % GameConstants.MAX_U64);
        LibGameUtils._setLevelSeed(adventurerId, levelSeedUint64);
        LibGameEvents._eventReceivedLevelSeed(adventurerId, requestorAddress, requestId);

        uint8 adventurerLevel = adventurer.getLevel();

        // If the adventurer is on level 2, they are waiting on this entropy to come in for the market to be available
        if (adventurerLevel == 2) {
            LibCommonActions._revealStartingStats(adventurer, adventurerId, levelSeedUint64);
            LibGameEvents._eventUpgradesAvailable(adventurer, adventurerId);
        }
        else if (adventurerLevel > 2) {
            // emit upgrades available event
            LibGameEvents._eventUpgradesAvailable(adventurer, adventurerId);
        }
    }
}