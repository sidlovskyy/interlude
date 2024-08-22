// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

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
