// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../combat/CombatTypes.sol";

import "../market/MarketLib.sol";

import "../adventurer/Adventurer.sol";
import "../adventurer/AdventurerMeta.sol";

interface IGameEvents {
    struct AdventurerState {
        address owner;
        uint256 adventurerId;
        uint64 levelSeed;
        AdventurerLib.Adventurer adventurer;
    }

    struct AdventurerStateWithBag {
        AdventurerState adventurerState;
        BagLib.Bag bag;
    }

    struct ObstacleDetails {
        uint8 id;
        uint16 level;
        uint16 damageTaken;
        uint8 damageLocation;
        bool criticalHit;
        uint16 adventurerXpReward;
        uint16 itemXpReward;
    }

    struct BattleDetails {
        uint32 seed;
        uint8 id;
        CombatSpec beastSpecs;
        uint16 damage;
        bool criticalHit;
        uint8 location;
    }

    struct FleeEvent {
        AdventurerState adventurerState;
        uint32 seed;
        uint8 id;
        CombatSpec beastSpecs;
    }

    struct DeathDetails {
        uint8 killedByBeast;
        uint8 killedByObstacle;
        bool killedByOldAge;
    }

    struct PlayerReward {
        uint256 adventurerId;
        uint8 rank;
        uint256 amount;
        address playerAddress;
    }

    struct ClientReward {
        uint256 amount;
        address clientAddress;
    }

    struct ObstacleEvent {
        AdventurerState adventurerState;
        ObstacleDetails obstacleDetails;
    }

    event StartGame(
        AdventurerState adventurerState,
        AdventurerMetadata adventurerMeta,
        bytes32 adventurerName,
        address customRenderer
    );

    event DiscoveredGold(AdventurerState adventurerState, uint16 amount);
    event DiscoveredHealth(AdventurerState adventurerState, uint16 amount);
    event DiscoveredLoot(AdventurerState adventurerState, uint8 itemId);
    event DodgedObstacle(ObstacleEvent obstacleEvent);
    event HitByObstacle(ObstacleEvent obstacleEvent);
    event DiscoveredBeast(
        AdventurerState adventurerState,
        uint32 seed,
        uint8 id,
        CombatSpec beastSpecs
    );

    event AmbushedByBeast(AdventurerState adventurerState, BattleDetails beastBattleDetails);
    event AttackedBeast(AdventurerState adventurerState, BattleDetails beastBattleDetails);
    event AttackedByBeast(AdventurerState adventurerState, BattleDetails beastBattleDetails);

    event SlayedBeast(
        AdventurerState adventurerState,
        uint32 seed,
        uint8 id,
        CombatSpec beastSpecs,
        uint16 damageDealt,
        bool criticalHit,
        uint16 xpEarnedAdventurer,
        uint16 xpEarnedItems,
        uint16 goldEarned
    );

    event FleeFailed(FleeEvent fleeEvent);
    event FleeSucceeded(FleeEvent fleeEvent);

    event PurchasedPotions(
        AdventurerState adventurerState,
        uint8 quantity,
        uint16 cost,
        uint16 health
    );

    event PurchasedItems(
        AdventurerStateWithBag adventurerStateWithBag,
        LootWithPrice[] purchases
    );

    event EquipmentChanged(
        AdventurerStateWithBag adventurerStateWithBag,
        uint8[] equippedItems,
        uint8[] baggedItems,
        uint8[] droppedItems
    );

    event EquippedItems(
        AdventurerStateWithBag adventurerStateWithBag,
        uint8[] equippedItems,
        uint8[] unequippedItems
    );

    event DroppedItems(
        AdventurerStateWithBag adventurerStateWithBag,
        uint8[] itemIds
    );

    event ItemsLeveledUp(
        AdventurerState adventurerState,
        EquipmentLib.ItemLeveledUp[] items
    );

    event NewHighScore(
        AdventurerState adventurerState,
        uint8 rank
    );

    event AdventurerDied(
        AdventurerState adventurerState,
        DeathDetails deathDetails
    );

    event AdventurerLeveledUp(
        AdventurerState adventurerState,
        uint8 previousLevel,
        uint8 newLevel
    );

    event UpgradesAvailable(
        AdventurerState adventurerState,
        uint8[] items
    );

    event AdventurerUpgraded(
        AdventurerStateWithBag adventurerStateWithBag,
        uint8 strengthIncrease,
        uint8 dexterityIncrease,
        uint8 vitalityIncrease,
        uint8 intelligenceIncrease,
        uint8 wisdomIncrease,
        uint8 charismaIncrease
    );

    event RewardDistribution(
        PlayerReward firstPlace,
        PlayerReward secondPlace,
        PlayerReward thirdPlace,
        ClientReward client,
        uint256 dao,
        uint256 pg
    );

    event PriceChangeEvent(
        uint256 previousPrice,
        uint256 newPrice,
        uint256 lordsPrice,
        address changer
    );

    event RequestedLevelSeed(
        uint256 adventurerId,
        address vrfAddress,
        uint64 seed
    );

    event ReceivedLevelSeed(
        uint256 adventurerId,
        address vrfAddress,
        uint64 seed,
        uint64 requestId
    );

    event RequestedItemSpecialsSeed(
        uint256 adventurerId,
        address vrfAddress
    );

    event ReceivedItemSpecialsSeed(
        uint256 adventurerId,
        address vrfAddress,
        uint256 seed,
        uint64 requestId
    );

    event UpdatedAdventurerName(
        uint256 adventurerId,
        bytes32 name
    );

    event SetAdventurerObituary(
        uint256 adventurerId,
        bytes32 obituary
    );

}