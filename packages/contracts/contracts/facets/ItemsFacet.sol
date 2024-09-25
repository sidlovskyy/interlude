// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {LibStorage, WithStorage} from  "../libraries/LibStorage.sol";

import {Types} from "../libraries/Types.sol";

import {LootSettings} from "../libraries/loot/LootConstants.sol";

import {BagLib} from "../libraries/adventurer/Bag.sol";
import {ItemLib} from "../libraries/adventurer/Item.sol";
import {EquipmentLib} from "../libraries/adventurer/Equipment.sol";
import {AdventurerLib} from "../libraries/adventurer/Adventurer.sol";

import {LibGameUtils} from "../libraries/LibGameUtils.sol";
import {LibGameEvents} from "../libraries/LibGameEvents.sol";
import {LibAdventurerActions} from "../libraries/LibAdventurerActions.sol";
import {LibBeastActions} from "../libraries/LibBeastActions.sol";
import {LibItemsActions} from "../libraries/LibItemsActions.sol";

import {IGameErrors} from "../libraries/game/IGameErrors.sol";
import {IGameEvents} from "../libraries/game/IGameEvents.sol";

import {IItemsFacet} from "./interfaces/IItemsFacet.sol";

contract ItemsFacet is WithStorage, IItemsFacet {
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;

    /// Equip Function
    /// @notice Allows an adventurer to equip items from their bag
    /// @dev Calling this during battle will result in a beast counter-attack
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param items A uint8 array representing the item IDs to equip.
    function equip(uint256 adventurerId, uint8[] memory items) external {
        // load player assets
        (Types.Adventurer memory adventurer, uint64 levelSeed, Types.Bag memory bag) = LibGameUtils._loadPlayerAssets(adventurerId);

        // assert action is valid
        LibGameUtils._assertOwnership(adventurerId);
        LibGameUtils._assertNotDead(adventurer);
        if (items.length == 0) revert IGameErrors.NoItemsError();
        if (items.length > 8) revert IGameErrors.TooManyItemsError();
        if (LibGameUtils._isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // equip items and record the unequipped items for event
        uint8[] memory unequippedItems = LibItemsActions._equipItems(adventurer, bag, adventurerId, items, false);

        LibGameEvents._eventEquippedItems(adventurer, adventurerId, bag, items, unequippedItems);

        // if the adventurer is equipping an item during battle, the beast will counter attack
        if (adventurer.inBattle()) {
            // generate xp based randomness seeds
            (
                uint32 beastSeed,
                ,
                uint16 beastHealthRnd,
                uint16 beastLevelRnd,
                uint8 beastSpecials1Rnd,
                uint8 beastSpecials2Rnd,
                ,
            ) = AdventurerLib.getRandomness(
                adventurer.xp,
                levelSeed
            );

            // get beast based on entropy seeds
            Types.Beast memory beast = AdventurerLib.getBeast(
                adventurer.getLevel(),
                adventurer.equipment.weapon.id,
                beastSeed,
                beastHealthRnd,
                beastLevelRnd,
                beastSpecials1Rnd,
                beastSpecials2Rnd
            );

            // get randomness for combat
            (,,uint8 beastCritHitRnd, uint8 attackLocationRnd) = AdventurerLib.getBattleRandomness(
                adventurer.xp,
                adventurer.battleActionCount,
                levelSeed
            );

            // increment battle action count (ensures each battle action has unique randomness)
            adventurer.incrementBattleActionCount();

            // process beast attack
            IGameEvents.BattleDetails memory beastBattleDetails = LibBeastActions._beastAttack(
                adventurer,
                adventurerId,
                beast,
                beastSeed,
                beastCritHitRnd,
                attackLocationRnd,
                false
            );

            // emit attacked by beast event
            LibGameEvents._eventAttackedByBeast(adventurer, adventurerId, beastBattleDetails);

            // if adventurer died from counter attack, process death
            if (adventurer.health == 0) {
                LibAdventurerActions._processAdventurerDeath(adventurer, adventurerId, beast.id, 0, false);
            }
        }

        // save adventurer
        LibGameUtils._saveAdventurer(adventurer, adventurerId);

        // if the bag was mutated, pack and save it
        if (bag.mutated) {
            LibGameUtils._saveBag(adventurerId, bag);
        }
    }

    /// Drop Function
    /// @notice Allows an adventurer to drop equipped items or items from their bag
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param items A uint8 Array representing the IDs of the items to drop.
    function drop(uint256 adventurerId, uint8[] memory items) external {
        // load player assets
        (Types.Adventurer memory adventurer, , Types.Bag memory bag) = LibGameUtils._loadPlayerAssets(adventurerId);

        // assert action is valid (ownership of item is handled in internal function when we iterate over items)
        LibGameUtils._assertOwnership(adventurerId);
        LibGameUtils._assertNotDead(adventurer);
        if (items.length == 0) revert IGameErrors.NoItemsError();
        LibGameUtils._assertCantDropDuringStarterBeast(adventurer);
        if (LibGameUtils._isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // drop items
        _drop(adventurer, bag, adventurerId, items);

        // emit dropped items event
        LibGameEvents._eventDroppedItems(adventurer, adventurerId, bag, items);

        // if the adventurer was mutated, save it
        if (adventurer.mutated) {
            LibGameUtils._saveAdventurer(adventurer, adventurerId);
        }

        // if the bag was mutated, save it
        if (bag.mutated) {
            LibGameUtils._saveBag(adventurerId, bag);
        }
    }

    /// Drop Items
    /// @notice Drops multiple items from the adventurer's possessions, either from equipment or bag.
    /// @dev This function is called when items are dropped from the adventurer's possessions.
    /// @param adventurer A reference to the adventurer.
    /// @param bag A reference to the bag.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param items An array of uint8 representing the items to be dropped.
    function _drop(
        Types.Adventurer memory adventurer,
        Types.Bag memory bag,
        uint256 adventurerId,
        uint8[] memory items
    ) internal {
        // for each item
        for (uint256 index = 0; index < items.length; index++) {
            // init a blank item to use for dropped item storage
            Types.Item memory item = ItemLib.newItem(0);

            // get item id
            uint8 itemId = items[index];

            // if item is equipped
            if (adventurer.equipment.isEquipped(itemId)) {
                // get it from adventurer equipment
                item = adventurer.equipment.getItem(itemId);

                // if the item was providing a stat boosts
                if (item.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
                    // remove it
                    LibGameUtils._removeItemStatBoost(adventurer, adventurerId, item);
                }

                // drop the item
                adventurer.equipment.drop(itemId);

                // set adventurer to mutated
                adventurer.mutated = true;
            } else {
                // if item is not equipped, it must be in the bag
                // but we double check and panic just in case
                (bool itemInBag,) = bag.contains(itemId);
                if (itemInBag) {
                    // get item from the bag
                    item = bag.getItem(itemId);

                    // remove item from the bag (sets mutated to true)
                    bag.removeItem(itemId);
                } else {
                    revert IGameErrors.ItemNotOwnedByAdventurerError();
                }
            }

            // add item to our adventurer dropped item storage
            gs().adventurerDroppedItems[adventurerId].push(item);
        }
    }
}