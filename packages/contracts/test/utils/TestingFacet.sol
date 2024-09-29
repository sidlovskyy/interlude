// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Types} from "../../contracts/libraries/Types.sol";

import {WithStorage} from "../../contracts/libraries/LibStorage.sol";

import {LibGameUtils} from "../../contracts/libraries/LibGameUtils.sol";
import {LibItemsActions} from "../../contracts/libraries/LibItemsActions.sol";
import {LibAdventurerActions} from "../../contracts/libraries/LibAdventurerActions.sol";

contract TestingFacet is WithStorage {
    function setAdventurer(uint256 adventurerId, Types.Adventurer memory adventurer) external {
        gs().adventurers[adventurerId] = adventurer;
    }

    function setAdventurerName(uint256 adventurerId, string memory adventurerName) external {
        gs().adventurerName[adventurerId] = adventurerName;
    }

    function setAdventurerMetadata(uint256 adventurerId, Types.AdventurerMetadata memory metadata) external {
        gs().adventurerMeta[adventurerId] = metadata;
    }

    function mintToken(address owner, uint256 tokenId) external {
        gs().erc721.mint(owner, tokenId);
    }

    function _processAdventurerDeath(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        uint8 beastId,
        uint8 obstacleId,
        bool killedByOldAge
    ) public {
        LibAdventurerActions._processAdventurerDeath(
            adventurer,
            adventurerId,
            beastId,
            obstacleId,
            killedByOldAge
        );
    }

    function _setItemSpecialsSeed(
        uint256 adventurerId,
        uint16 itemSpecialsSeed
    ) public {
        LibGameUtils._setItemSpecialsSeed(adventurerId, itemSpecialsSeed);
    }

    function _processItemLevelUp(
        Types.Adventurer memory adventurer,
        uint256 adventurerId,
        Types.Item memory item,
        uint8 previousLevel,
        uint8 newLevel
    ) public returns (Types.ItemLeveledUp memory, Types.Adventurer memory) {
        Types.ItemLeveledUp memory items = LibItemsActions._processItemLevelUp(
            adventurer,
            adventurerId,
            item,
            previousLevel,
            newLevel
        );
        return (items, adventurer);
    }
}