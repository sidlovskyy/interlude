// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {AdventurerMetadataLib} from  "../../../contracts/libraries/adventurer/AdventurerMeta.sol";

contract AdventurerMetaTest is Test {
    function test_new_adventurer_metadata() public pure {
        uint64 birthdate = 12345;
        Types.AdventurerMetadata memory meta = AdventurerMetadataLib.newAdventurer(birthdate, false);

        assertEq(meta.birthDate, birthdate, "start time should be 12345");
        assertEq(meta.deathDate, 0, "end time should be 0");
        assertEq(meta.levelSeed, 0, "level seed should be 0");
        assertEq(meta.itemSpecialsSeed, 0, "item specials seed should be 0");
        assertEq(meta.rankAtDeath, 0, "rank at death should be 0");
        assertEq(meta.delayStatReveal, false, "delay reveal should be false");
    }
}
