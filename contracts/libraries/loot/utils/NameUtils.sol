// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../LootConstants.sol";

library NameUtils {
    function isSpecial3Set1(uint8 name) public pure returns (bool) {
        return (name == ItemNameSuffix.Bane ||
            name == ItemNameSuffix.Song ||
            name == ItemNameSuffix.Instrument ||
            name == ItemNameSuffix.Shadow ||
            name == ItemNameSuffix.Growl ||
            name == ItemNameSuffix.Form);
    }

    function isSpecial3Set2(uint8 name) public pure returns (bool) {
        return (name == ItemNameSuffix.Root ||
            name == ItemNameSuffix.Roar ||
            name == ItemNameSuffix.Glow ||
            name == ItemNameSuffix.Whisper ||
            name == ItemNameSuffix.Tear ||
            name == ItemNameSuffix.Sun);
    }

    function isSpecial3Set3(uint8 name) public pure returns (bool) {
        return (name == ItemNameSuffix.Bite ||
            name == ItemNameSuffix.Grasp ||
            name == ItemNameSuffix.Bender ||
            name == ItemNameSuffix.Shout ||
            name == ItemNameSuffix.Peak ||
            name == ItemNameSuffix.Moon);
    }

    function isSpecial2Set1(uint name) public pure returns (bool) {
        return name >= 1 && name <= 69 && (name - 1) % 3 == 0;
    }

    function isSpecial2Set2(uint name) public pure returns (bool) {
        return name >= 2 && name <= 69 && (name - 2) % 3 == 0;
    }

    function isSpecial2Set3(uint name) public pure returns (bool) {
        return name >= 3 && name <= 69 && (name - 3) % 3 == 0;
    }

    function isSpecial1Set1(uint8 name) public pure returns (bool) {
        return (name == ItemSuffix.of_Power ||
            name == ItemSuffix.of_Titans ||
            name == ItemSuffix.of_Perfection ||
            name == ItemSuffix.of_Enlightenment ||
            name == ItemSuffix.of_Anger ||
            name == ItemSuffix.of_Fury ||
            name == ItemSuffix.of_the_Fox ||
            name == ItemSuffix.of_Reflection);
    }

    function isSpecial1Set2(uint8 name) public pure returns (bool) {
        return (name == ItemSuffix.of_Giant ||
            name == ItemSuffix.of_Skill ||
            name == ItemSuffix.of_Brilliance ||
            name == ItemSuffix.of_Protection ||
            name == ItemSuffix.of_Rage ||
            name == ItemSuffix.of_Vitriol ||
            name == ItemSuffix.of_Detection ||
            name == ItemSuffix.of_the_Twins);
    }
}
