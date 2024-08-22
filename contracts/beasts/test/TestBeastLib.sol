// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../BeastLib.sol";

contract TestBeastLib {
    function getTier(uint8 id) public pure returns (Tier) {
        return BeastLib.getTier(id);
    }
}