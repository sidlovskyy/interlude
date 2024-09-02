// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../Types.sol";

import "../combat/CombatLib.sol";

import "./BeastConstants.sol";

library BeastLib {
    using CombatLib for Types.CombatSpec;

    error InvalidWeaponError();
    error InvalidBeastTierError();
    error WeaponCannotBeNecklaceOrRingError();

    /// @notice gets the starter beast
    /// @param starterWeaponType: the type of weapon the adventurer starts with
    /// @param seed: the random seed
    /// @return a beast that is weak against the weapon type
    function getStarterBeast(
        Types.ItemType starterWeaponType,
        uint32 seed
    ) external pure returns (Types.Beast memory) {
        uint8 beastId = uint8(BeastId.Gnome);

        if (starterWeaponType == Types.ItemType.None) {
            revert InvalidWeaponError();
        } else if (starterWeaponType == Types.ItemType.Magic_or_Cloth) {
            beastId = uint8(seed % 5) + BeastId.Troll;
        } else if (starterWeaponType == Types.ItemType.Blade_or_Hide) {
            beastId = uint8(seed % 5) + BeastId.Fairy;
        } else if (starterWeaponType == Types.ItemType.Bludgeon_or_Metal) {
            beastId = uint8(seed % 5) + BeastId.Bear;
        } else if (
            starterWeaponType == Types.ItemType.Necklace ||
            starterWeaponType == Types.ItemType.Ring
        ) {
            revert WeaponCannotBeNecklaceOrRingError();
        }

        return
            Types.Beast({
                id: beastId,
                startingHealth: BeastSettings.STARTER_BEAST_HEALTH,
                combatSpec: Types.CombatSpec({
                    tier: getTier(beastId),
                    itemType: getType(beastId),
                    level: 1,
                    specials: Types.SpecialPowers({
                        special1: 0,
                        special2: 0,
                        special3: 0
                    })
                })
            });
    }

    /// @notice gets the beast id
    /// @param seed: the random seed
    /// @return the beast id
    function getBeastId(uint32 seed) external pure returns (uint8) {
        return uint8((seed % uint8(BeastId.MAX_ID)) + 1);
    }

    /// @notice gets the starting health of the beast
    /// @param adventurerLevel: the level of the adventurer
    /// @param rnd: the random value used to generate the random number
    /// @return the starting health of the beast
    function getStartingHealth(
        uint8 adventurerLevel,
        uint16 rnd
    ) external pure returns (uint16) {
        // Delete this function to combat system but pass in difficulty parameters
        // which control when and how quickly beasts health increases
        uint16 beastHealth = CombatLib.getRandomStartingHealth(
            adventurerLevel,
            rnd
        );

        // if the beast health provided by combat library
        // is higher than the max allowed for a beast
        if (beastHealth > BeastSettings.MAXIMUM_HEALTH) {
            // return max
            return BeastSettings.MAXIMUM_HEALTH;
        } else {
            // else return health from combat lib
            return beastHealth;
        }
    }

    /// @notice gets the specials for the beast
    /// @param special2Seed: the random seed for the second special
    /// @param special3Seed: the random seed for the third special
    /// @return the specials for the beast
    function getSpecials(uint8 special2Seed, uint8 special3Seed) external pure returns (Types.SpecialPowers memory) {
        return
            Types.SpecialPowers({
                special1: 0,
                special2: uint8(1 + (special2Seed % BeastSettings.MAX_SPECIAL2)),
                special3: uint8(1 + (special3Seed % BeastSettings.MAX_SPECIAL3))
            });
    }

    /// @notice gets the level of the beast
    /// @param adventurerLevel: the level of the adventurer
    /// @param rnd: the random value used to generate the random number
    /// @return the level of the beast
    function getLevel(
        uint8 adventurerLevel,
        uint16 rnd
    ) external pure returns (uint16) {
        return CombatLib.getRandomLevel(adventurerLevel, rnd);
    }

    /// @notice attempts to flee from the beast
    /// @param adventurerLevel: the level of the adventurer
    /// @param adventurerDexterity: the dexterity of the adventurer
    /// @param rnd: the random value used to generate the random number
    /// @return true if the adventurer avoided the ambush, false otherwise
    function attemptFlee(
        uint8 adventurerLevel,
        uint8 adventurerDexterity,
        uint8 rnd
    ) external pure returns (bool) {
        return CombatLib.abilityBasedAvoidThreat(adventurerLevel, adventurerDexterity, rnd);
    }

    /// @notice gets the xp reward for defeating a beast
    /// @param self: the beast being defeated
    /// @param adventurerLevel: the level of the adventurer
    /// @return the xp reward for defeating the beast
    function getXpReward(
        Types.Beast memory self,
        uint8 adventurerLevel
    ) public pure returns (uint16) {
        uint16 xpReward = self.combatSpec.getBaseReward(adventurerLevel);
        if (xpReward < BeastSettings.MINIMUM_XP_REWARD) {
            return BeastSettings.MINIMUM_XP_REWARD;
        } else {
            return xpReward;
        }
    }

    /// @notice gets the gold reward for defeating a beast
    /// @param self: the beast being defeated
    /// @return the gold reward for defeating the beast
    function getGoldReward(Types.Beast memory self) public pure returns (uint16) {
        if (self.combatSpec.tier == Types.Tier.T1) {
            return
                (GoldMultiplier.T1 * self.combatSpec.level) /
                BeastSettings.GOLD_REWARD_DIVISOR;
        } else if (self.combatSpec.tier == Types.Tier.T2) {
            return
                (GoldMultiplier.T2 * self.combatSpec.level) /
                BeastSettings.GOLD_REWARD_DIVISOR;
        } else if (self.combatSpec.tier == Types.Tier.T3) {
            return
                (GoldMultiplier.T3 * self.combatSpec.level) /
                BeastSettings.GOLD_REWARD_DIVISOR;
        } else if (self.combatSpec.tier == Types.Tier.T4) {
            return
                (GoldMultiplier.T4 * self.combatSpec.level) /
                BeastSettings.GOLD_REWARD_DIVISOR;
        } else if (self.combatSpec.tier == Types.Tier.T5) {
            return
                (GoldMultiplier.T5 * self.combatSpec.level) /
                BeastSettings.GOLD_REWARD_DIVISOR;
        } else {
            revert InvalidBeastTierError();
        }
    }

    /// @notice gets the type of a beast
    /// @param id: the id of the beast
    /// @return the type of the beast
    function getType(uint8 id) public pure returns (Types.ItemType) {
        if (id < 26) {
            return Types.ItemType.Magic_or_Cloth;
        } else if (id < 51) {
            return Types.ItemType.Blade_or_Hide;
        } else if (id < 76) {
            return Types.ItemType.Bludgeon_or_Metal;
        } else {
            return Types.ItemType.None;
        }
    }

    /// @notice gets the tier of a beast
    /// @param id: the id of the beast
    /// @return the tier of the beast
    function getTier(uint8 id) public pure returns (Types.Tier) {
        if (isT1(id)) {
            return Types.Tier.T1;
        } else if (isT2(id)) {
            return Types.Tier.T2;
        } else if (isT3(id)) {
            return Types.Tier.T3;
        } else if (isT4(id)) {
            return Types.Tier.T4;
        } else {
            return Types.Tier.T5;
        }
    }

    /// @notice gets the critical hit chance for a beast
    /// @param adventurerLevel: the level of the adventurer
    /// @param isAmbush: whether the beast is being ambushed
    /// @return the critical hit chance for the beast
    function getCriticalHitChance(
        uint8 adventurerLevel,
        bool isAmbush
    ) external pure returns (uint8) {
        uint16 chance;

        // critical hit chance is higher on ambush
        if (isAmbush) {
            chance = uint16(
                adventurerLevel * BeastSettings.CRITICAL_HIT_AMBUSH_MULTIPLIER
            );
        } else {
            chance = uint16(
                adventurerLevel * BeastSettings.CRITICAL_HIT_LEVEL_MULTIPLIER
            );
        }

        // Cap chance at 100%
        if (chance > 100) {
            return 100;
        } else {
            return uint8(chance);
        }
    }

    /// @notice checks if a beast is T1
    /// @param id: the id of the beast
    /// @return true if the beast is T1, false otherwise
    function isT1(uint8 id) internal pure returns (bool) {
        return
            (id >= 1 && id <= 5) ||
            (id >= 26 && id < 31) ||
            (id >= 51 && id < 56);
    }

    /// @notice checks if a beast is T2
    /// @param id: the id of the beast
    /// @return true if the beast is T2, false otherwise
    function isT2(uint8 id) internal pure returns (bool) {
        return
            (id >= 6 && id < 11) ||
            (id >= 31 && id < 36) ||
            (id >= 56 && id < 61);
    }

    /// @notice checks if a beast is T3
    /// @param id: the id of the beast
    /// @return true if the beast is T3, false otherwise
    function isT3(uint8 id) internal pure returns (bool) {
        return
            (id >= 11 && id < 16) ||
            (id >= 36 && id < 41) ||
            (id >= 61 && id < 66);
    }

    /// @notice checks if a beast is T4
    /// @param id: the id of the beast
    /// @return true if the beast is T4, false otherwise
    function isT4(uint8 id) internal pure returns (bool) {
        return
            (id >= 16 && id < 21) ||
            (id >= 41 && id < 46) ||
            (id >= 66 && id < 71);
    }
}
