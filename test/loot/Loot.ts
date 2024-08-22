import {
  loadFixture,
} from "@nomicfoundation/hardhat-toolbox-viem/network-helpers";
import { assert } from "chai";
import hre from "hardhat";

describe("Loot", function () {
  async function deployLootFixture() {
    const itemUtils = await hre.viem.deployContract("ItemUtils");
    const lootLib = await hre.viem.deployContract("LootLib", [], {
      libraries: {
        ItemUtils: itemUtils.address,
      },
    });

    const loot = await hre.viem.deployContract("TestLootLib", [], {
      libraries: {
        LootLib: lootLib.address,
      },
    });

    const publicClient = await hre.viem.getPublicClient();

    return {
      loot,
      publicClient,
    };
  }

  it("test get item zero", async function () {
    const { loot } = await loadFixture(deployLootFixture);

    const item = await loot.read.getItem([102]);
    assert(item.id == 0, 'item id is 0');
    assert(item.tier == 0, 'item is tier none');
    assert(item.slot == 0, 'item is slot none');
    assert(item.itemType == 0, 'item is type none');
  });
});