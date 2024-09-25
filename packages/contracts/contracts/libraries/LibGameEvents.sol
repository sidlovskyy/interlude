// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../libraries/LibStorage.sol";

import {Types} from "../libraries/Types.sol";

import {LibGameUtils} from "./LibGameUtils.sol";

import {IGameEvents} from "../libraries/game/IGameEvents.sol";

library LibGameEvents {
    function gs() internal pure returns (GameStorage storage) {
        return LibStorage.gameStorage();
    }

    function gameConstants() internal pure returns (GamesConstants storage) {
        return LibStorage.gameConstants();
    }

    function _eventRewardDistribution(
        Types.Rewards memory rewards,
        Types.Leaderboard storage leaderboard,
        address clientAddress
    ) internal {
        address firstPlaceAddress = LibGameUtils._getOwner(gs().leaderboard.first.adventurerId);
        address secondPlaceAddress = LibGameUtils._getOwner(gs().leaderboard.second.adventurerId);
        address thirdPlaceAddress = LibGameUtils._getOwner(gs().leaderboard.third.adventurerId);

        emit IGameEvents.RewardDistribution(
            IGameEvents.PlayerReward({
                adventurerId: gs().leaderboard.first.adventurerId,
                rank: 1,
                amount: rewards.FIRST_PLACE,
                playerAddress: firstPlaceAddress
            }),
            IGameEvents.PlayerReward({
                adventurerId: gs().leaderboard.second.adventurerId,
                rank: 2,
                amount: rewards.SECOND_PLACE,
                playerAddress: secondPlaceAddress
            }),
            IGameEvents.PlayerReward({
                adventurerId: gs().leaderboard.third.adventurerId,
                rank: 3,
                amount: rewards.THIRD_PLACE,
                playerAddress: thirdPlaceAddress
            }),
            IGameEvents.ClientReward({
                amount: rewards.CLIENT_PROVIDER,
                clientAddress: clientAddress
            }),
            rewards.BIBLIO,
            rewards.PG
        );
    }

    function _eventRequestedLevelSeed(
        uint256 adventurerId,
        uint64 seed
    ) internal {
        emit IGameEvents.RequestedLevelSeed(adventurerId, gs().vrfProviderAddress, seed);
    }

    function _eventReceivedLevelSeed(
        uint256 adventurerId,
        address vrfAddress,
        uint64 requestId
    ) internal {
        uint64 seed = LibGameUtils._getLevelSeed(adventurerId);
        emit IGameEvents.ReceivedLevelSeed(adventurerId, vrfAddress, seed, requestId);
    }

    function _eventRequestedItemSpecialsSeed(
        uint256 adventurerId,
        address vrfAddress
    ) internal {
        emit IGameEvents.RequestedItemSpecialsSeed(adventurerId, vrfAddress);
    }

    function _eventAdventurerUpgraded(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.Bag memory bag,
        Types.Stats memory statUpgrades
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.AdventurerStateWithBag memory adventurerStateWithBag = IGameEvents.AdventurerStateWithBag({
            adventurerState: adventurerState,
            bag: bag
        });
        emit IGameEvents.AdventurerUpgraded(
            adventurerStateWithBag,
            statUpgrades.strength,
            statUpgrades.dexterity,
            statUpgrades.vitality,
            statUpgrades.intelligence,
            statUpgrades.wisdom,
            statUpgrades.charisma
        );
    }

    function _eventStartGame(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.AdventurerMetadata memory adventurerMeta,
        string calldata adventurerName
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.StartGame(
            adventurerState,
            adventurerMeta,
            adventurerName
        );
    }

    function _eventDiscoveredGold(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint16 amount
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.DiscoveredGold(adventurerState, amount);
    }

    function _eventDiscoveredHealth(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint16 amount
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.DiscoveredHealth(adventurerState, amount);
    }

    function _eventDiscoveredLoot(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 itemId
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.DiscoveredLoot(adventurerState, itemId);
    }

    function _eventObstacleEncounter(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        bool dodged,
        IGameEvents.ObstacleDetails memory obstacleDetails
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.ObstacleEvent memory obstacleEvent = IGameEvents.ObstacleEvent({
            adventurerState: adventurerState,
            obstacleDetails: obstacleDetails
        });

        if (dodged) {
            emit IGameEvents.DodgedObstacle(obstacleEvent);
        } else {
            emit IGameEvents.HitByObstacle(obstacleEvent);
        }
    }

    function _eventDiscoveredBeast(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        Types.Beast memory beast
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.DiscoveredBeast(adventurerState, seed, beast.id, beast.combatSpec);
    }

    function _eventAttackedBeast(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        IGameEvents.BattleDetails memory beastBattleDetails
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.AttackedBeast(adventurerState, beastBattleDetails);
    }

    function _eventAttackedByBeast(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        IGameEvents.BattleDetails memory beastBattleDetails
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.AttackedByBeast(adventurerState, beastBattleDetails);
    }

    function _eventAmbushedByBeast(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        IGameEvents.BattleDetails memory beastBattleDetails
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.AmbushedByBeast(adventurerState, beastBattleDetails);
    }

    function _eventSlayedBeast(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        Types.Beast memory beast,
        uint16 damageDealt,
        bool criticalHit,
        uint16 xpEarnedAdventurer,
        uint16 xpEarnedItems,
        uint16 goldEarned
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.SlayedBeast(
            adventurerState,
            seed,
            beast.id,
            beast.combatSpec,
            damageDealt,
            criticalHit,
            xpEarnedAdventurer,
            xpEarnedItems,
            goldEarned
        );
    }

    function _eventFleeFailed(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        Types.Beast memory beast
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.FleeFailed(IGameEvents.FleeEvent(adventurerState, seed, beast.id, beast.combatSpec));
    }

    function _eventFleeSucceeded(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint32 seed,
        Types.Beast memory beast
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.FleeSucceeded(IGameEvents.FleeEvent(adventurerState, seed, beast.id, beast.combatSpec));
    }

    function _eventEquipmentChanged(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.Bag memory bag,
        uint8[] memory equippedItems,
        uint8[] memory baggedItems,
        uint8[] memory droppedItems
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.AdventurerStateWithBag memory adventurerStateWithBag = IGameEvents.AdventurerStateWithBag({
            adventurerState: adventurerState,
            bag: bag
        });

        emit IGameEvents.EquipmentChanged(
            adventurerStateWithBag,
            equippedItems,
            baggedItems,
            droppedItems
        );
    }

    function _eventEquippedItems(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.Bag memory bag,
        uint8[] memory equippedItems,
        uint8[] memory unequippedItems
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.AdventurerStateWithBag memory adventurerStateWithBag = IGameEvents.AdventurerStateWithBag({
            adventurerState: adventurerState,
            bag: bag
        });

        emit IGameEvents.EquippedItems(adventurerStateWithBag, equippedItems, unequippedItems);
    }

    function _eventDroppedItems(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.Bag memory bag,
        uint8[] memory itemIds
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.AdventurerStateWithBag memory adventurerStateWithBag = IGameEvents.AdventurerStateWithBag({
            adventurerState: adventurerState,
            bag: bag
        });

        emit IGameEvents.DroppedItems(adventurerStateWithBag, itemIds);
    }

    function _eventItemsLeveledUp(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.ItemLeveledUp[] memory items
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.ItemsLeveledUp(adventurerState, items);
    }

    function _eventNewHighScore(
        uint256 adventurerId,
        Types.Adventurer memory adventurer,
        uint8 rank
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.NewHighScore(adventurerState, rank);
    }

    function _eventAdventurerDied(
        IGameEvents.AdventurerState memory adventurerState,
        IGameEvents.DeathDetails memory deathDetails
    ) internal {
        emit IGameEvents.AdventurerDied(adventurerState, deathDetails);
    }

    function _eventReceivedItemSpecialsSeed(
        uint256 adventurerId,
        address vrfAddress,
        uint256 seed,
        uint64 requestId
    ) internal {
        emit IGameEvents.ReceivedItemSpecialsSeed(adventurerId, vrfAddress, seed, requestId);
    }

    function _eventAdventurerLeveledUp(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 previousLevel,
        uint8 newLevel
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.AdventurerLeveledUp(adventurerState, previousLevel, newLevel);
    }

    function _eventUpgradesAvailable(
        Types.Adventurer memory adventurer,
        uint256 adventurerId
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        uint8[] memory items = LibGameUtils._getMarket(adventurerId, adventurer.statUpgradesAvailable);
        emit IGameEvents.UpgradesAvailable(adventurerState, items);
    }

    function _eventPurchasedItems(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.Bag memory bag,
        Types.LootWithPrice[] memory purchases
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        IGameEvents.AdventurerStateWithBag memory adventurerStateWithBag = IGameEvents.AdventurerStateWithBag({
            adventurerState: adventurerState,
            bag: bag
        });

        emit IGameEvents.PurchasedItems(adventurerStateWithBag, purchases);
    }

    function _eventPurchasedPotions(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 quantity,
        uint16 cost,
        uint16 health
    ) internal {
        IGameEvents.AdventurerState memory adventurerState = _getAdventurerState(adventurer, adventurerId);
        emit IGameEvents.PurchasedPotions(adventurerState, quantity, cost, health);
    }

    function _getAdventurerState(
        Types.Adventurer memory adventurer,
        uint256 adventurerId
    ) internal view returns(IGameEvents.AdventurerState memory) {
        uint64 levelSeed = LibGameUtils._getLevelSeed(adventurerId);
        IGameEvents.AdventurerState memory adventurerState = IGameEvents.AdventurerState({
            owner: LibGameUtils._getOwner(adventurerId),
            adventurerId: adventurerId,
            levelSeed: levelSeed,
            adventurer: adventurer
        });
        return adventurerState;
    }
}