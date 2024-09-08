// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Types} from "../../libraries/Types.sol";

interface IAdventurerFacet {
    function updateAdventurerName(uint256 adventurerId, string calldata name) external;

    function setAdventurerObituary(uint256 adventurerId, string calldata obituary) external;

    function slayExpiredAdventurers(uint256[] calldata adventurerIds) external;

    // View Functions

    function getAdventurer(uint256 adventurerId) external view returns (Types.Adventurer memory);

    function getAdventurerName(uint256 adventurerId) external view returns (string memory);

    function getAdventurerObituary(uint256 adventurerId) external view returns (string memory);

    function getAdventurerNoBoosts(uint256 adventurerId) external view returns (Types.Adventurer memory);

    function getAdventurerMeta(uint256 adventurerId) external view returns (Types.AdventurerMetadata memory);

    function getBag(uint256 adventurerId) external view returns (Types.Bag memory);

    function getMarket(uint256 adventurerId) external view returns (uint8[] memory);

    function getPotionPrice(uint256 adventurerId) external view returns (uint16);

    function getItemPrice(uint256 adventurerId, uint8 itemId) external view returns (uint16);

    function getAttackingBeast(uint256 adventurerId) external view returns (Types.Beast memory);

    function getItemSpecials(uint256 adventurerId) external view returns (Types.ItemSpecial[] memory);

    function obstacleCriticalHitChance(uint256 adventurerId) external view returns (uint8);

    function beastCriticalHitChance(uint256 adventurerId, bool isAmbush) external view returns (uint8);

}