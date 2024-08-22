// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library CombatSettings {
    // ELEMENTAL_DAMAGE_BONUS controls the impact of elemental damage
    // 0 = disables elemental
    // 1 = max effect (0x, 1x, 2x)
    // 2 = half of base damage (-0.5x, 1x, 1.5x)
    // 3 = 1/3 of base damage (-0.66x, 1x, 1.66x)
    uint8 internal constant ELEMENTAL_DAMAGE_BONUS = 2;

    // controls impact of strength on damage
    uint8 internal constant STRENGTH_DAMAGE_BONUS = 10;

    // The combat get_earned_xp will divide the xp reward by this number
    // the higher the number, the less xp earned, which makes the game slower
    uint8 internal constant XP_REWARD_DIVISOR = 2;

    uint8 internal constant MAX_XP_DECAY = 95;
    uint8 internal constant SPECIAL2_DAMAGE_MULTIPLIER = 8;
    uint8 internal constant SPECIAL3_DAMAGE_MULTIPLIER = 2;
}