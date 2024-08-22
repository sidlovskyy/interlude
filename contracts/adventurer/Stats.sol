// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../loot/LootConstants.sol";

library StatsLib {
    error StatsOutOfRangeError();

    uint8 internal constant MAX_STAT_VALUE = 31;

    uint8 internal constant SIX_NZ = 6;
    uint256 internal constant TWO_POW_5 = 0x20;
    uint256 internal constant TWO_POW_5_NZ = 0x20;
    uint256 internal constant TWO_POW_10 = 0x400;
    uint256 internal constant TWO_POW_15 = 0x8000;
    uint256 internal constant TWO_POW_20 = 0x100000;
    uint256 internal constant TWO_POW_25 = 0x2000000;

    struct Stats {
        uint8 strength;
        uint8 dexterity;
        uint8 vitality;
        uint8 intelligence;
        uint8 wisdom;
        uint8 charisma;
        uint8 luck; // dynamically generated, not stored
    }

    /// @notice Creates a new Stats instance with all stats set to 0.
    /// @return A new Stats instance with all stats set to 0.
    function newStats() external pure returns (Stats memory) {
        return
            Stats({
                strength: 0,
                dexterity: 0,
                vitality: 0,
                intelligence: 0,
                wisdom: 0,
                charisma: 0,
                luck: 0
            });
    }

    /// @notice applies stat boosts to adventurer
    /// @param self The Adventurer to apply stat boosts to.
    /// @param stats The stat boosts to apply to the adventurer.
    function applyStats(Stats memory self, Stats memory stats) external pure {
        self.strength += stats.strength;
        self.dexterity += stats.dexterity;
        self.vitality += stats.vitality;
        self.charisma += stats.charisma;
        self.intelligence += stats.intelligence;
        self.wisdom += stats.wisdom;
    }

    /// @notice removes stat boosts from adventurer
    /// @param self The Stats to remove stat boosts from.
    /// @param stats The stat boosts to remove from the adventurer.
    function removeStats(Stats memory self, Stats memory stats) external pure {
        self.strength -= stats.strength;
        self.dexterity -= stats.dexterity;
        self.vitality -= stats.vitality;
        self.charisma -= stats.charisma;
        self.intelligence -= stats.intelligence;
        self.wisdom -= stats.wisdom;
    }

    // @notice This function adds a boost to an adventurer's attributes based on a provided suffix.
    // Each suffix corresponds to a unique combination of attribute enhancements.
    //
    // The following enhancements are available:
    // - of_Power: Increases the adventurer's Strength by 3 points.
    // - of_Giant: Increases the adventurer's Vitality by 3 points.
    // - of_Titans: Increases the adventurer's Strength by 2 points and Charisma by 1 point.
    // - of_Skill: Increases the adventurer's Dexterity by 3 points.
    // - of_Perfection: Increases the adventurer's Strength, Dexterity, and Vitality by 1 point each.
    // - of_Brilliance: Increases the adventurer's Intelligence by 3 points.
    // - of_Enlightenment: Increases the adventurer's Wisdom by 3 points.
    // - of_Protection: Increases the adventurer's Vitality by 2 points and Dexterity by 1 point.
    // - of_Anger: Increases the adventurer's Strength by 2 points and Dexterity by 1 point.
    // - of_Rage: Increases the adventurer's Strength, Charisma, and Wisdom by 1 point each.
    // - of_Fury: Increases the adventurer's Vitality, Charisma, and Intelligence by 1 point each.
    // - of_Vitriol: Increases the adventurer's Intelligence by 2 points and Wisdom by 1 point.
    // - of_the_Fox: Increases the adventurer's Dexterity by 2 points and Charisma by 1 point.
    // - of_Detection: Increases the adventurer's Wisdom by 2 points and Dexterity by 1 point.
    // - of_Reflection: Increases the adventurer's Intelligence by 1 point and Wisdom by 2 points.
    // - of_the_Twins: Increases the adventurer's Charisma by 3 points.
    //
    // @param self A mutable reference to the Adventurer Stats on which the function operates.
    // @param suffix A uint8 value representing the suffix tied to the attribute enhancement.
    function applySuffixBoost(Stats memory self, uint8 suffix) public pure {
        if (suffix == ItemSuffix.of_Power) {
            self.strength += 3;
        } else if (suffix == ItemSuffix.of_Giant) {
            self.vitality += 3;
        } else if (suffix == ItemSuffix.of_Titans) {
            self.strength += 2;
            self.charisma += 1;
        } else if (suffix == ItemSuffix.of_Skill) {
            self.dexterity += 3;
        } else if (suffix == ItemSuffix.of_Perfection) {
            self.strength += 1;
            self.dexterity += 1;
            self.vitality += 1;
        } else if (suffix == ItemSuffix.of_Brilliance) {
            self.intelligence += 3;
        } else if (suffix == ItemSuffix.of_Enlightenment) {
            self.wisdom += 3;
        } else if (suffix == ItemSuffix.of_Protection) {
            self.vitality += 2;
            self.dexterity += 1;
        } else if (suffix == ItemSuffix.of_Anger) {
            self.strength += 2;
            self.dexterity += 1;
        } else if (suffix == ItemSuffix.of_Rage) {
            self.strength += 1;
            self.charisma += 1;
            self.wisdom += 1;
        } else if (suffix == ItemSuffix.of_Fury) {
            self.vitality += 1;
            self.charisma += 1;
            self.intelligence += 1;
        } else if (suffix == ItemSuffix.of_Vitriol) {
            self.intelligence += 2;
            self.wisdom += 1;
        } else if (suffix == ItemSuffix.of_the_Fox) {
            self.dexterity += 2;
            self.charisma += 1;
        } else if (suffix == ItemSuffix.of_Detection) {
            self.wisdom += 2;
            self.dexterity += 1;
        } else if (suffix == ItemSuffix.of_Reflection) {
            self.intelligence += 1;
            self.wisdom += 2;
        } else if (suffix == ItemSuffix.of_the_Twins) {
            self.charisma += 3;
        }
    }

    /// @notice removes stat boosts from adventurer
    /// @param self The Stats to remove stat boosts from.
    /// @param suffix The suffix to remove from the adventurer's stats.
    function removeSuffixBoost(Stats memory self, uint8 suffix) external pure {
        if (suffix == ItemSuffix.of_Power) {
            self.strength -= 3;
        } else if (suffix == ItemSuffix.of_Giant) {
            self.vitality -= 3;
        } else if (suffix == ItemSuffix.of_Titans) {
            self.strength -= 2;
            self.charisma -= 1;
        } else if (suffix == ItemSuffix.of_Skill) {
            self.dexterity -= 3;
        } else if (suffix == ItemSuffix.of_Perfection) {
            self.strength -= 1;
            self.dexterity -= 1;
            self.vitality -= 1;
        } else if (suffix == ItemSuffix.of_Brilliance) {
            self.intelligence -= 3;
        } else if (suffix == ItemSuffix.of_Enlightenment) {
            self.wisdom -= 3;
        } else if (suffix == ItemSuffix.of_Protection) {
            self.vitality -= 2;
            self.dexterity -= 1;
        } else if (suffix == ItemSuffix.of_Anger) {
            self.strength -= 2;
            self.dexterity -= 1;
        } else if (suffix == ItemSuffix.of_Rage) {
            self.strength -= 1;
            self.charisma -= 1;
            self.wisdom -= 1;
        } else if (suffix == ItemSuffix.of_Fury) {
            self.vitality -= 1;
            self.charisma -= 1;
            self.intelligence -= 1;
        } else if (suffix == ItemSuffix.of_Vitriol) {
            self.intelligence -= 2;
            self.wisdom -= 1;
        } else if (suffix == ItemSuffix.of_the_Fox) {
            self.dexterity -= 2;
            self.charisma -= 1;
        } else if (suffix == ItemSuffix.of_Detection) {
            self.wisdom -= 2;
            self.dexterity -= 1;
        } else if (suffix == ItemSuffix.of_Reflection) {
            self.intelligence -= 1;
            self.wisdom -= 2;
        } else if (suffix == ItemSuffix.of_the_Twins) {
            self.charisma -= 3;
        }
    }

    /// @notice Generates starting stats for the Adventurer.
    /// @param seed The seed to generate the stats from.
    /// @return The starting stats.
    function generateStartingStats(uint64 seed) external pure returns (Stats memory) {
        uint64 entropy;
        uint8 stat1;
        uint8 stat2;
        uint8 stat3;
        uint8 stat4;
        uint8 stat5;
        uint8 stat6;
        uint8 stat7;
        uint8 stat8;
        uint8 stat9;

        (entropy, stat1) = uint64SafeDivMod(seed, SIX_NZ);
        (entropy, stat2) = uint64SafeDivMod(entropy, SIX_NZ);
        (entropy, stat3) = uint64SafeDivMod(entropy, SIX_NZ);
        (entropy, stat4) = uint64SafeDivMod(entropy, SIX_NZ);
        (entropy, stat5) = uint64SafeDivMod(entropy, SIX_NZ);
        (entropy, stat6) = uint64SafeDivMod(entropy, SIX_NZ);
        (entropy, stat7) = uint64SafeDivMod(entropy, SIX_NZ);
        (entropy, stat8) = uint64SafeDivMod(entropy, SIX_NZ);
        (, stat9) = uint64SafeDivMod(entropy, SIX_NZ);

        Stats memory stats = Stats(0, 0, 0, 0, 0, 0, 0);

        applyStat(stats, stat1);
        applyStat(stats, stat2);
        applyStat(stats, stat3);
        applyStat(stats, stat4);
        applyStat(stats, stat5);
        applyStat(stats, stat6);
        applyStat(stats, stat7);
        applyStat(stats, stat8);
        applyStat(stats, stat9);

        return stats;
    }

    /// @notice applies a stat to the adventurer
    /// @param self The Stats to apply the stat to.
    /// @param stat The stat to apply.
    function applyStat(Stats memory self, uint8 stat) public pure {
        if (stat == 0) {
            self.strength += 1;
        } else if (stat == 1) {
            self.dexterity += 1;
        } else if (stat == 2) {
            self.vitality += 1;
        } else if (stat == 3) {
            self.intelligence += 1;
        } else if (stat == 4) {
            self.wisdom += 1;
        } else if (stat == 5) {
            self.charisma += 1;
        } else {
            revert StatsOutOfRangeError();
        }
    }

    function uint64SafeDivMod(uint64 a, uint8 b) internal pure returns (uint64, uint8) {
        uint64 quotient = a / b;
        uint8 remainder = uint8(a % b);
        return (quotient, remainder);
    }
}
