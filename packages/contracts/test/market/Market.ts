import {
  loadFixture,
} from "@nomicfoundation/hardhat-toolbox-viem/network-helpers";
import { assert } from "chai";
import hre from "hardhat";

describe("Market", function () {
  async function deployMarketFixture() {
    const marketLib = await hre.viem.deployContract("MarketLib");
    const market = await hre.viem.deployContract("TestMarketLib", [], {
      libraries: {
        MarketLib: marketLib.address,
      },
    });

    const publicClient = await hre.viem.getPublicClient();

    return {
      market,
      publicClient,
    };
  }

  it("test is item available false gas small", async function () {
    const { market } = await loadFixture(deployMarketFixture);

    const inventory = [1, 2, 3];
    const itemId = 101;
    assert(
      (await market.read.isItemAvailable([inventory, itemId])) == false,
      'item should not be avail'
    );
  });
});