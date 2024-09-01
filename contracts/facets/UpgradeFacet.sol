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

import "./interfaces/IUpgradeFacet.sol";

contract UpgradeFacet is WithStorage, IUpgradeFacet {
    using SafeERC20 for IERC20;

    using BeastLib for Types.Beast;
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;
    using ObstacleLib for Types.Obstacle;

    /// Upgrade Function
    /// @notice Allows an adventurer to upgrade their stats, purchase potions, and buy new items.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param potions A uint8 representing the number of potions to purchase
    /// @param statUpgrades A Stats struct detailing the upgrades the adventurer wants to apply to their stats.
    /// @param items An array of ItemPurchase detailing the items the adventurer wishes to purchase during the upgrade.
    function upgrade(
        uint256 adventurerId,
        uint8 potions,
        Types.Stats memory statUpgrades,
        Types.ItemPurchase[] memory items
    ) external {
        // load player assets
        (Types.Adventurer memory adventurer, , Types.Bag memory bag) = LibGameUtils._loadPlayerAssets(adventurerId);

        Types.Adventurer memory immutableAdventurer = adventurer;

        // assert action is valid
        LibGameUtils._assertOwnership(adventurerId);
        LibGameUtils._assertNotDead(immutableAdventurer);
        LibGameUtils._assertNotInBattle(immutableAdventurer);
        LibGameUtils._assertValidStatSelection(immutableAdventurer, statUpgrades);
        LibGameUtils._assertEntropySet(adventurerId);
        LibGameUtils._assertNotAwaitingItemSpecials(adventurerId, immutableAdventurer, bag);
        if (LibGameUtils._isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // get number of stat upgrades available before we use them
        uint8 preUpgradeStatPoints = adventurer.statUpgradesAvailable;

        // reset stat upgrades available
        adventurer.statUpgradesAvailable = 0;

        // upgrade adventurer's stats
        adventurer.stats.applyStats(statUpgrades);

        // if adventurer upgraded vitality
        if (statUpgrades.vitality != 0) {
            // apply health boost
            adventurer.applyVitalityHealthBoost(statUpgrades.vitality);
        }

        // if the player is buying items, process purchases
        if (items.length != 0) {
            (Types.LootWithPrice[] memory purchases, uint8[] memory equippedItems, uint8[] memory unequippedItems) = _buyItems(
                adventurer,
                bag,
                adventurerId,
                preUpgradeStatPoints,
                items
            );

            // emit purchased item event
            LibGameEvents._eventPurchasedItems(adventurer, adventurerId, bag, purchases);

            // if purchase required equipment change,
            if (equippedItems.length != 0) {
                // emit equipped items event
                LibGameEvents._eventEquippedItems(adventurer, adventurerId, bag, equippedItems, equippedItems);
            }
        }

        // if the player is buying potions as part of the upgrade, process purchase
        // @dev process potion purchase after items in case item purchases changes item stat boosts
        if (potions != 0) {
            _buyPotions(adventurer, adventurerId, potions);
        }

        // emit adventurer upgraded event
        LibGameEvents._eventAdventurerUpgraded(adventurer, adventurerId, bag, statUpgrades);

        // if the upgrade mutated the adventurer's bag
        if (bag.mutated) {
            LibGameUtils._saveBag(adventurerId, bag);
        }

        LibGameUtils._saveAdventurer(adventurer, adventurerId);
    }

    /// Buy Potions
    /// @notice Processes the purchase of potions for the adventurer and emits an event.
    /// @dev This function is called when the adventurer purchases potions.
    /// @param adventurer A reference to the adventurer.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param quantity A uint8 representing the number of potions to buy.
    function _buyPotions(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 quantity
    ) internal {
        uint16 cost = adventurer.charismaAdjustedPotionPrice() * quantity;
        uint16 health = AdventurerConstants.POTION_HEALTH_AMOUNT * quantity;

        // assert adventurer has enough gold to buy the potions
        LibGameUtils._assertHasEnoughGold(adventurer, cost);

        // assert adventurer is not buying more health than they can use
        LibGameUtils._assertNotBuyingExcessHealth(adventurer, health);

        // deduct cost of potions from adventurers gold balance
        adventurer.deductGold(cost);

        // add health to adventurer
        adventurer.increaseHealth(health);

        // emit purchased potions event
        LibGameEvents._eventPurchasedPotions(adventurer, adventurerId, quantity, cost, health);
    }

    /// Buy Items
    /// @notice Facilitates the purchase of multiple items and returns the items that were purchased, equipped, and unequipped.
    /// @dev This function is called when the adventurer purchases items.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param statUpgradesAvailable A uint8 representing the number of stat points available to the adventurer.
    /// @param itemsToPurchase An array of ItemPurchase representing the items to be purchased.
    /// @return A tuple containing three arrays: the first contains the items purchased, the second contains the items that were equipped as part of the purchase, and the third contains the items that were unequipped as a result of equipping the newly purchased items.
    function _buyItems(
        Types.Adventurer memory adventurer,
        Types.Bag memory bag,
        uint256 adventurerId,
        uint8 statUpgradesAvailable,
        Types.ItemPurchase[] memory itemsToPurchase
    ) internal view returns (Types.LootWithPrice[] memory, uint8[] memory, uint8[] memory) {
        uint8[] memory marketInventory = LibGameUtils._getMarket(adventurerId, statUpgradesAvailable);

        // mutable array for returning items that need to be equipped as part of this purchase
        uint8[] memory unequippedItems;

        // TODO: This was converted with changes, review later
        uint16 itemsToEquipCount = 0;
        uint8[] memory itemsToEquipTemp = new uint8[](itemsToPurchase.length);

        // iterate over item ids to purchase and store results in purchases array
        Types.LootWithPrice[] memory purchases = new Types.LootWithPrice[](itemsToPurchase.length);

        for (uint32 index = 0; index < itemsToPurchase.length; index++) {
            // get the item
            Types.ItemPurchase memory item = itemsToPurchase[index];

            // assert item is available on market
            LibGameUtils._assertItemIsAvailable(marketInventory, item.itemId);

            // buy it and store result in our purchases array for event
            purchases[index] = _buyItem(adventurer, bag, item.itemId);

            // if item is being equipped as part of the purchase
            if (item.equip) {
                // add it to our array of items to equip
                itemsToEquipTemp[itemsToEquipCount++] = item.itemId;
            } else {
                // if it's not being equipped, just add it to bag
                bag.addNewItem(item.itemId);
            }
        }

        // create a new array to store the items to equip
        uint8[] memory itemsToEquip = new uint8[](itemsToEquipCount);
        for (uint32 index = 0; index < itemsToEquipCount; index++) {
            itemsToEquip[index] = itemsToEquipTemp[index];
        }

        // if we have items to equip as part of the purchase
        if (itemsToEquip.length > 0) {
            // equip them and record the items that were unequipped
            unequippedItems = LibGameActions._equipItems(adventurer, bag, adventurerId, itemsToEquip, true);
        }

        return (purchases, itemsToEquip, unequippedItems);
    }

    /// Buy Item
    /// @notice Buys an item with the item price adjusted for adventurer's charisma.
    /// @dev This function is called when the adventurer buys an item.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param itemId A uint8 representing the ID of the item to be purchased.
    /// @return The item that was purchased and its price.
    function _buyItem(
        Types.Adventurer memory adventurer,
        Types.Bag memory bag,
        uint8 itemId
    ) internal pure returns (Types.LootWithPrice memory) {
        // create an immutable copy of our adventurer to use for validation
        // TODO: Check this one, it may not be a copy of the adventurer
        Types.Adventurer memory immutableAdventurer = adventurer;

        // assert adventurer does not already own the item
        LibGameUtils._assertItemNotOwned(immutableAdventurer, bag, itemId);

        // assert item is valid
        LibGameUtils._assertValidItemId(itemId);

        // get item from item id
        Types.Loot memory item = LootLib.getItem(itemId);

        // get item price
        uint16 baseItemPrice = MarketLib.getPrice(item.tier);

        // get item price after charisma discount
        uint16 charismaAdjustedPrice = AdventurerLib.charismaAdjustedItemPrice(adventurer.stats, baseItemPrice);

        // check adventurer has enough gold to buy the item
        LibGameUtils._assertHasEnoughGold(immutableAdventurer, charismaAdjustedPrice);

        // deduct charisma adjusted cost of item from adventurer's gold balance
        adventurer.deductGold(charismaAdjustedPrice);

        // return item with price
        return Types.LootWithPrice({item: item, price: charismaAdjustedPrice});
    }

    function append(uint8[] memory array, uint8 element) internal pure returns (uint8[] memory) {
        uint8[] memory newArray = new uint8[](array.length + 1);
        for (uint256 i = 0; i < array.length; i++) {
            newArray[i] = array[i];
        }
        newArray[array.length] = element;
        return newArray;
    }
}