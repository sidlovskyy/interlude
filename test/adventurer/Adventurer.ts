import hre from 'hardhat';
import { loadFixture } from '@nomicfoundation/hardhat-toolbox-viem/network-helpers';
import { expect } from "chai";

describe("Adventurer", function () {
  async function deployAdventurerFixture() {
    const combatLib = await hre.viem.deployContract("CombatLib");
    const beastLib = await hre.viem.deployContract("BeastLib", [], {
      libraries: {
        CombatLib: combatLib.address,
      },
    });

    const obstacleLib = await hre.viem.deployContract("ObstacleLib", [], {
      libraries: {
        CombatLib: combatLib.address,
      },
    });

    const itemUtils = await hre.viem.deployContract("ItemUtils");
    const lootLib = await hre.viem.deployContract("LootLib", [], {
      libraries: {
        ItemUtils: itemUtils.address,
      },
    });

    const itemLib = await hre.viem.deployContract("ItemLib");
    const bagLib = await hre.viem.deployContract("BagLib", [], {
      libraries: {
        ItemLib: itemLib.address,
      },
    });

    const adventurerLib = await hre.viem.deployContract("AdventurerLib", [], {
      libraries: {
        CombatLib: combatLib.address,
        BeastLib: beastLib.address,
        LootLib: lootLib.address,
        ItemLib: itemLib.address,
        BagLib: bagLib.address,
        ItemUtils: itemUtils.address,
        ObstacleLib: obstacleLib.address,
      },
    });

    const adventurer = await hre.viem.deployContract("TestAdventurer", [], {
      libraries: {
        AdventurerLib: adventurerLib.address,
      },
    });

    const publicClient = await hre.viem.getPublicClient();

    return {
      adventurer,
      publicClient,
    };
  }

  it("test adventurer create", async function () {
    const { adventurer } = await loadFixture(deployAdventurerFixture);
    const instance = await adventurer.read.createAdventurer([1]);
    expect(instance).to.be.a('object');
  });
});