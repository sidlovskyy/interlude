// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Types} from "../../libraries/Types.sol";

interface IExploreFacet {
    function explore(uint256 adventurerId, bool tillBeast) external returns (Types.ExploreResult[] memory);
}