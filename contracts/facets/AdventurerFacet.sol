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

import "./interfaces/IAdventurerFacet.sol";

contract AdventurerFacet is WithStorage, IAdventurerFacet {
    using SafeERC20 for IERC20;

    using BeastLib for Types.Beast;
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using ItemLib for Types.Item;
    using BagLib for Types.Bag;
    using AdventurerLib for Types.Adventurer;
    using ObstacleLib for Types.Obstacle;

    /// Update Adventurer Name
    /// @notice Allows an adventurer to update their name.
    /// @param adventurerId A adventurerId representing the unique ID of the adventurer.
    /// @param name A string representing the new name of the adventurer.
    function updateAdventurerName(uint256 adventurerId, bytes32 name) external {
        // verify caller owns adventurer
        LibGameUtils._assertOwnership(adventurerId);

        // load adventurer (save gas by not loading boosts)
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurerNoBoosts(adventurerId);

        // no name changes for dead or expired adventurers
        LibGameUtils._assertNotDead(adventurer);
        if (LibGameUtils._isExpired(adventurerId)) revert IGameErrors.GameExpiredError();

        // emit updated name event
        gs().adventurerName[adventurerId] = name;

        // emit updated name event
        emit IGameEvents.UpdatedAdventurerName(adventurerId, name);
    }

    /// Set Adventurer Obituary
    /// @notice Allows an adventurer to set their obituary.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    /// @param obituary A ByteArray representing the obituary of the adventurer.
    function setAdventurerObituary(uint256 adventurerId, bytes32 obituary) external {
        // assert caller owners adventurer
        LibGameUtils._assertOwnership(adventurerId);

        // asset adventurer is dead
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurerNoBoosts(adventurerId);
        LibGameUtils._assertIsDead(adventurer);

        // assert obituary has not already been set
        if (gs().adventurerObituary[adventurerId].length > 0) revert IGameErrors.ObituaryAlreadySetError();

        // assert OBITUARY_EXPIRY_DAYS have not passed since adventurer's death
        uint64 deathDate = LibGameUtils._loadAdventurerMetadata(adventurerId).deathDate;
        uint64 expiryDate = deathDate + (GameConstants.OBITUARY_EXPIRY_DAYS * GameConstants.SECONDS_IN_DAY);
        if (expiryDate <= block.timestamp) revert IGameErrors.ObituaryWindowClosedError();

        // set adventurer obituary
        gs().adventurerObituary[adventurerId] = obituary;

        // emit obituary set event
        emit IGameEvents.SetAdventurerObituary(adventurerId, obituary);
    }

    /// Slay Expired Adventurers
    /// @notice Slay all expired adventurers.
    /// @dev This function is called daily to slay all expired adventurers.
    function slayExpiredAdventurers(uint256[] memory adventurerIds) external {
        for (uint256 index = 0; index < adventurerIds.length; index++) {
            uint256 adventurerId = adventurerIds[index];
            _slayExpiredAdventurer(adventurerId);
        }
    }

    // ------------------------------------------ //
    // ------------ View Functions -------------- //
    // ------------------------------------------ //

    function getAdventurer(uint256 adventurerId) external override view returns (Types.Adventurer memory) {
        return LibGameUtils._loadAdventurer(adventurerId);
    }

    function getAdventurerName(uint256 adventurerId) external override view returns (bytes32) {
        return gs().adventurerName[adventurerId];
    }

    function getAdventurerObituary(uint256 adventurerId) external override view returns (bytes32) {
        return gs().adventurerObituary[adventurerId];
    }

    function getItemSpecials(uint256 adventurerId) external override view returns (Types.ItemSpecial[] memory) {
        Types.ItemSpecial[] memory itemSpecials = new Types.ItemSpecial[](101);
        uint16 specialsSeed = LibGameUtils._loadAdventurerMetadata(adventurerId).itemSpecialsSeed;

        // assert specials seed is not 0
        if (specialsSeed == 0) revert IGameErrors.ItemSpecialsUnavailableError();

        // TODO: Use constants here?
        for (uint8 itemId = 1; itemId <= 101; itemId++) {
            Types.SpecialPowers memory specialPower = Types.SpecialPowers({
                special1: LootLib.getSuffix(itemId, specialsSeed),
                special2: LootLib.getPrefix1(itemId, specialsSeed),
                special3: LootLib.getPrefix2(itemId, specialsSeed)
            });

            itemSpecials[itemId - 1] = Types.ItemSpecial({
                itemId: itemId,
                specialPower: specialPower
            });
        }

        return itemSpecials;
    }

    function getAdventurerNoBoosts(uint256 adventurerId) external override view returns (Types.Adventurer memory) {
        return LibGameUtils._loadAdventurerNoBoosts(adventurerId);
    }

    function getAdventurerMeta(uint256 adventurerId) external override view returns (Types.AdventurerMetadata memory) {
        return LibGameUtils._loadAdventurerMetadata(adventurerId);
    }

    function getBag(uint256 adventurerId) external override view returns (Types.Bag memory) {
        return LibGameUtils._loadBag(adventurerId);
    }

    function getMarket(uint256 adventurerId) external override view returns (uint8[] memory) {
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurer(adventurerId);
        return LibGameUtils._getMarket(adventurerId, adventurer.statUpgradesAvailable);
    }

    function getPotionPrice(uint256 adventurerId) external override view returns (uint16) {
        return _getPotionPrice(adventurerId);
    }

    function getItemPrice(uint256 adventurerId, uint8 itemId) external override view returns (uint16) {
        return _getItemPrice(adventurerId, itemId);
    }

    function getAttackingBeast(uint256 adventurerId) external override view returns (Types.Beast memory) {
        return _getAttackingBeast(adventurerId);
    }

    function obstacleCriticalHitChance(uint256 adventurerId) external override view returns (uint8) {
        Types.Adventurer memory adventurer = gs().adventurers[adventurerId];
        return AdventurerLib.getDynamicCriticalHitChance(adventurer.getLevel());
    }

    function beastCriticalHitChance(uint256 adventurerId, bool isAmbush) external override view returns (uint8) {
        Types.Adventurer memory adventurer = gs().adventurers[adventurerId];
        return BeastLib.getCriticalHitChance(adventurer.getLevel(), isAmbush);
    }

    // ------------------------------------------ //
    // ------------ Internal Functions ---------- //
    // ------------------------------------------ //

    /// Slay Expired Adventurers (internal)
    /// @notice Slay all expired adventurers.
    /// @dev This function is called daily to slay all expired adventurers.
    /// @param adventurerId A uint256 representing the unique ID of the adventurer.
    function _slayExpiredAdventurer(uint256 adventurerId) internal {
        // unpack adventurer from storage (no need for stat boosts)
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurerNoBoosts(adventurerId);

        // assert adventurer is not already dead
        LibGameUtils._assertNotDead(adventurer);

        // assert adventurer is expired
        if (!LibGameUtils._isExpired(adventurerId)) revert IGameErrors.AdventurerNotExpiredError();

        // slay adventurer by setting health to 0
        adventurer.health = 0;

        // handle adventurer death
        LibGameActions._processAdventurerDeath(adventurer, adventurerId, 0, 0, true);

        // save adventurer (gg)
        LibGameUtils._saveAdventurerNoBoosts(adventurer, adventurerId);
    }

    function _getPotionPrice(uint256 adventurerId) internal view returns (uint16) {
        return LibGameUtils._loadAdventurer(adventurerId).charismaAdjustedPotionPrice();
    }

    function _getItemPrice(uint256 adventurerId, uint8 itemId) internal view returns (uint16) {
        uint16 baseItemPrice = MarketLib.getPrice(LootLib.getTier(itemId));
        return AdventurerLib.charismaAdjustedItemPrice(LibGameUtils._loadAdventurer(adventurerId).stats, baseItemPrice);
    }

    function _getAttackingBeast(uint256 adventurerId) internal view returns (Types.Beast memory) {
        // get adventurer
        Types.Adventurer memory adventurer = LibGameUtils._loadAdventurerNoBoosts(adventurerId);

        // assert adventurer is in battle
        if (adventurer.beastHealth == 0) revert IGameErrors.NotInBattleError();

        if (adventurer.getLevel() > 1) {
            // get adventurer entropy
            uint64 levelSeed = LibGameUtils._getLevelSeed(adventurerId);

            // generate xp based randomness seeds
            (
                uint32 beastSeed,
                ,
                uint16 beastHealthRnd,
                uint16 beastLevelRnd,
                uint8 beastSpecials1Rnd,
                uint8 beastSpecials2Rnd,
                ,

            ) = AdventurerLib.getRandomness(adventurer.xp, levelSeed);

            // get beast based on entropy seeds
            return AdventurerLib.getBeast(
                adventurer.getLevel(),
                adventurer.equipment.weapon.id,
                beastSeed,
                beastHealthRnd,
                beastLevelRnd,
                beastSpecials1Rnd,
                beastSpecials2Rnd
            );
        } else {
            uint32 beastSeed = uint32(adventurerId % AdventurerConstants.TWO_POW_32);
            // generate starter beast which will have weak armor against the adventurers starter weapon
            return BeastLib.getStarterBeast(LootLib.getType(adventurer.equipment.weapon.id), beastSeed);
        }
    }
}