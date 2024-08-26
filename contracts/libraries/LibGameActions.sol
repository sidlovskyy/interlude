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

library LibGameActions {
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

    /// Process Item Specials Randomness (internal)
    /// @notice Processes the randomness for item specials and emits an event.
    /// @dev This function is called when the randomness for item specials is received.
    /// @param requestorAddress A ContractAddress representing the address of the requestor.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param itemSpecialsSeed A uint256 representing the seed for item specials.
    /// @param requestId A uint64 representing the request ID.
    function processItemSpecialsSeed(
        Types.Adventurer memory adventurer,
        address requestorAddress,
        uint256 adventurerId,
        uint256 itemSpecialsSeed,
        uint64 requestId
    ) internal {
        // downscale the uint256 to a u16 as that's adequate amount of entropy for item specials
        // and will make processing the item specials significantly more efficient than using a uint256
        uint16 itemSpecialsSeedUint16 = uint16(itemSpecialsSeed % AdventurerConstants.TWO_POW_16);

        _setItemSpecials(adventurerId, itemSpecialsSeedUint16);
        LibGameEvents._eventReceivedItemSpecialsSeed(adventurerId, requestorAddress, itemSpecialsSeed, requestId);

        // get adventurer equipment
        Types.ItemLeveledUp[] memory itemsLeveledUp = adventurer.equipment.getItemsLeveledUp(itemSpecialsSeedUint16);
        LibGameEvents._eventItemsLeveledUp(adventurer, adventurerId, itemsLeveledUp);
    }

    function _setItemSpecials(uint256 adventurerId, uint16 itemSpecialsSeed) internal {
        Types.AdventurerMetadata storage adventurerMeta = gs().adventurerMeta[adventurerId];

        // reserve zero for unset item specials
        if (itemSpecialsSeed == 0) {
            adventurerMeta.itemSpecialsSeed = itemSpecialsSeed + 1;
        } else {
            adventurerMeta.itemSpecialsSeed = itemSpecialsSeed;
        }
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
            revealStartingStats(adventurer, adventurerId, levelSeedUint64);
            LibGameEvents._eventUpgradesAvailable(adventurer, adventurerId);
        }
        else if (adventurerLevel > 2) {
            // emit upgrades available event
            LibGameEvents._eventUpgradesAvailable(adventurer, adventurerId);
        }
    }

    /// Process Starting Entropy
    /// @notice Processes the starting entropy for the adventurer and emits an event.
    /// @dev This function is called when the starting entropy for the adventurer is received.
    /// @param adventurer A reference to the Adventurer object.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param levelSeed A u64 representing the level seed for the adventurer.
    function revealStartingStats(Types.Adventurer memory adventurer, uint256 adventurerId, uint64 levelSeed) internal pure {
        // reveal and apply starting stats
        adventurer.stats = StatsLib.generateStartingStats(levelSeed);

        // increase adventurer's health for any vitality they received
        uint16 maxHealth = AdventurerLib.getMaxHealth(adventurer.stats);
        adventurer.health += maxHealth - AdventurerConstants.STARTING_HEALTH;

        // flag adventurer as mutated so it gets saved at end of execution
        adventurer.mutated = true;
    }
}