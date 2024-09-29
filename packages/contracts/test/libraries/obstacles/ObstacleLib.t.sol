// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {ObstacleSettings, ObstacleId, ObstacleId} from  "../../../contracts/libraries/obstacles/ObstacleConstants.sol";
import {ObstacleLib} from  "../../../contracts/libraries/obstacles/ObstacleLib.sol";

contract ObstacleLibTest is Test {
    function test_get_obstacle_tier_range_check() public pure {
        // iterate over all obstacles and make sure we aren't missing any
        uint8 obstacleId = 1;
        while (obstacleId <= ObstacleId.MAX_ID) {
            // no need to assert something, get_tier will throw a 'unknown obstacle id' if an
            // obstacle is undefined
            ObstacleLib.getTier(obstacleId);
            obstacleId += 1;
        }
    }

    function test_get_obstacle_type_range_check() public pure {
        // iterate over all obstacles and make sure we aren't missing any
        uint8 obstacleId = 1;
        while (obstacleId <= ObstacleId.MAX_ID) {
            // no need to assert something, get_tier will throw a 'unknown obstacle id' if an
            // obstacle is undefined
            ObstacleLib.getType(obstacleId);
            obstacleId += 1;
        }
    }

    function test_get_obstacle_tier_simple() public pure {
        Types.Tier demonicAlterTier = ObstacleLib.getTier(ObstacleId.DemonicAlter);
        assertTrue(demonicAlterTier == Types.Tier.T1, "demonic_alter should be T1");
    }

    function test_get_obstacle_tier_extended() public pure {
        Types.Tier demonicAlterTier = ObstacleLib.getTier(ObstacleId.DemonicAlter);
        assertTrue(demonicAlterTier == Types.Tier.T1, "demonic_alter should be T1");

        Types.Tier curseTier = ObstacleLib.getTier(ObstacleId.Curse);
        assertTrue(curseTier == Types.Tier.T5, "curse should be T5");

        Types.Tier hexTier = ObstacleLib.getTier(ObstacleId.Hex);
        assertTrue(hexTier == Types.Tier.T5, "hex should be T5");

        Types.Tier magicLockTier = ObstacleLib.getTier(ObstacleId.MagicLock);
        assertTrue(magicLockTier == Types.Tier.T4, "magic_lock should be T4");

        Types.Tier darkMistTier = ObstacleLib.getTier(ObstacleId.DarkMist);
        assertTrue(darkMistTier == Types.Tier.T5, "dark_mist should be T5");

        Types.Tier collapsingCeilingTier = ObstacleLib.getTier(ObstacleId.CollapsingCeiling);
        assertTrue(collapsingCeilingTier == Types.Tier.T1, "collapsing_ceiling should be T1");

        Types.Tier crushingWallsTier = ObstacleLib.getTier(ObstacleId.CrushingWalls);
        assertTrue(crushingWallsTier == Types.Tier.T2, "crushing_walls should be T2");

        Types.Tier rockslideTier = ObstacleLib.getTier(ObstacleId.Rockslide);
        assertTrue(rockslideTier == Types.Tier.T1, "rockslide should be T1");

        Types.Tier tumblingBouldersTier = ObstacleLib.getTier(ObstacleId.TumblingBoulders);
        assertTrue(tumblingBouldersTier == Types.Tier.T4, "tumbling_boulders should be T4");

        Types.Tier swingingLogsTier = ObstacleLib.getTier(ObstacleId.SwingingLogs);
        assertTrue(swingingLogsTier == Types.Tier.T5, "swinging_logs should be T5");

        Types.Tier pendulumBladesTier = ObstacleLib.getTier(ObstacleId.PendulumBlades);
        assertTrue(pendulumBladesTier == Types.Tier.T1, "pendulum_blades should be T1");

        Types.Tier flameJetTier = ObstacleLib.getTier(ObstacleId.FlameJet);
        assertTrue(flameJetTier == Types.Tier.T2, "flame_jet should be T2");

        Types.Tier poisonDartTier = ObstacleLib.getTier(ObstacleId.PoisonDart);
        assertTrue(poisonDartTier == Types.Tier.T3, "poison_dart should be T3");

        Types.Tier spikedPitTier = ObstacleLib.getTier(ObstacleId.SpikedPit);
        assertTrue(spikedPitTier == Types.Tier.T4, "spiked_pit should be T4");

        Types.Tier hiddenArrowTier = ObstacleLib.getTier(ObstacleId.HiddenArrow);
        assertTrue(hiddenArrowTier == Types.Tier.T5, "hidden_arrow should be T5");
    }

    function test_get_obstacle_type() public pure {
        Types.ItemType demonicAlterType = ObstacleLib.getType(ObstacleId.DemonicAlter);
        assertTrue(demonicAlterType == Types.ItemType.Magic_or_Cloth, "demonic_alter should be magic");

        Types.ItemType curseType = ObstacleLib.getType(ObstacleId.Curse);
        assertTrue(curseType == Types.ItemType.Magic_or_Cloth, "curse should be magic");

        Types.ItemType hexType = ObstacleLib.getType(ObstacleId.Hex);
        assertTrue(hexType == Types.ItemType.Magic_or_Cloth, "hex should be magic");

        Types.ItemType magicLockType = ObstacleLib.getType(ObstacleId.MagicLock);
        assertTrue(magicLockType == Types.ItemType.Magic_or_Cloth, "magic_lock should be magic");

        Types.ItemType darkMistType = ObstacleLib.getType(ObstacleId.DarkMist);
        assertTrue(darkMistType == Types.ItemType.Magic_or_Cloth, "dark_mist should be magic");

        Types.ItemType collapsingCeilingType = ObstacleLib.getType(ObstacleId.CollapsingCeiling);
        assertTrue(collapsingCeilingType == Types.ItemType.Bludgeon_or_Metal, "collapsing_ceiling is bludgeon");

        Types.ItemType crushingWallsType = ObstacleLib.getType(ObstacleId.CrushingWalls);
        assertTrue(crushingWallsType == Types.ItemType.Bludgeon_or_Metal, "crushing_walls is bludgeon");

        Types.ItemType rockslideType = ObstacleLib.getType(ObstacleId.Rockslide);
        assertTrue(rockslideType == Types.ItemType.Bludgeon_or_Metal, "rockslide should be bludgeon");

        Types.ItemType tumblingBouldersType = ObstacleLib.getType(ObstacleId.TumblingBoulders);
        assertTrue(tumblingBouldersType == Types.ItemType.Bludgeon_or_Metal, "tumbling_boulders is bludgeon");

        Types.ItemType swingingLogsType = ObstacleLib.getType(ObstacleId.SwingingLogs);
        assertTrue(swingingLogsType == Types.ItemType.Bludgeon_or_Metal, "swinging_logs is bludgeon");

        Types.ItemType pendulumBladesType = ObstacleLib.getType(ObstacleId.PendulumBlades);
        assertTrue(pendulumBladesType == Types.ItemType.Blade_or_Hide, "pendulum_blades should be blade");

        Types.ItemType flameJetType = ObstacleLib.getType(ObstacleId.FlameJet);
        assertTrue(flameJetType == Types.ItemType.Blade_or_Hide, "flame_jet should be blade");

        Types.ItemType poisonDartType = ObstacleLib.getType(ObstacleId.PoisonDart);
        assertTrue(poisonDartType == Types.ItemType.Blade_or_Hide, "poison_dart should be blade");

        Types.ItemType spikedPitType = ObstacleLib.getType(ObstacleId.SpikedPit);
        assertTrue(spikedPitType == Types.ItemType.Blade_or_Hide, "spiked_pit should be blade");

        Types.ItemType hiddenArrowType = ObstacleLib.getType(ObstacleId.HiddenArrow);
        assertTrue(hiddenArrowType == Types.ItemType.Blade_or_Hide, "hidden_arrow should be blade");
    }
}