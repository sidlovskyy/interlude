// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

enum WeaponEffectiveness {
    Weak,
    Fair,
    Strong
}

enum ItemType {
    None,
    Magic_or_Cloth,
    Blade_or_Hide,
    Bludgeon_or_Metal,
    Necklace,
    Ring
}

enum Tier {
    None,
    T1,
    T2,
    T3,
    T4,
    T5
}

enum Slot {
    None,
    Weapon,
    Chest,
    Head,
    Waist,
    Foot,
    Hand,
    Neck,
    Ring
}

/// @dev this is a struct for providing special item abilities
struct SpecialPowers {
    uint8 special1;
    uint8 special2;
    uint8 special3;
}

/// @dev this is a struct for providing combat specifications
struct CombatSpec {
    Tier tier;
    ItemType itemType;
    uint16 level;
    SpecialPowers specials;
}

/// Used for providing combat results
/// @dev this is a struct for returning the results of a combat calculation
struct CombatResult {
    uint16 baseAttack;
    uint16 baseArmor;
    uint16 elementalAdjustedDamage;
    uint16 strengthBonus;
    uint16 criticalHitBonus;
    uint16 weaponSpecialBonus;
    uint16 totalDamage;
}
