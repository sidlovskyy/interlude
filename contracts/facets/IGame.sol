// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../libraries/adventurer/Adventurer.sol";
import "../libraries/adventurer/AdventurerMeta.sol";
import "../libraries/adventurer/Stats.sol";
import "../libraries/adventurer/Bag.sol";
import "../libraries/adventurer/Item.sol";
import "../libraries/market/MarketLib.sol";

interface IGameFacet {
    // Game Actions
    function newGame(
        address clientRewardAddress,
        uint8 weapon,
        bytes32 name,
        bool delayReveal,
        address customRenderer
    ) external returns (uint256);

    function explore(uint256 adventurerId, bool tillBeast) external returns (Types.ExploreResult[] memory);

    function attack(uint256 adventurerId, bool toTheDeath) external;

    function flee(uint256 adventurerId, bool toTheDeath) external;

    function equip(uint256 adventurerId, uint8[] calldata items) external;

    function drop(uint256 adventurerId, uint8[] calldata items) external;

    function upgrade(
        uint256 adventurerId,
        uint8 potions,
        Types.Stats calldata statUpgrades,
        Types.ItemPurchase[] calldata items
    ) external;

    function receiveRandomWords(
        address requestorAddress,
        uint64 requestId,
        uint256[] calldata randomWords,
        uint256[] calldata calldata_
    ) external;

    function updateCostToPlay() external returns (uint128);

    function setCustomRenderer(uint256 adventurerId, address renderContract) external;

    function increaseVRFAllowance(uint256 adventurerId, uint128 amount) external;

    function updateAdventurerName(uint256 adventurerId, bytes32 name) external;

    function setAdventurerObituary(uint256 adventurerId, bytes32 obituary) external;

    function slayExpiredAdventurers(uint256[] calldata adventurerIds) external;

    // View Functions

    function getAdventurer(uint256 adventurerId) external view returns (Types.Adventurer memory);

    function getAdventurerName(uint256 adventurerId) external view returns (bytes32);

    function getAdventurerObituary(uint256 adventurerId) external view returns (bytes32);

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

    function getGameCount() external view returns (uint256);

    function getDaoAddress() external view returns (address);

    function getPgAddress() external view returns (address);

    function getLordsAddress() external view returns (address);

    function getLeaderboard() external view returns (Types.Leaderboard memory);

    function getCostToPlay() external view returns (uint128);

    function getRandomnessAddress() external view returns (address);

    function usesCustomRenderer(uint256 adventurerId) external view returns (bool);

    function getCustomRenderer(uint256 adventurerId) external view returns (address);

    function getPlayerVrfAllowance(uint256 adventurerId) external view returns (uint128);
}