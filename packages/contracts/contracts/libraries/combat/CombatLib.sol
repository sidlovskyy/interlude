// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../Types.sol";

import "./CombatConstants.sol";

library CombatLib {
    error InvalidSlotError();
    error InvalidTierError();

    /// @notice Calculates the damage dealt to a defender based on various combat specifications and statistics
    /// @dev This function computes elemental adjusted damage, strength bonus, critical hit bonus, and weapon special bonus to find out the total damage.
    /// @param weapon The weapon Types.CombatSpec of the attacker
    /// @param armor The armor Types.CombatSpec of the defender
    /// @param minimumDamage The minimum damage the attacker can inflict
    /// @param attackerStrength The strength statistic of the attacker
    /// @param defenderStrength The strength statistic of the defender (Note: unused in this function, can potentially be removed if not needed elsewhere)
    /// @param criticalHitChance The probability for a critical hit expressed as an integer between 0 and 100
    /// @param criticalHitRnd A random value to determine certain random aspects of the combat, like critical hits
    /// @return Returns a CombatResult object containing detailed damage calculations, including base attack, base armor, elemental adjusted damage, strength bonus, critical hit bonus, weapon special bonus, and total damage inflicted.
    function calculateDamage(
        Types.CombatSpec memory weapon,
        Types.CombatSpec memory armor,
        uint8 minimumDamage,
        uint8 attackerStrength,
        uint8 defenderStrength,
        uint8 criticalHitChance,
        uint8 criticalHitRnd
    ) public pure returns (Types.CombatResult memory) {
        // get base attack and armor
        uint16 baseAttack = getAttackHp(weapon);
        uint16 baseArmor = getArmorHp(armor);

        // get damage adjusted for elemental
        uint16 elementalAdjustedDamage = getElementalAdjustedDamage(
            baseAttack,
            weapon.itemType,
            armor.itemType
        );

        // get strength bonus
        uint16 strengthBonus = getStrengthBonus(
            elementalAdjustedDamage,
            attackerStrength
        );

        // get critical hit bonus using strength adjusted elemental damage
        uint16 criticalHitBonus = getCriticalHitBonus(
            elementalAdjustedDamage,
            criticalHitChance,
            criticalHitRnd
        );

        // get weapon special damage bonus using strength adjusted elemental damage
        // @dev this is a name prefix match for Loot Survivor
        uint16 weaponSpecialBonus = getWeaponSpecialBonus(
            elementalAdjustedDamage,
            weapon.specials,
            armor.specials
        );

        // total the damage
        uint16 totalAttack = elementalAdjustedDamage +
                    strengthBonus +
                    criticalHitBonus +
                    weaponSpecialBonus;

        uint16 totalDamage = minimumDamage;
        if (totalAttack > baseArmor + minimumDamage) {
            totalDamage = totalAttack - baseArmor;
        }

        // return the resulting damages
        return
            Types.CombatResult({
            baseAttack: baseAttack,
            baseArmor: baseArmor,
            elementalAdjustedDamage: elementalAdjustedDamage,
            strengthBonus: strengthBonus,
            criticalHitBonus: criticalHitBonus,
            weaponSpecialBonus: weaponSpecialBonus,
            totalDamage: totalDamage
        });
    }

    /// @notice gets the attack HP of a weapon
    /// @param weapon: the weapon used to attack
    /// @return uint16: the attack HP of the weapon
    function getAttackHp(
        Types.CombatSpec memory weapon
    ) internal pure returns (uint16) {
        // TODO: This could be simplified
        if (weapon.tier == Types.Tier.T1)
            return weapon.level * getTierDamageMultiplier(Types.Tier.T1);
        if (weapon.tier == Types.Tier.T2)
            return weapon.level * getTierDamageMultiplier(Types.Tier.T2);
        if (weapon.tier == Types.Tier.T3)
            return weapon.level * getTierDamageMultiplier(Types.Tier.T3);
        if (weapon.tier == Types.Tier.T4)
            return weapon.level * getTierDamageMultiplier(Types.Tier.T4);
        if (weapon.tier == Types.Tier.T5)
            return weapon.level * getTierDamageMultiplier(Types.Tier.T5);
        return 0;
    }

    /// @notice gets the armor HP of a piece of armor
    /// @param armor: the armor worn by the defender
    /// @return u16: the armor HP of the armor
    function getArmorHp(
        Types.CombatSpec memory armor
    ) internal pure returns (uint16) {
        // TODO: This could be simplified
        if (armor.tier == Types.Tier.T1)
            return armor.level * getTierDamageMultiplier(Types.Tier.T1);
        if (armor.tier == Types.Tier.T2)
            return armor.level * getTierDamageMultiplier(Types.Tier.T2);
        if (armor.tier == Types.Tier.T3)
            return armor.level * getTierDamageMultiplier(Types.Tier.T3);
        if (armor.tier == Types.Tier.T4)
            return armor.level * getTierDamageMultiplier(Types.Tier.T4);
        if (armor.tier == Types.Tier.T5)
            return armor.level * getTierDamageMultiplier(Types.Tier.T5);
        return 0;
    }

    /// @notice Adjusts the damage dealt based on the elemental compatibility of the weapon and armor types
    /// @param damage: the initial damage value
    /// @param weaponType: the elemental type of the weapon
    /// @param armorType: the elemental type of the armor
    /// @return uint16: the adjusted damage value after considering the elemental effectiveness
    function getElementalAdjustedDamage(
        uint16 damage,
        Types.ItemType weaponType,
        Types.ItemType armorType
    ) internal pure returns (uint16) {
        // elemental damage impact is based on global constants
        uint16 elementalEffect = damage / CombatSettings.ELEMENTAL_DAMAGE_BONUS;

        // get weapon and qualify effectiveness of weapon against armor
        Types.WeaponEffectiveness weaponEffectiveness = getElementalEffectiveness(
            weaponType,
            armorType
        );
        if (weaponEffectiveness == Types.WeaponEffectiveness.Weak)
            return damage - elementalEffect;
        if (weaponEffectiveness == Types.WeaponEffectiveness.Fair) return damage;
        return damage + elementalEffect;
    }

    /// @notice gets the effectiveness of a weapon against armor
    /// @param weaponType: the type of weapon used to attack
    /// @param armorType: the type of armor worn by the defender
    /// @return WeaponEffectiveness: the effectiveness of the weapon against the armor
    function getElementalEffectiveness(
        Types.ItemType weaponType,
        Types.ItemType armorType
    ) internal pure returns (Types.WeaponEffectiveness) {
        if (weaponType == Types.ItemType.None) return Types.WeaponEffectiveness.Fair;
        // Magic is strong against metal, fair against cloth, and weak against hide
        if (weaponType == Types.ItemType.Magic_or_Cloth) {
            // weapon is strong against no armor
            if (armorType == Types.ItemType.None) return Types.WeaponEffectiveness.Strong;
            if (armorType == Types.ItemType.Magic_or_Cloth)
                return Types.WeaponEffectiveness.Fair;
            if (armorType == Types.ItemType.Blade_or_Hide)
                return Types.WeaponEffectiveness.Weak;
            if (armorType == Types.ItemType.Bludgeon_or_Metal)
                return Types.WeaponEffectiveness.Strong;
        } else if (weaponType == Types.ItemType.Blade_or_Hide) {
            // weapon is strong against no armor
            if (armorType == Types.ItemType.None) return Types.WeaponEffectiveness.Strong;
            if (armorType == Types.ItemType.Magic_or_Cloth)
                return Types.WeaponEffectiveness.Strong;
            if (armorType == Types.ItemType.Blade_or_Hide)
                return Types.WeaponEffectiveness.Fair;
            if (armorType == Types.ItemType.Bludgeon_or_Metal)
                return Types.WeaponEffectiveness.Weak;
        } else if (weaponType == Types.ItemType.Bludgeon_or_Metal) {
            // weapon is strong against no armor
            if (armorType == Types.ItemType.None) return Types.WeaponEffectiveness.Strong;
            if (armorType == Types.ItemType.Bludgeon_or_Metal)
                return Types.WeaponEffectiveness.Fair;
            if (armorType == Types.ItemType.Blade_or_Hide)
                return Types.WeaponEffectiveness.Strong;
            if (armorType == Types.ItemType.Magic_or_Cloth)
                return Types.WeaponEffectiveness.Weak;
        }
        return Types.WeaponEffectiveness.Fair;
    }

    /// @notice determines if the attack is a critical hit
    /// @param chance: the chance of a critical hit
    /// @param rnd: the random value used to determine if the attack is a critical hit
    /// @return bool: true if the attack is a critical hit, false otherwise
    /// @dev this function scales the chance around a u8 (1-255) for uniform distribution
    function isCriticalHit(uint8 chance, uint8 rnd) public pure returns (bool) {
        uint16 scaledChance = uint16(chance) * 255 / 100;
        return scaledChance > rnd;
    }

    /// @notice calculates the bonus damage done by a critical hit
    /// @param baseDamage: the base damage done by the attacker
    /// @param criticalHitChance: the chance of a critical hit
    /// @param rnd: the random value used to determine if the attack is a critical hit
    /// @return uint16: the bonus damage done by a critical hit
    function getCriticalHitBonus(uint16 baseDamage, uint8 criticalHitChance, uint8 rnd) public pure returns (uint16) {
        bool isCritical = isCriticalHit(criticalHitChance, rnd);
        if (isCritical) {
            return baseDamage;
        } else {
            return 0;
        }
    }

    /// @notice calculates the bonus damage done by a weapon as a result of the weapon special2
    /// @param baseDamage: the base damage done by the attacker
    /// @param weaponPrefix1: the prefix of the weapon used to attack
    /// @param armorPrefix1: the prefix of the armor worn by the defender
    /// @return uint16: the bonus damage done by a special item
    function getSpecial2Bonus(uint16 baseDamage, uint8 weaponPrefix1, uint8 armorPrefix1) internal pure returns (uint16) {
        if (weaponPrefix1 != 0 && weaponPrefix1 == armorPrefix1) {
            return baseDamage * CombatSettings.SPECIAL2_DAMAGE_MULTIPLIER;
        } else {
            return 0;
        }
    }

    /// @notice calculates the bonus damage done by a weapon as a result of the weapon special3
    /// @param baseDamage: the base damage done by the attacker
    /// @param weaponPrefix2: the prefix of the weapon used to attack
    /// @param armorPrefix2: the prefix of the armor worn by the defender
    /// @return uint16: the bonus damage done by a special item
    function getSpecial3Bonus(uint16 baseDamage, uint8 weaponPrefix2, uint8 armorPrefix2) internal pure returns (uint16) {
        if (weaponPrefix2 != 0 && weaponPrefix2 == armorPrefix2) {
            return baseDamage * CombatSettings.SPECIAL3_DAMAGE_MULTIPLIER;
        } else {
            return 0;
        }
    }

    /// @notice calculates the bonus damage done by a weapon as a result of the weapon special2 and special3
    /// @param baseDamage: the base damage done by the attacker
    /// @param weaponSpecials: the special2 of the weapon used to attack
    /// @param armorSpecials: the special2 of the armor worn by the defender
    /// @return uint16: the bonus damage done by a special item
    function getWeaponSpecialBonus(
        uint16 baseDamage,
        Types.SpecialPowers memory weaponSpecials,
        Types.SpecialPowers memory armorSpecials
    ) internal pure returns (uint16) {
        uint16 special2Bonus = getSpecial2Bonus(
            baseDamage,
            weaponSpecials.special2,
            armorSpecials.special2
        );
        uint16 special3Bonus = getSpecial3Bonus(
            baseDamage,
            weaponSpecials.special3,
            armorSpecials.special3
        );
        return special2Bonus + special3Bonus;
    }

    /// @notice calculates the bonus damage done by adventurer strength
    /// @param damage: the base damage done by the attacker
    /// @param strength: the strength stat of the adventurer
    /// @return uint16: the bonus damage done by adventurer strength
    function getStrengthBonus(
        uint16 damage,
        uint8 strength
    ) internal pure returns (uint16) {
        if (strength == 0) return 0;
        return (damage * strength * CombatSettings.STRENGTH_DAMAGE_BONUS) / 100;
    }

    /// @notice gets random level for enemy
    /// @param adventurerLevel: the level of the adventurer
    /// @param seed: a random value used to determine the level
    /// @return uint16: the random level
    function getRandomLevel(
        uint8 adventurerLevel,
        uint16 seed
    ) public pure returns (uint16) {
        uint16 baseLevel = 1 + uint16(seed % (adventurerLevel * 3));

        // add discrete difficulty increases based on adventurer level
        if (adventurerLevel >= 50) {
            return baseLevel + 80;
        } else if (adventurerLevel >= 40) {
            return baseLevel + 40;
        } else if (adventurerLevel >= 30) {
            return baseLevel + 20;
        } else if (adventurerLevel >= 20) {
            return baseLevel + 10;
        } else {
            return baseLevel;
        }
    }

    /// @notice gets enemy starting health
    /// @param adventurerLevel: the level of the adventurer
    /// @param seed: a random value used to determine the enemy's starting health
    /// @return uint16: the enemy's starting health
    function getRandomStartingHealth(
        uint8 adventurerLevel,
        uint16 seed
    ) public pure returns (uint16) {
        uint16 health = 1 + uint16(seed % (adventurerLevel * uint16(20)));

        // add discrete difficulty increases based on adventurer level
        if (adventurerLevel >= 50) {
            return health + 500;
        } else if (adventurerLevel >= 40) {
            return health + 400;
        } else if (adventurerLevel >= 30) {
            return health + 200;
        } else if (adventurerLevel >= 20) {
            return health + 100;
        } else {
            return health + 10;
        }
    }

    /// @notice gets level from xp
    /// @param xp: the xp to get the level for
    /// @return uint8: the level for the given xp
    function getLevelFromXp(uint16 xp) public pure returns (uint8) {
        if (xp == 0) return 1;
        return sqrt(xp);
    }

    // TODO: Use math sqrt
    function sqrt(uint16 x) internal pure returns (uint8) {
        if (x == 0) return 0;
        uint16 z = (x + 1) / 2;
        uint16 y = x;
        while (z < y) {
            y = z;
            z = (x / z + z) / 2;
        }
        return uint8(y);
    }

    // TODO: Make this part of the combat spec
    /// @notice gets the base reward for defeating an entity.
    /// @param spec: the combat spec for the defeated entity
    /// @param adventurerLevel: the level of the adventurer
    /// @return uint16: the base reward
    function getBaseReward(
        Types.CombatSpec memory spec,
        uint8 adventurerLevel
    ) public pure returns (uint16) {
        uint16 levelDecayPercentage = uint16(adventurerLevel) * 2;
        if (levelDecayPercentage >= CombatSettings.MAX_XP_DECAY) {
            levelDecayPercentage = CombatSettings.MAX_XP_DECAY;
        }

        uint16 tierMultiplier;
        if (spec.tier == Types.Tier.None) {
            revert InvalidTierError();
        } else if (spec.tier == Types.Tier.T1) {
            tierMultiplier = getXpMultiplier(Types.Tier.T1);
        } else if (spec.tier == Types.Tier.T2) {
            tierMultiplier = getXpMultiplier(Types.Tier.T2);
        } else if (spec.tier == Types.Tier.T3) {
            tierMultiplier = getXpMultiplier(Types.Tier.T3);
        } else if (spec.tier == Types.Tier.T4) {
            tierMultiplier = getXpMultiplier(Types.Tier.T4);
        } else if (spec.tier == Types.Tier.T5) {
            tierMultiplier = getXpMultiplier(Types.Tier.T5);
        }

        uint16 rewardAmount = (tierMultiplier * spec.level) /
                        CombatSettings.XP_REWARD_DIVISOR;

        // apply level decay percentage on reward_amount and return
        return (rewardAmount * (100 - levelDecayPercentage)) / 100;
    }

    /// @notice converts a uint8 to a slot
    /// @param value: the uint8 value to convert
    /// @return Slot: the slot of the uint8 value
    function u8ToSlot(uint8 value) internal pure returns (Types.Slot) {
        if (value == 1) return Types.Slot.Weapon;
        if (value == 2) return Types.Slot.Chest;
        if (value == 3) return Types.Slot.Head;
        if (value == 4) return Types.Slot.Waist;
        if (value == 5) return Types.Slot.Foot;
        if (value == 6) return Types.Slot.Hand;
        if (value == 7) return Types.Slot.Neck;
        if (value == 8) return Types.Slot.Ring;
        return Types.Slot.None;
    }

    /// @notice converts a slot to a uint8
    /// @param slot: the slot to convert
    /// @return uint8: the uint8 value of the slot
    function slotToU8(Types.Slot slot) public pure returns (uint8) {
        if (slot == Types.Slot.None) return 0;
        if (slot == Types.Slot.Weapon) return 1;
        if (slot == Types.Slot.Chest) return 2;
        if (slot == Types.Slot.Head) return 3;
        if (slot == Types.Slot.Waist) return 4;
        if (slot == Types.Slot.Foot) return 5;
        if (slot == Types.Slot.Hand) return 6;
        if (slot == Types.Slot.Neck) return 7;
        if (slot == Types.Slot.Ring) return 8;
        revert InvalidSlotError();
    }

    /// @notice converts a uint8 to a tier
    /// @param value: the uint8 value to convert
    /// @return Tier: the tier of the uint8 value
    function u8ToTier(uint8 value) internal pure returns (Types.Tier) {
        if (value == 1) return Types.Tier.T1;
        if (value == 2) return Types.Tier.T2;
        if (value == 3) return Types.Tier.T3;
        if (value == 4) return Types.Tier.T4;
        if (value == 5) return Types.Tier.T5;
        return Types.Tier.None;
    }

    /// @notice converts a uint8 to an item type
    /// @param value: the uint8 value to convert
    /// @return Type: the item type of the uint8 value
    function u8ToType(uint8 value) internal pure returns (Types.ItemType) {
        if (value == 1) return Types.ItemType.Magic_or_Cloth;
        if (value == 2) return Types.ItemType.Blade_or_Hide;
        if (value == 3) return Types.ItemType.Bludgeon_or_Metal;
        if (value == 4) return Types.ItemType.Necklace;
        if (value == 5) return Types.ItemType.Ring;
        return Types.ItemType.None;
    }

    /// @notice determines if the adventurer can avoid the threat based on their level and relevant stat
    /// @param adventurerLevel: the level of the adventurer
    /// @param relevantStat: the stat that is relevant to the threat
    /// @param rnd: a uint8 random value used to determine if the adventurer can avoid the threat
    /// @return bool: whether or not the adventurer can avoid the threat
    function abilityBasedAvoidThreat(uint8 adventurerLevel, uint8 relevantStat, uint8 rnd) public pure returns (bool) {
        if (relevantStat >= adventurerLevel) {
            return true;
        } else {
            uint16 scaledChance = ((uint16(adventurerLevel) * rnd) / 255);
            return relevantStat > scaledChance;
        }
    }

    // Determines xp multiplier for each tier
    function getXpMultiplier(Types.Tier tier) internal pure returns (uint16) {
        if (tier == Types.Tier.T1) return 5;
        if (tier == Types.Tier.T2) return 4;
        if (tier == Types.Tier.T3) return 3;
        if (tier == Types.Tier.T4) return 2;
        if (tier == Types.Tier.T5) return 1;
        return 0;
    }

    // Determines damage multiplier for each tier
    function getTierDamageMultiplier(Types.Tier tier) internal pure returns (uint16) {
        if (tier == Types.Tier.T1) return 5;
        if (tier == Types.Tier.T2) return 4;
        if (tier == Types.Tier.T3) return 3;
        if (tier == Types.Tier.T4) return 2;
        if (tier == Types.Tier.T5) return 1;
        return 0;
    }
}
