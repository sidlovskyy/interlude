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

library LibBeastActions {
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

    /// Beast Attack (Internal)
    /// @notice Handles attacks by a beast on an adventurer
    /// @dev This function determines a random attack location on the adventurer, retrieves armor and specials from that location, processes the beast attack, and deducts the damage from the adventurer's health.
    /// @param adventurer The adventurer being attacked
    /// @param adventurerId The unique identifier of the adventurer
    /// @param beast The beast that is attacking
    /// @param beastSeed The seed associated with the beast
    /// @param criticalHitRnd A random value used to determine whether a critical hit was made
    /// @return Returns a BattleDetails object containing details of the beast's attack, including the seed, beast ID, combat specifications of the beast, total damage dealt, whether a critical hit was made, and the location of the attack on the adventurer.
    function _beastAttack(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.Beast memory beast,
        uint32 beastSeed,
        uint8 criticalHitRnd,
        uint8 attackLocationRnd,
        bool isAmbush
    ) public view returns (IGameEvents.BattleDetails memory) {
        // beasts attack random location on adventurer
        Types.Slot attackLocation = AdventurerLib.getAttackLocation(attackLocationRnd);

        // get armor at attack location
        Types.Item memory armor = adventurer.equipment.getItemAtSlot(attackLocation);

        // get armor specials
        Types.SpecialPowers memory armorSpecials = LootLib.getSpecials(
            armor.id,
            armor.getGreatness(),
            LibGameUtils._getItemSpecialsSeed(adventurerId)
        );

        // process beast attack
        (Types.CombatResult memory combatResult,) = adventurer.defend(
            beast,
            armor,
            armorSpecials,
            attackLocationRnd,
            isAmbush
        );

        // deduct damage taken from adventurer's health
        adventurer.decreaseHealth(combatResult.totalDamage);

        // return beast battle details
        return IGameEvents.BattleDetails({
            seed: beastSeed,
            id: beast.id,
            beastSpecs: beast.combatSpec,
            damage: combatResult.totalDamage,
            criticalHit: combatResult.criticalHitBonus > 0,
            location: CombatLib.slotToU8(attackLocation)
        });
    }
}