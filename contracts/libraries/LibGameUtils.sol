// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../libraries/LibStorage.sol";

import "../libraries/Types.sol";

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

import "./game/GameConstants.sol";
import "./game/IGameErrors.sol";

library LibGameUtils {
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

    /// Load Player Assets
    /// @notice Loads the player's assets and returns the adventurer, levelSeed, and bag.
    /// @dev This function is called when the player's assets are loaded.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return A tuple containing the adventurer, levelSeed, and bag.
    function _loadPlayerAssets(uint256 adventurerId) internal view returns (Types.Adventurer memory, uint64, Types.Bag memory) {
        Types.Adventurer memory adventurer = _loadAdventurer(adventurerId);
        uint64 levelSeed = _getLevelSeed(adventurerId);
        Types.Bag memory bag = _loadBag(adventurerId);
        return (adventurer, levelSeed, bag);
    }

    /// Load Adventurer
    /// @notice Loads the adventurer and returns the adventurer.
    /// @dev This function is called when the adventurer is loaded.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return The adventurer.
    function _loadAdventurer(uint256 adventurerId) internal view returns (Types.Adventurer memory) {
        Types.Adventurer memory adventurer = gs().adventurers[adventurerId];
        _applyEquipmentStatBoosts(adventurer, adventurerId);
        _applyLuck(adventurer, adventurerId);
        return adventurer;
    }

    /// Load Adventurer No Boosts
    /// @notice Loads the adventurer and returns the adventurer without boosts.
    /// @dev This function is called when the adventurer is loaded without boosts.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return The adventurer.
    function _loadAdventurerNoBoosts(uint256 adventurerId) internal view returns (Types.Adventurer memory) {
        return gs().adventurers[adventurerId];
    }

    /// Load Adventurer Name
    /// @notice Loads the adventurer name and returns the adventurer name.
    /// @dev This function is called when the adventurer name is loaded.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return The adventurer name.
    function _loadAdventurerName(uint256 adventurerId) internal view returns (bytes32) {
        return gs().adventurerName[adventurerId];
    }

    /// Save Adventurer
    /// @notice Saves the adventurer and returns the adventurer.
    /// @dev This function is called when the adventurer is saved.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _saveAdventurer(Types.Adventurer memory adventurer, uint256 adventurerId) internal {
        _removeEquipmentStatBoosts(adventurer, adventurerId);
        gs().adventurers[adventurerId] = adventurer;
    }

    /// Save Adventurer No Boosts
    /// @notice Saves the adventurer without boosts and returns the adventurer.
    /// @dev This function is called when the adventurer is saved without boosts.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _saveAdventurerNoBoosts(Types.Adventurer memory adventurer, uint256 adventurerId) internal {
        gs().adventurers[adventurerId] = adventurer;
    }

    /// Apply Luck
    /// @notice Applies the adventurer's luck to the adventurer.
    /// @dev This function is called when the adventurer's luck is applied.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _applyLuck(Types.Adventurer memory adventurer, uint256 adventurerId) internal view {
        Types.Bag memory bag = _loadBag(adventurerId);
        adventurer.setLuck(bag);
    }

    /// Load Bag
    /// @notice Loads the bag and returns the bag.
    /// @dev This function is called when the bag is loaded.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return The bag.
    function _loadBag(uint256 adventurerId) internal view returns (Types.Bag memory) {
        return gs().bags[adventurerId];
    }

    /// Save Bag
    /// @notice Saves the bag and returns the bag.
    /// @dev This function is called when the bag is saved.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param bag A reference to the bag.
    function _saveBag(uint256 adventurerId, Types.Bag memory bag) internal {
        gs().bags[adventurerId] = bag;
    }

    /// Load Adventurer Metadata
    /// @notice Loads the adventurer metadata and returns the adventurer metadata.
    /// @dev This function is called when the adventurer metadata is loaded.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @return The adventurer metadata.
    function _loadAdventurerMetadata(uint256 adventurerId) internal view returns (Types.AdventurerMetadata memory) {
        return gs().adventurerMeta[adventurerId];
    }

    function _getItemSpecialsSeed(uint256 adventurerId) internal view returns (uint16) {
        return gs().adventurerMeta[adventurerId].itemSpecialsSeed;
    }

    function _setItemSpecialsSeed(
        uint256 adventurerId,
        uint16 itemSpecialsSeed
    ) internal {
        Types.AdventurerMetadata memory adventurerMeta = _loadAdventurerMetadata(adventurerId);
        adventurerMeta.itemSpecialsSeed = itemSpecialsSeed;
        _saveAdventurerMetadata(adventurerId, adventurerMeta);
    }

    /// Apply Item Stat Boost
    /// @notice Applies the item stat boost to the adventurer.
    /// @dev This function is called when the item stat boost is applied to the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param item A reference to the item.
    function _applyItemStatBoost(Types.Adventurer memory adventurer, uint256 adventurerId, Types.Item memory item) internal view {
        uint16 itemSpecialsSeed = _getItemSpecialsSeed(adventurerId);
        uint8 itemSuffix = LootLib.getSuffix(item.id, itemSpecialsSeed);
        adventurer.stats.applySuffixBoost(itemSuffix);
    }

    /// Remove Item Stat Boost
    /// @notice Removes the item stat boost from the adventurer.
    /// @dev This function is called when the item stat boost is removed from the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param item A reference to the item.
    function _removeItemStatBoost(Types.Adventurer memory adventurer, uint256 adventurerId, Types.Item memory item) internal view {
        uint8 itemSuffix = LootLib.getSuffix(item.id, _getItemSpecialsSeed(adventurerId));
        adventurer.stats.removeSuffixBoost(itemSuffix);

        // if the adventurer's health is now above the max health due to a change in Vitality
        uint16 maxHealth = AdventurerLib.getMaxHealth(adventurer.stats);
        if (adventurer.health > maxHealth) {
            // lower adventurer's health to max health
            adventurer.health = maxHealth;
        }
    }

    /// Apply Equipment Stat Boosts
    /// @notice Applies the equipment stat boosts to the adventurer.
    /// @dev This function is called when the equipment stat boosts are applied to the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _applyEquipmentStatBoosts(Types.Adventurer memory adventurer, uint256 adventurerId) internal view {
        if (adventurer.equipment.hasSpecials()) {
            uint16 itemSpecialsSeed = _getItemSpecialsSeed(adventurerId);
            Types.Stats memory itemStatBoosts = adventurer.equipment.getStatBoosts(itemSpecialsSeed);
            adventurer.stats.applyStats(itemStatBoosts);
        }
    }

    /// Remove Equipment Stat Boosts
    /// @notice Removes the equipment stat boosts from the adventurer.
    /// @dev This function is called when the equipment stat boosts are removed from the adventurer.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _removeEquipmentStatBoosts(Types.Adventurer memory adventurer, uint256 adventurerId) internal view {
        uint16 itemSpecialsSeed = _getItemSpecialsSeed(adventurerId);
        if (adventurer.equipment.hasSpecials() && itemSpecialsSeed != 0) {
            Types.Stats memory itemStatBoosts = adventurer.equipment.getStatBoosts(itemSpecialsSeed);
            adventurer.stats.removeStats(itemStatBoosts);
        }
    }

    /// Save Adventurer Metadata
    /// @notice Saves the adventurer metadata and returns the adventurer metadata.
    /// @dev This function is called when the adventurer metadata is saved.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param adventurerMeta A reference to the adventurer metadata.
    function _saveAdventurerMetadata(uint256 adventurerId, Types.AdventurerMetadata memory adventurerMeta) internal {
        gs().adventurerMeta[adventurerId] = adventurerMeta;
    }

    /// Save Adventurer Name
    /// @notice Saves the adventurer name and returns the adventurer name.
    /// @dev This function is called when the adventurer name is saved.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param name A name of the adventurer.
    function _saveAdventurerName(uint256 adventurerId, bytes32 name) internal {
        gs().adventurerName[adventurerId] = name;
    }

    function _networkSupportsVRF() internal view returns (bool) {
        uint256 chainId = block.chainid;
        return chainId == GameConstants.MAINNET_CHAIN_ID || chainId == GameConstants.SEPOLIA_CHAIN_ID;
    }

    function _getLevelSeed(uint256 adventurerId) internal view returns (uint64) {
        return gs().adventurerMeta[adventurerId].levelSeed;
    }

    function _getOwner(uint256 adventurerId) internal view returns (address) {
        return gs().erc721.ownerOf(adventurerId);
    }

    function _getMarket(uint256 adventurerId, uint8 statUpgradesAvailable) internal view returns (uint8[] memory) {
        Types.Adventurer memory adventurer = _loadAdventurer(adventurerId);

        uint64 marketSeed = _getLevelSeed(adventurerId);
        if (marketSeed == 0) revert IGameErrors.LevelSeedNotSetError();

        uint8 marketSize = MarketLib.getMarketSize(statUpgradesAvailable);
        return MarketLib.getAvailableItems(marketSeed, marketSize);
    }

    /// Convert Dollar to Wei
    /// @notice Converts a dollar amount to Wei based on the current price of ETH.
    /// @dev This function fetches the current price of ETH from the Pragma Oracle and converts the dollar amount to Wei.
    /// @param usd A uint128 representing the dollar amount to convert to Wei.
    /// @return A uint128 representing the converted Wei amount.
    function _dollarToWei(uint128 usd) internal pure returns (uint128) {
        // TODO: Use oracle feed here
        uint256 decimals = 18;
        uint256 price = 1000_00000000;
        return uint128((usd * (10 ** uint128(decimals)) * 1e18) / (price * 1e8));
    }

    function _setLevelSeed(uint256 adventurerId, uint64 seed) internal {
        Types.AdventurerMetadata storage adventurerMeta = gs().adventurerMeta[adventurerId];
        adventurerMeta.levelSeed = seed;
    }

    function _isExpired(uint256 adventurerId) internal view returns (bool) {
        uint256 currentTime = block.timestamp;
        uint256 birthDate = _loadAdventurerMetadata(adventurerId).birthDate;
        uint256 expiryTime = birthDate + GameConstants.GAME_EXPIRY_DAYS * GameConstants.SECONDS_IN_DAY;
        return currentTime > expiryTime;
    }

    // Asserts

    function _assertOwnership(uint256 adventurerId) internal view {
        if (gs().erc721.ownerOf(adventurerId) != msg.sender) revert IGameErrors.NotOwnerError();
    }

    function _assertInBattle(Types.Adventurer memory adventurer) internal pure {
        if (adventurer.beastHealth == 0) revert IGameErrors.NotInBattleError();
    }

    function _assertDexterityNotZero(Types.Adventurer memory adventurer) internal pure {
        if (adventurer.stats.dexterity == 0) revert IGameErrors.ZeroDexterityError();
    }

    function _assertNotInBattle(Types.Adventurer memory adventurer) internal pure {
        if (adventurer.beastHealth != 0) revert IGameErrors.ActionNotAllowedDuringBattleError();
    }

    function _assertUpgradesAvailable(uint8 statUpgradesAvailable) internal pure {
        if (statUpgradesAvailable == 0) revert IGameErrors.MarketClosedError();
    }

    function _assertItemNotOwned(Types.Adventurer memory adventurer, Types.Bag memory bag, uint8 itemId) internal pure {
        (bool bagContains,) = bag.contains(itemId);
        if (adventurer.equipment.isEquipped(itemId) && !bagContains) revert IGameErrors.ItemAlreadyOwnedError();
    }

    function _assertValidItemId(uint8 itemId) internal pure {
        if (itemId <= 0 || itemId > 101) revert IGameErrors.InvalidItemIdError();
    }

    function _assertItemIsAvailable(
        uint8[] memory inventory,
        uint8 itemId
    ) internal pure {
        if (!MarketLib.isItemAvailable(inventory, itemId)) revert IGameErrors.ItemDoesNotExistError();
    }

    function _assertCantFleeStarterBeast(Types.Adventurer memory adventurer) internal pure {
        if (adventurer.getLevel() <= 1) revert IGameErrors.CantFleeStarterBeastError();
    }

    function _assertCantDropDuringStarterBeast(Types.Adventurer memory adventurer) internal pure {
        if (adventurer.getLevel() <= 1) revert IGameErrors.CantDropDuringStarterBeastError();
    }

    function _assertNoStatUpgradesAvailable(Types.Adventurer memory adventurer) internal pure {
        if (adventurer.statUpgradesAvailable != 0) revert IGameErrors.StatUpgradesAvailableError();
    }

    function _assertNotDead(Types.Adventurer memory adventurer) internal pure {
        if (adventurer.health == 0) revert IGameErrors.DeadAdventurerError();
    }

    function _assertIsDead(Types.Adventurer memory adventurer) internal pure {
        if (adventurer.health > 0) revert IGameErrors.AdventurerIsAliveError();
    }

    function _assertValidStarterWeapon(uint8 startingWeapon) internal pure {
        if (!LootLib.isStartingWeapon(startingWeapon)) revert IGameErrors.InvalidStartingWeaponError();
    }

    function _assertZeroLuck(Types.Stats memory stats) internal pure {
        if (stats.luck > 0) revert IGameErrors.NonZeroStartingLuckError();
    }

    function _assertHasEnoughGold(Types.Adventurer memory adventurer, uint16 cost) internal pure {
        if (adventurer.gold < cost) revert IGameErrors.NotEnoughGoldError();
    }

    function _assertNotBuyingExcessHealth(Types.Adventurer memory adventurer, uint16 purchasedHealth) internal pure {
        uint16 adventurerHealthAfterPotions = adventurer.health + purchasedHealth;
        // assert adventurer is not buying more health than needed
        if (adventurerHealthAfterPotions >= AdventurerLib.getMaxHealth(adventurer.stats) + AdventurerConstants.POTION_HEALTH_AMOUNT)
            revert IGameErrors.HealthFullError();
    }

    function _assertStatBalance(Types.Stats memory statUpgrades, uint8 statUpgradesAvailable) internal pure {
        uint8 statUpgradeCount = statUpgrades.strength
            + statUpgrades.dexterity
            + statUpgrades.vitality
            + statUpgrades.intelligence
            + statUpgrades.wisdom
            + statUpgrades.charisma;

        if (statUpgradesAvailable < statUpgradeCount) {
            revert IGameErrors.InsufficientStatUpgradesError();
        } else if (statUpgradesAvailable > statUpgradeCount) {
            revert IGameErrors.MustUseAllStatsError();
        }
    }

    function _assertValidStatSelection(Types.Adventurer memory adventurer, Types.Stats memory statUpgrades) internal pure {
        _assertUpgradesAvailable(adventurer.statUpgradesAvailable);
        _assertStatBalance(statUpgrades, adventurer.statUpgradesAvailable);
        _assertZeroLuck(statUpgrades);
    }

    function _assertEntropySet(uint256 adventurerId) internal view {
        uint64 levelSeed = _getLevelSeed(adventurerId);
        if (levelSeed == 0) revert IGameErrors.LevelSeedNotSetError();
    }

    function _assertNotAwaitingItemSpecials(uint256 adventurerId, Types.Adventurer memory adventurer, Types.Bag memory bag) internal view {
        // if any of the adventurer's items have specials unlocked
        if (adventurer.equipment.hasSpecials() || bag.hasSpecials()) {
            // assert we have the item specials seed
            uint16 itemSpecialsSeed = _getItemSpecialsSeed(adventurerId);
            if (itemSpecialsSeed == 0) revert IGameErrors.WaitingForItemSpecialsError();
        }
    }

    /// Assert Terminal Time Not Reached
    /// @notice Asserts that the terminal time has not been reached.
    /// @dev This function checks if the terminal time has been reached and asserts if it has.
    function _assertTerminalTimeNotReached() internal view {
        uint256 currentTimestamp = block.timestamp;
        uint256 terminalTimestamp = gs().terminalTimestamp;
        if (terminalTimestamp != 0 && currentTimestamp >= terminalTimestamp)
            revert IGameErrors.TerminalTimeReachedError();
    }
}