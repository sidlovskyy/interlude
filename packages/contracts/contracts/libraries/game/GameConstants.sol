// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Rewards struct
struct Rewards {
    uint256 BIBLIO;
    uint256 PG;
    uint256 CLIENT_PROVIDER;
    uint256 FIRST_PLACE;
    uint256 SECOND_PLACE;
    uint256 THIRD_PLACE;
}

library GameConstants {
    uint128 internal constant COST_TO_PLAY = 50000000000000000000; // 50 ETH (example)
    uint8 internal constant MINIMUM_DAMAGE_FROM_BEASTS = 2;
    uint256 internal constant MAINNET_CHAIN_ID = 0x534e5f4d41494e00000000000000000000000000000000000000000000000000;
    uint256 internal constant SEPOLIA_CHAIN_ID = 0x534e5f5345504f4c494100000000000000000000000000000000000000000000;
    uint256 internal constant KATANA_CHAIN_ID = 0x4b4154414e410000000000000000000000000000000000000000000000000000;
    uint16 internal constant MINIMUM_SCORE_FOR_PAYOUTS = 50;
    uint32 internal constant SECONDS_IN_DAY = 86400; // 24 hours * 60 minutes * 60 seconds
    uint16 internal constant TARGET_PRICE_USD_CENTS = 300; // $3.00
    uint32 internal constant VRF_COST_PER_GAME = 100000000; // $1.00 with 8 decimals
    uint32 internal constant VRF_MAX_CALLBACK_MAINNET = 5000000; // $0.05
    uint32 internal constant VRF_MAX_CALLBACK_TESTNET = 100000000; // $1.00 with 8 decimals
    string internal constant PRAGMA_LORDS_KEY = "LORDS/USD"; // "LORDS/USD" in bytes32 format
    uint8 internal constant PRAGMA_PUBLISH_DELAY = 0;
    uint8 internal constant PRAGMA_NUM_WORDS = 1;
    uint8 internal constant GAME_EXPIRY_DAYS = 10;
    uint8 internal constant OBITUARY_EXPIRY_DAYS = 10;
    uint64 internal constant MAX_U64 = 0xffffffffffffffff;
    uint16 internal constant STARTER_BEAST_ATTACK_DAMAGE = 10;
}

library REWARD_DISTRIBUTION {
    uint256 internal constant CLIENT_PROVIDER_BP = 270;
    uint256 internal constant FIRST_PLACE_BP = 270;
    uint256 internal constant SECOND_PLACE_BP = 160;
    uint256 internal constant THIRD_PLACE_BP = 100;
    uint256 internal constant CREATOR_BP = 200;
}
