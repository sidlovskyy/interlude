// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library Math {
    function uint64SafeDivMod(uint64 a, uint8 b) internal pure returns (uint64, uint8) {
        uint64 quotient = a / b;
        uint8 remainder = uint8(a % b);
        return (quotient, remainder);
    }
}