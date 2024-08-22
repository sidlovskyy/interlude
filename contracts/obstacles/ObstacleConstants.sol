// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library ObstacleSettings {
  // Determines the minimum damage an obstacle can do
  uint16 constant MINIMUM_DAMAGE = 2;
  uint16 constant DAMAGE_BOOST = 0;
  uint16 constant MINIMUM_XP_REWARD = 4;
}

library ObstacleId {
  // Magical Obstacles
  uint8 constant DemonicAlter = 1; // T1
  uint8 constant VortexOfDespair = 2; // T1
  uint8 constant EldritchBarrier = 3; // T1
  uint8 constant SoulTrap = 4; // T1
  uint8 constant PhantomVortex = 5; // T1
  uint8 constant EctoplasmicWeb = 6; // T2
  uint8 constant SpectralChains = 7; // T2
  uint8 constant InfernalPact = 8; // T2
  uint8 constant ArcaneExplosion = 9; // T2
  uint8 constant HypnoticEssence = 10; // T2
  uint8 constant MischievousSprites = 11; // T3
  uint8 constant SoulDrainingStatue = 12; // T3
  uint8 constant PetrifyingGaze = 13; // T3
  uint8 constant SummoningCircle = 14; // T3
  uint8 constant EtherealVoid = 15; // T3
  uint8 constant MagicLock = 16; // T4
  uint8 constant BewitchingFog = 17; // T4
  uint8 constant IllusionaryMaze = 18; // T4
  uint8 constant SpellboundMirror = 19; // T4
  uint8 constant EnsnaringShadow = 20; // T4
  uint8 constant DarkMist = 21; // T5
  uint8 constant Curse = 22; // T5
  uint8 constant HauntingEcho = 23; // T5
  uint8 constant Hex = 24; // T5
  uint8 constant GhostlyWhispers = 25; // T5

  // Sharp Obstacles
  uint8 constant PendulumBlades = 26; // T1
  uint8 constant IcyRazorWinds = 27; // T1
  uint8 constant AcidicThorns = 28; // T1
  uint8 constant DragonsBreath = 29; // T1
  uint8 constant PendulumScythe = 30; // T1
  uint8 constant FlameJet = 31; // T2
  uint8 constant PiercingIceDarts = 32; // T2
  uint8 constant GlassSandStorm = 33; // T2
  uint8 constant PoisonedDartWall = 34; // T2
  uint8 constant SpinningBladeWheel = 35; // T2
  uint8 constant PoisonDart = 36; // T3
  uint8 constant SpikedTumbleweed = 37; // T3
  uint8 constant Thunderbolt = 38; // T3
  uint8 constant GiantBearTrap = 39; // T3
  uint8 constant SteelNeedleRain = 40; // T3
  uint8 constant SpikedPit = 41; // T4
  uint8 constant DiamondDustStorm = 42; // T4
  uint8 constant TrapdoorScorpionPit = 43; // T4
  uint8 constant BladedFan = 44; // T4
  uint8 constant BearTrap = 45; // T4
  uint8 constant PorcupineQuill = 46; // T5
  uint8 constant HiddenArrow = 47; // T5
  uint8 constant GlassShard = 48; // T5
  uint8 constant ThornBush = 49; // T5
  uint8 constant JaggedRocks = 50; // T5

  // Crushing Obstacles
  uint8 constant CollapsingCeiling = 51; // T1
  uint8 constant Rockslide = 52; // T1
  uint8 constant FlashFlood = 53; // T1
  uint8 constant ClingingRoots = 54; // T1
  uint8 constant CollapsingCavern = 55; // T1
  uint8 constant CrushingWalls = 56; // T2
  uint8 constant SmashingPillars = 57; // T2
  uint8 constant RumblingCatacomb = 58; // T2
  uint8 constant WhirlingCyclone = 59; // T2
  uint8 constant EruptingEarth = 60; // T2
  uint8 constant SubterraneanTremor = 61; // T3
  uint8 constant FallingChandelier = 62; // T3
  uint8 constant CollapsingBridge = 63; // T3
  uint8 constant RagingSandstorm = 64; // T3
  uint8 constant AvalanchingRocks = 65; // T3
  uint8 constant TumblingBoulders = 66; // T4
  uint8 constant SlammingIronGate = 67; // T4
  uint8 constant ShiftingSandtrap = 68; // T4
  uint8 constant EruptingMudGeyser = 69; // T4
  uint8 constant CrumblingStaircase = 70; // T4
  uint8 constant SwingingLogs = 71; // T5
  uint8 constant UnstableCliff = 72; // T5
  uint8 constant TopplingStatue = 73; // T5
  uint8 constant TumblingBarrels = 74; // T5
  uint8 constant RollingBoulder = 75; // T5

  // If you add an obstacle, make sure to update MAX_ID below
  uint8 constant MAX_ID = 75;
}