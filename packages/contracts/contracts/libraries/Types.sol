// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library Types {
    struct Adventurer {
        uint16 health;
        uint16 xp;
        uint16 gold;
        uint16 beastHealth;
        uint8 statUpgradesAvailable;
        Stats stats;
        Equipment equipment;
        uint8 battleActionCount;
        bool mutated;
        bool awaitingItemSpecials;
    }

    struct AdventurerMetadata {
        uint64 birthDate;
        uint64 deathDate;
        uint64 levelSeed;
        uint16 itemSpecialsSeed;
        uint8 rankAtDeath;
        bool delayStatReveal;
    }

    struct ItemSpecial {
        uint8 itemId;
        SpecialPowers specialPower;
    }

    // Bag is used for storing gear not equipped to the adventurer
    // Bag is a fixed at 15 items to fit in a felt252
    struct Bag {
        Item item1;
        Item item2;
        Item item3;
        Item item4;
        Item item5;
        Item item6;
        Item item7;
        Item item8;
        Item item9;
        Item item10;
        Item item11;
        Item item12;
        Item item13;
        Item item14;
        Item item15;
        bool mutated;
    }

    /// @notice The Equipment struct
    /// @dev The equipment struct is used to store the adventurer's equipment
    /// @dev The equipment struct is packed into a felt252
    struct Equipment {
        Item weapon;
        Item chest;
        Item head;
        Item waist;
        Item foot;
        Item hand;
        Item neck;
        Item ring;
    }

    struct ItemLeveledUp {
        uint8 itemId;
        uint8 previousLevel;
        uint8 newLevel;
        bool suffixUnlocked;
        bool prefixesUnlocked;
        SpecialPowers specials;
    }

    struct Item {
        uint8 id;
        uint16 xp;
    }

    struct Score {
        uint64 adventurerId; // Up to 61 bits (using uint64 for simplicity)
        uint16 xp; // Up to 13 bits
        uint16 gold; // Up to 9 bits
    }

    struct Leaderboard {
        Score first;
        Score second;
        Score third;
    }

    struct Stats {
        uint8 strength;
        uint8 dexterity;
        uint8 vitality;
        uint8 intelligence;
        uint8 wisdom;
        uint8 charisma;
        uint8 luck; // dynamically generated, not stored
    }

    struct Beast {
        uint8 id;
        uint16 startingHealth;
        CombatSpec combatSpec;
    }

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

    struct Loot {
        uint8 id;
        Tier tier;
        ItemType itemType;
        Slot slot;
    }

    struct LootWithPrice {
        Loot item;
        uint16 price;
    }

    struct ItemPurchase {
        uint8 itemId;
        bool equip;
    }

    struct Obstacle {
        uint8 id;
        CombatSpec combatSpec;
    }

    // Discovery Enums
    enum ExploreResult {
        Beast,
        Obstacle,
        Discovery
    }

    enum DiscoveryType {
        Gold,
        Health,
        Loot
    }

    struct Rewards {
        uint128 BIBLIO;
        uint128 PG;
        uint128 CLIENT_PROVIDER;
        uint128 FIRST_PLACE;
        uint128 SECOND_PLACE;
        uint128 THIRD_PLACE;
    }
}