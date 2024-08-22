import {
  loadFixture,
} from "@nomicfoundation/hardhat-toolbox-viem/network-helpers";
import hre from "hardhat";

describe("Obstacle", function () {
  const maxObstacleId = 75;

  async function deployObstacleFixture() {
    const combatLib = await hre.viem.deployContract("CombatLib");
    const obstacleLib = await hre.viem.deployContract("ObstacleLib", [], {
      libraries: {
        CombatLib: combatLib.address,
      },
    });
    const obstacle = await hre.viem.deployContract("TestObstacleLib", [], {
      libraries: {
        ObstacleLib: obstacleLib.address,
      },
    });

    const publicClient = await hre.viem.getPublicClient();

    return {
      obstacle,
      publicClient,
    };
  }

  it("test get obstacle tier range check", async function () {
    const { obstacle } = await loadFixture(deployObstacleFixture);
    for (let id = 1; id <= maxObstacleId; id++) {
      await obstacle.read.getTier([id]);
    }
  });

  it("test get obstacle type range check", async function () {
    const { obstacle } = await loadFixture(deployObstacleFixture);
    for (let id = 1; id <= maxObstacleId; id++) {
      await obstacle.read.getType([id]);
    }
  });
});