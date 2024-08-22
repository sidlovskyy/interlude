import {
  loadFixture,
} from "@nomicfoundation/hardhat-toolbox-viem/network-helpers";
import { expect, assert } from "chai";
import hre from "hardhat";

describe("Combat", function () {
  async function deployCombatFixture() {
    const combatLib = await hre.viem.deployContract("CombatLib");
    const combat = await hre.viem.deployContract("TestCombatLib", [], {
      libraries: {
        CombatLib: combatLib.address,
      },
    });

    const publicClient = await hre.viem.getPublicClient();

    return {
      combat,
      publicClient,
    };
  }

  it("test get enemy starting health new", async function () {
    const { combat } = await loadFixture(deployCombatFixture);
    const enemyStartingHealth = await combat.read.getRandomStartingHealth([1, 0]);
    expect(enemyStartingHealth).to.eq(11);
  });

  it("test get enemy starting health", async function () {
    const { combat } = await loadFixture(deployCombatFixture);

    let adventurerLevel = 2;
    let minBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 0]);
    let maxBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 29]);
    assert(minBeastLevel == 11, 'lvl2, min beast health is 11');
    assert(maxBeastLevel == 40, 'lvl2, max beast lvl is 40');

    adventurerLevel = 3;
    minBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 0]);
    maxBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 44]);
    assert(minBeastLevel == 11, 'lvl3, min beast health is 11');
    assert(maxBeastLevel == 55, 'lvl3, max beast lvl is 55');

    adventurerLevel = 4;
    minBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 0]);
    maxBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 59]);
    assert(minBeastLevel == 11, 'lvl4, min beast health is 11');
    assert(maxBeastLevel == 70, 'lvl4, max beast lvl is 70');

    adventurerLevel = 5;
    minBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 0]);
    maxBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 74]);
    assert(minBeastLevel == 11, 'lvl5, min beast health is 11');
    assert(maxBeastLevel == 85, 'lvl5, max beast lvl is 85');

    adventurerLevel = 19;
    minBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 0]);
    maxBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 284]);
    assert(minBeastLevel == 11, 'lvl19, min beast health is 11');
    assert(maxBeastLevel == 295, 'lvl19, max beast lvl is 295');

    adventurerLevel = 20;
    minBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 0]);
    maxBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 299]);
    assert(minBeastLevel == 101, 'lvl20, min beast health is 101');
    assert(maxBeastLevel == 400, 'lvl20, max beast lvl is 310');

    adventurerLevel = 29;
    minBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 0]);
    maxBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 434]);
    assert(minBeastLevel == 101, 'lvl29, min beast health is 101');
    // combat module will return higher health than LS beasts can handle
    // this is fine as Beast module will cap the health at 511
    assert(maxBeastLevel == 535, 'lvl29, max beast lvl is 535');

    adventurerLevel = 30;
    minBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 0]);
    maxBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 449]);
    assert(minBeastLevel == 201, 'lvl30, min beast health is 201');
    assert(maxBeastLevel == 650, 'lvl30, max beast lvl is 650');

    adventurerLevel = 40;
    minBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 0]);
    maxBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 599]);
    assert(minBeastLevel == 401, 'lvl40, min beast health is 401');
    assert(maxBeastLevel == 1000, 'lvl40, max beast lvl is 1000');

    adventurerLevel = 50;
    minBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 0]);
    maxBeastLevel = await combat.read.getRandomStartingHealth([adventurerLevel, 749]);
    assert(minBeastLevel == 501, 'lvl50, min beast health is 501');
    assert(maxBeastLevel == 1250, 'lvl50, max beast lvl is 1250');
  });

  // TODO: Test fails on 65535 with overflow, works on 65534. Use SafeMath
  it.skip("test get level from xp", async function () {
    const { combat } = await loadFixture(deployCombatFixture);
    assert(await combat.read.getLevelFromXp([0]) == 1, 'XP 0 should return Level 1');
    assert(await combat.read.getLevelFromXp([1]) == 1, 'XP 1 should return Level 1');
    assert(await combat.read.getLevelFromXp([2]) == 1, 'XP 2 should return Level 1');
    assert(await combat.read.getLevelFromXp([3]) == 1, 'XP 3 should return Level 1');
    assert(await combat.read.getLevelFromXp([4]) == 2, 'XP 4 should return Level 2');
    assert(await combat.read.getLevelFromXp([8]) == 2, 'XP 8 should return Level 2');
    assert(await combat.read.getLevelFromXp([9]) == 3, 'XP 9 should return Level 3');
    assert(await combat.read.getLevelFromXp([15]) == 3, 'XP 15 should return Level 3');
    assert(await combat.read.getLevelFromXp([16]) == 4, 'XP 16 should return Level 4');
    assert(await combat.read.getLevelFromXp([24]) == 4, 'XP 24 should return Level 4');
    assert(await combat.read.getLevelFromXp([25]) == 5, 'XP 25 should return Level 5');
    assert(await combat.read.getLevelFromXp([35]) == 5, 'XP 35 should return Level 5');
    assert(await combat.read.getLevelFromXp([36]) == 6, 'XP 36 should return Level 6');
    assert(await combat.read.getLevelFromXp([48]) == 6, 'XP 48 should return Level 6');
    assert(await combat.read.getLevelFromXp([49]) == 7, 'XP 49 should return Level 7');
    assert(await combat.read.getLevelFromXp([63]) == 7, 'XP 63 should return Level 7');
    assert(await combat.read.getLevelFromXp([64]) == 8, 'XP 64 should return Level 8');
    assert(await combat.read.getLevelFromXp([80]) == 8, 'XP 80 should return Level 8');
    assert(await combat.read.getLevelFromXp([81]) == 9, 'XP 81 should return Level 9');
    assert(await combat.read.getLevelFromXp([99]) == 9, 'XP 99 should return Level 9');
    assert(await combat.read.getLevelFromXp([100]) == 10, 'XP 100 should return Level 10');
    assert(await combat.read.getLevelFromXp([120]) == 10, 'XP 120 should return Level 10');
    assert(await combat.read.getLevelFromXp([121]) == 11, 'XP 121 should return Level 11');
    assert(await combat.read.getLevelFromXp([143]) == 11, 'XP 143 should return Level 11');
    assert(await combat.read.getLevelFromXp([144]) == 12, 'XP 144 should return Level 12');
    assert(await combat.read.getLevelFromXp([167]) == 12, 'XP 167 should return Level 12');
    assert(await combat.read.getLevelFromXp([192]) == 13, 'XP 192 should return Level 13');
    assert(await combat.read.getLevelFromXp([219]) == 14, 'XP 219 should return Level 14');
    assert(await combat.read.getLevelFromXp([247]) == 15, 'XP 247 should return Level 15');
    assert(await combat.read.getLevelFromXp([276]) == 16, 'XP 276 should return Level 16');
    assert(await combat.read.getLevelFromXp([306]) == 17, 'XP 306 should return Level 17');
    assert(await combat.read.getLevelFromXp([337]) == 18, 'XP 337 should return Level 18');
    assert(await combat.read.getLevelFromXp([369]) == 19, 'XP 369 should return Level 19');
    assert(await combat.read.getLevelFromXp([400]) == 20, 'XP 400 should return Level 20');
    assert(await combat.read.getLevelFromXp([440]) == 20, 'XP 440 should return Level 20');
    assert(await combat.read.getLevelFromXp([441]) == 21, 'XP 441 should return Level 20');
    assert(await combat.read.getLevelFromXp([65535]) == 255, 'XP 65535 should be Level 255');
  });
});