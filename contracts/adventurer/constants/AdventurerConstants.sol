// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library AdventurerConstants {
    // Starting Settings
    uint8 internal constant STARTING_GOLD = 25;
    uint8 internal constant STARTING_HEALTH = 100;

    // Adventurer Max Values
    uint16 internal constant MAX_ADVENTURER_HEALTH = 1023; // 10 bits
    uint16 internal constant MAX_PACKABLE_BEAST_HEALTH = 1023; // 10 bits
    uint16 internal constant MAX_ADVENTURER_XP = 32767; // 15 bits
    uint16 internal constant MAX_GOLD = 511; // 9 bits
    uint8 internal constant MAX_STAT_UPGRADES_AVAILABLE = 15; // 4 bits
    uint8 internal constant MAX_PACKABLE_BATTLE_ACTION_COUNT = 255; // 8 bits

    uint16 internal constant ITEM_MAX_XP = 400;

    // Potion Settings
    uint8 internal constant BASE_POTION_PRICE = 1;
    uint8 internal constant POTION_HEALTH_AMOUNT = 10;
    uint8 internal constant MINIMUM_POTION_PRICE = 1;
    uint8 internal constant CHARISMA_POTION_DISCOUNT = 2;

    // Item Settings
    uint16 internal constant CHARISMA_ITEM_DISCOUNT = 1;
    uint16 internal constant MINIMUM_ITEM_PRICE = 1;
    uint8 internal constant ITEM_MAX_GREATNESS = 20;
    uint8 internal constant MAX_GREATNESS_STAT_BONUS = 1;
    uint8 internal constant NECKLACE_G20_BONUS_STATS = 1;
    uint8 internal constant SILVER_RING_G20_LUCK_BONUS = 20;

    uint8 internal constant SILVER_RING_LUCK_BONUS_PER_GREATNESS = 1;
    uint8 internal constant JEWELRY_BONUS_BEAST_GOLD_PERCENT = 3;
    uint8 internal constant JEWELRY_BONUS_CRITICAL_HIT_PERCENT_PER_GREATNESS = 3;
    uint8 internal constant JEWELRY_BONUS_NAME_MATCH_PERCENT_PER_GREATNESS = 3;
    uint8 internal constant NECKLACE_ARMOR_BONUS = 3;

    // Stat Settings
    uint8 internal constant HEALTH_INCREASE_PER_VITALITY = 15;
    uint8 internal constant VITALITY_INSTANT_HEALTH_BONUS = 15;

    // Combat Settings
    uint8 internal constant MINIMUM_DAMAGE_TO_BEASTS = 4;
    uint8 internal constant MINIMUM_DAMAGE_FROM_BEASTS = 2;
    uint8 internal constant MINIMUM_DAMAGE_FROM_OBSTACLES = 2;
    uint8 internal constant CRITICAL_HIT_LEVEL_MULTIPLIER = 3;

    // Misc Settings
    uint16 internal constant MAX_ADVENTURER_BLOCKS = 512; // 2^9
    uint8 internal constant BEAST_SPECIAL_NAME_LEVEL_UNLOCK = 19;
    uint8 internal constant XP_FOR_DISCOVERIES = 1;

    // controls how much faster items level up compared to the player
    uint8 internal constant ITEM_XP_MULTIPLIER_BEASTS = 2;
    uint8 internal constant ITEM_XP_MULTIPLIER_OBSTACLES = 1;

    uint256 internal constant TWO_POW_64_NZ = 0x10000000000000000;
    uint64 internal constant TWO_POW_32_NZ = 0x100000000;
    uint64 internal constant TWO_POW_32 = 0x100000000;
    uint32 internal constant TWO_POW_16_NZ = 0x10000;
    uint256 internal constant TWO_POW_16 = 0x10000;
    uint16 internal constant TWO_POW_8_NZ_U16 = 0x100;
}

library StatisticIndex {
    uint8 internal constant STRENGT = 0;
    uint8 internal constant DEXTERITY = 1;
    uint8 internal constant VITALITY = 2;
    uint8 internal constant INTELLIGENCE = 3;
    uint8 internal constant WISDOM = 4;
    uint8 internal constant CHARISMA = 5;
}
