// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./constants/AdventurerConstants.sol";

struct AdventurerMetadata {
    uint64 birthDate;
    uint64 deathDate;
    uint64 levelSeed;
    uint16 itemSpecialsSeed;
    uint8 rankAtDeath;
    bool delayStatReveal;
}

library AdventurerMetadataLib {
    uint64 internal constant U64_MAX = 18446744073709551615;

    uint256 internal constant TWO_POW_1 = 0x2;
    uint256 internal constant TWO_POW_64 = 0x10000000000000000;
    uint256 internal constant TWO_POW_128 = 0x100000000000000000000000000000000;

    /// @notice Creates a new AdventurerMetadata struct
    /// @dev AdventurerMetadata is initialized without any starting stats
    /// @param birthDate: The start time of the adventurer
    /// @param delayStatReveal: Whether the adventurer should delay reveal
    /// @return The newly created AdventurerMetadata struct
    function newAdventurer(
        uint64 birthDate,
        bool delayStatReveal
    ) external pure returns (AdventurerMetadata memory) {
        return
            AdventurerMetadata({
                birthDate: birthDate,
                deathDate: 0,
                levelSeed: 0,
                itemSpecialsSeed: 0,
                rankAtDeath: 0,
                delayStatReveal: delayStatReveal
            });
    }
}
