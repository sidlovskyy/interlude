// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../combat/CombatTypes.sol";

import "../loot/LootLib.sol";
import "../loot/LootTypes.sol";

    struct LootWithPrice {
        Loot item;
        uint16 price;
    }

    struct ItemPurchase {
        uint8 itemId;
        bool equip;
    }

// @dev: While we could abstract the loop in many of the functions of this class
//       we intentionally don't to provide maximum gas efficiency. For example, we could
//       provide a 'get_market_item_ids' and then have the other functions iterate over that
//       array, but that would require an additional loop and additional gas. Perhaps one of you
//       reading this will be able to find a way to abstract the loop without incurring additional
//       gas costs. If so, I look forward to seeing the associated pull request. Cheers.
library MarketLib {
    error InvalidTierError();

    // TODO: Copied from LootTypes.sol, should be imported
    uint8 internal constant NUM_ITEMS = 101;
    uint8 internal constant NUM_ITEMS_NZ = 101;
    uint8 internal constant NUM_ITEMS_NZ_MINUS_ONE = 100;

    // number of items available per stat upgrade
    uint8 internal constant NUMBER_OF_ITEMS_PER_LEVEL = 21;

    // number of loot items
    uint8 internal constant NUM_LOOT_ITEMS = 101;

    // price multiplier for each tier
    uint16 internal constant TIER_PRICE = 4;

    // @notice Retrieves the price associated with an item tier.
    // @param tier - A Tier enum indicating the item tier.
    // @return The price as an unsigned 16-bit integer.
    function getPrice(Tier tier) external pure returns (uint16) {
        if (tier == Tier.None) return 0;
        if (tier == Tier.T1) return 5 * TIER_PRICE;
        if (tier == Tier.T2) return 4 * TIER_PRICE;
        if (tier == Tier.T3) return 3 * TIER_PRICE;
        if (tier == Tier.T4) return 2 * TIER_PRICE;
        if (tier == Tier.T5) return 1 * TIER_PRICE;
        revert InvalidTierError();
    }

    /// @notice Returns an array of items that are available on the market.
    /// @param seed The seed to be divided.
    /// @param marketSize The size of the market.
    /// @return An array of items that are available on the market.
    function getAvailableItems(uint64 seed, uint8 marketSize) external pure returns (uint8[] memory) {
        if (marketSize >= NUM_ITEMS) {
            return getAllItems();
        }

        (uint64 newSeed, uint16 offset) = getMarketSeedAndOffset(seed);

        uint8[] memory allItems = new uint8[](marketSize);
        uint16 itemCount = 0;

        while (itemCount < marketSize) {
            uint8 itemId = getId(newSeed + (offset * itemCount));
            allItems[itemCount] = itemId;
            itemCount++;
        }

        return allItems;
    }

    /// @notice Returns the size of the market based on the number of stat points available.
    /// @param statUpgradesAvailable The number of stat points available to the adventurer.
    /// @return The size of the market as an unsigned 8-bit integer.
    function getMarketSize(uint8 statUpgradesAvailable) external pure returns (uint8) {
        if (statUpgradesAvailable > 5) {
            return NUM_ITEMS;
        }

        return statUpgradesAvailable * NUMBER_OF_ITEMS_PER_LEVEL;
    }

    /// @notice Gets a uint8 item id from a u64 seed
    /// @param seed a uint64 representing a unique seed.
    /// @return a uint8 representing the item ID.
    function getId(uint64 seed) internal pure returns (uint8) {
        return uint8((seed % NUM_ITEMS) + 1);
    }

    /// @notice Checks if an item is available on the market
    /// @param inventory The inventory of the market
    /// @param itemId The item id to check for availability
    /// @return A boolean indicating if the item is available on the market.
    function isItemAvailable(uint8[] memory inventory, uint8 itemId) public pure returns (bool) {
        // TODO: This one is not converted perfectly, review later
        if (inventory.length >= NUM_ITEMS) {
            return true;
        }
        for (uint256 index = 0; index < inventory.length; index++) {
            if (inventory[index] == itemId) {
                return true;
            }
        }
        return false;
    }

    // TODO: It could be needed to make it without loop to save gas
    function getAllItems() internal pure returns (uint8[] memory) {
        uint8[] memory allItems = new uint8[](NUM_ITEMS);
        for (uint8 i = 1; i <= NUM_ITEMS; i++) {
            allItems[i - 1] = i;
        }
        return allItems;
    }

    /// @notice This function takes in a seed and returns a market seed and offset.
    /// @dev The seed is divided by the number of items to get the market seed and the remainder is the offset.
    /// @param seed The seed to be divided.
    /// @return A tuple where the first element is a u64 representing the market seed and the second element is a u8 representing the market offset.1
    function getMarketSeedAndOffset(uint64 seed) internal pure returns (uint64, uint8) {
        uint64 newSeed = seed / NUM_ITEMS_NZ_MINUS_ONE;
        uint8 offset = uint8(seed % NUM_ITEMS_NZ_MINUS_ONE);
        return (newSeed, 1 + offset);
    }
}
