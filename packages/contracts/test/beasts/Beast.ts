import hre from 'hardhat';
import { loadFixture } from '@nomicfoundation/hardhat-toolbox-viem/network-helpers';
import { assert } from "chai";

describe("Beast", function () {
  const maxBeastId = 75;

  async function deployBeastFixture() {
    const combatLib = await hre.viem.deployContract("CombatLib");
    const beastLib = await hre.viem.deployContract("BeastLib", [], {
      libraries: {
        CombatLib: combatLib.address,
      },
    });
    const beast = await hre.viem.deployContract("TestBeastLib", [], {
      libraries: {
        BeastLib: beastLib.address,
      },
    });

    const publicClient = await hre.viem.getPublicClient();

    return {
      beast,
      publicClient,
    };
  }

  it("test get tier unknown id", async function () {
    const { beast } = await loadFixture(deployBeastFixture);
    // TODO: Why None is 5?
    assert((await beast.read.getTier([maxBeastId + 1])) == 5, 'unknown id is Type None');
  });
});