// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../Types.sol";
import "../combat/CombatLib.sol";

import "./ObstacleConstants.sol";

library ObstacleLib {
    using CombatLib for Types.CombatSpec;

    /// @notice returns a random obstacle id based on the provided seed
    /// @param seed: uint32 - random value used to determine obstacle id
    /// @return uint8 - the obstacle id
    function getRandomId(uint32 seed) external pure returns (uint8) {
        // select an obstacle between 1 and max obstacle id (inclusive)
        uint8 obstacleId = uint8((seed % uint128(ObstacleId.MAX_ID)) + 1);

        // return obstacle id as a uint8
        return obstacleId;
    }

    /// @notice returns the tier of the obstacle based on the provided obstacle id
    /// @param id: uint8 - the obstacle id
    /// @return uint8 - the obstacle tier
    function getTier(uint8 id) external pure returns (Types.Tier) {
        if (isT1(id)) {
            return Types.Tier.T1;
        } else if (isT2(id)) {
            return Types.Tier.T2;
        } else if (isT3(id)) {
            return Types.Tier.T3;
        } else if (isT4(id)) {
            return Types.Tier.T4;
        } else {
            return Types.Tier.T5;
        }
    }

    function isT1(uint8 id) internal pure returns (bool) {
        return
            (id >= 1 && id < 6) ||
            (id >= 26 && id < 31) ||
            (id >= 51 && id < 56);
    }

    function isT2(uint8 id) internal pure returns (bool) {
        return
            (id >= 6 && id < 11) ||
            (id >= 31 && id < 36) ||
            (id >= 56 && id < 61);
    }

    function isT3(uint8 id) internal pure returns (bool) {
        return
            (id >= 11 && id < 16) ||
            (id >= 36 && id < 41) ||
            (id >= 61 && id < 66);
    }

    function isT4(uint8 id) internal pure returns (bool) {
        return
            (id >= 16 && id < 21) ||
            (id >= 41 && id < 46) ||
            (id >= 66 && id < 71);
    }

    // @notice returns the type of the obstacle based on the provided obstacle id
    // @param id: uint8 - the obstacle id
    // @return uint8 - the obstacle type
    function getType(uint8 id) external pure returns (Types.ItemType) {
        if (id < ObstacleId.PendulumBlades) {
            return Types.ItemType.Magic_or_Cloth;
        } else if (id < ObstacleId.CollapsingCeiling) {
            return Types.ItemType.Blade_or_Hide;
        } else {
            return Types.ItemType.Bludgeon_or_Metal;
        }
    }

    // @notice getXpReward returns the xp reward from encountering the obstacle
    // @param obstacle: Obstacle - the obstacle
    // @param adventurer_level: uint8 - the level of adventurer
    // @return uint16 - the xp reward
    function getXpReward(
        Types.Obstacle memory obstacle,
        uint8 adventurerLevel
    ) external pure returns (uint16) {
        uint16 xpReward = obstacle.combatSpec.getBaseReward(adventurerLevel);
        if (xpReward < ObstacleSettings.MINIMUM_XP_REWARD) {
            return ObstacleSettings.MINIMUM_XP_REWARD;
        } else {
            return xpReward;
        }
    }
}
