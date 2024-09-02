// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Types} from "../../libraries/Types.sol";

interface IUpgradeFacet {
    function upgrade(
        uint256 adventurerId,
        uint8 potions,
        Types.Stats calldata statUpgrades,
        Types.ItemPurchase[] calldata items
    ) external;
}