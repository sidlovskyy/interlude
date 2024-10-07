import hre from 'hardhat';
import path from 'path';
import { FacetCutAction, getSelectors } from './utils/diamond';
import { encodeFunctionData } from 'viem';
import { updateEnvFile } from 'contracts/scripts/utils/env';
import { copyAbi } from 'contracts/scripts/utils/abi';

async function main() {
  const publicClient = await hre.viem.getPublicClient();

  const [owner] = await hre.viem.getWalletClients();
  const balance = await publicClient.getBalance({ address: owner.account.address });
  console.log(`Deploying contracts with the account: ${owner.account.address}. Balance: ${balance}`);

  const combatLib = await hre.viem.deployContract("CombatLib");
  const beastLib = await hre.viem.deployContract("BeastLib", [], {
    libraries: {
      CombatLib: combatLib.address,
    },
  });

  const marketLib = await hre.viem.deployContract("MarketLib");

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

  const statsLib = await hre.viem.deployContract("StatsLib");

  const equipmentLib = await hre.viem.deployContract("EquipmentLib", [], {
    libraries: {
      CombatLib: combatLib.address,
      LootLib: combatLib.address,
      ItemLib: itemLib.address,
    },
  });

  const adventurerMetadataLib = await hre.viem.deployContract("AdventurerMetadataLib");
  const adventurerLib = await hre.viem.deployContract("AdventurerLib", [], {
    libraries: {
      CombatLib: combatLib.address,
      BeastLib: beastLib.address,
      LootLib: lootLib.address,
      ItemLib: itemLib.address,
      ItemUtils: itemUtils.address,
      ObstacleLib: obstacleLib.address,
    },
  });
  console.log(`Adventurer lib deployed to ${adventurerLib.address}`);

  const libBeastActions = await hre.viem.deployContract("LibBeastActions");
  const libGameEvents = await hre.viem.deployContract("LibGameEvents", [], {
    libraries: {
      BagLib: bagLib.address,
      EquipmentLib: equipmentLib.address,
      ItemLib: itemLib.address,
      MarketLib: marketLib.address,
    }
  });
  const libAdventurerActions = await hre.viem.deployContract("LibAdventurerActions", [], {
    libraries: {
      LibGameEvents: libGameEvents.address,
    }
  });
  const libItemsActions = await hre.viem.deployContract("LibItemsActions", [], {
    libraries: {
      EquipmentLib: equipmentLib.address,
      LibGameEvents: libGameEvents.address,
    }
  });
  console.log('Game libraries deployed');

  const diamondLoupeFacet = await hre.viem.deployContract("DiamondLoupeFacet");
  const ownershipFacet = await hre.viem.deployContract("OwnershipFacet");

  const adminFacet = await hre.viem.deployContract("AdminFacet");
  const adventurerFacet = await hre.viem.deployContract("AdventurerFacet", [], {
    libraries: {
      MarketLib: marketLib.address,
      LootLib: lootLib.address,
      BeastLib: beastLib.address,
      BagLib: bagLib.address,
      ItemLib: itemLib.address,
      EquipmentLib: equipmentLib.address,
      AdventurerLib: adventurerLib.address,
      LibAdventurerActions: libAdventurerActions.address,
    }
  });
  const combatFacet = await hre.viem.deployContract("CombatFacet", [], {
    libraries: {
      LootLib: lootLib.address,
      CombatLib: combatLib.address,
      BeastLib: beastLib.address,
      BagLib: bagLib.address,
      StatsLib: statsLib.address,
      ItemLib: itemLib.address,
      EquipmentLib: equipmentLib.address,
      AdventurerLib: adventurerLib.address,
      LibAdventurerActions: libAdventurerActions.address,
      LibGameEvents: libGameEvents.address,
    }
  });
  const exploreFacet = await hre.viem.deployContract("ExploreFacet", [], {
    libraries: {
      ObstacleLib: obstacleLib.address,
      LootLib: lootLib.address,
      CombatLib: combatLib.address,
      StatsLib: statsLib.address,
      ItemLib: itemLib.address,
      BagLib: bagLib.address,
      EquipmentLib: equipmentLib.address,
      AdventurerLib: adventurerLib.address,
      LibAdventurerActions: libAdventurerActions.address,
      LibGameEvents: libGameEvents.address,
    }
  });
  const gameFacet = await hre.viem.deployContract("GameFacet", [], {
    libraries: {
      LootLib: lootLib.address,
      BeastLib: beastLib.address,
      AdventurerLib: adventurerLib.address,
      AdventurerMetadataLib: adventurerMetadataLib.address,
      LibGameEvents: libGameEvents.address,
    }
  });
  const infoFacet = await hre.viem.deployContract("InfoFacet");
  const itemsFacet = await hre.viem.deployContract("ItemsFacet", [], {
    libraries: {
      CombatLib: combatLib.address,
      LootLib: lootLib.address,
      ItemLib: itemLib.address,
      BagLib: bagLib.address,
      EquipmentLib: equipmentLib.address,
      AdventurerLib: adventurerLib.address,
      LibAdventurerActions: libAdventurerActions.address,
      LibGameEvents: libGameEvents.address,
    }
  });
  const randomnessFacet = await hre.viem.deployContract("RandomnessFacet", [], {
    libraries: {
      BagLib: bagLib.address,
      ItemLib: itemLib.address,
      StatsLib: statsLib.address,
      EquipmentLib: equipmentLib.address,
      AdventurerLib: adventurerLib.address,
      LibItemsActions: libItemsActions.address,
      LibGameEvents: libGameEvents.address,
    }
  });
  const upgradeFacet = await hre.viem.deployContract("UpgradeFacet", [], {
    libraries: {
      MarketLib: marketLib.address,
      LootLib: lootLib.address,
      ItemLib: itemLib.address,
      BagLib: bagLib.address,
      EquipmentLib: equipmentLib.address,
      AdventurerLib: adventurerLib.address,
      LibGameEvents: libGameEvents.address,
    }
  });
  console.log('Facet libraries deployed');

  const erc721 = await hre.viem.deployContract("GameERC721");

  const diamondCutFacet = await hre.viem.deployContract("DiamondCutFacet");
  console.log('DiamondCutFacet deployed:', diamondCutFacet.address);

  const diamond = await hre.viem.deployContract("Diamond", [owner.account.address, diamondCutFacet.address]);
  console.log('Diamond deployed:', diamond.address);

  const diamondInit = await hre.viem.deployContract("DiamondInit");

  const facets = {
    DiamondLoupeFacet: diamondLoupeFacet.address,
    OwnershipFacet: ownershipFacet.address,
    AdminFacet: adminFacet.address,
    AdventurerFacet: adventurerFacet.address,
    CombatFacet: combatFacet.address,
    ExploreFacet: exploreFacet.address,
    GameFacet: gameFacet.address,
    InfoFacet: infoFacet.address,
    ItemsFacet: itemsFacet.address,
    RandomnessFacet: randomnessFacet.address,
    UpgradeFacet: upgradeFacet.address,
  };

  await erc721.write.transferOwnership([diamond.address]);
  await delay(5000);

  const diamondCut = await hre.viem.getContractAt("IDiamondCut", diamond.address);

  for (const [facetName, facetAddress] of Object.entries(facets)) {
    const facet = await hre.viem.getContractAt(facetName, facetAddress);
    const cut = [{
      facetAddress: facet.address,
      action: FacetCutAction.Add,
      functionSelectors: getSelectors(facet)
    }];

    console.log(`Adding ${facetName} to diamond`);
    const { request } = await publicClient.simulateContract({
      address: diamond.address,
      abi: diamondCut.abi,
      functionName: "diamondCut",
      args: [
        cut,
        '0x0000000000000000000000000000000000000000',
        '',
      ]
    });

    // Execute cuts in batches
    const tx = await owner.writeContract(request);
    await publicClient.waitForTransactionReceipt({ hash: tx });
    console.log(`Added ${facetName} to diamond`);
  }

  console.log('Executing diamond init');
  const EMPTY_ADDRESS = '0x0000000000000000000000000000000000000000';
  const ONE_ADDRESS = '0x0000000000000000000000000000000000000001';

  const initFunc = encodeFunctionData({
    abi: diamondInit.abi,
    functionName: "init",
    args: [{
      paymentToken: EMPTY_ADDRESS,
      ethAddress: EMPTY_ADDRESS,
      daoAddress: ONE_ADDRESS,
      pgAddress: EMPTY_ADDRESS,
      beastsAddress: EMPTY_ADDRESS,
      terminalTimestamp: 0n,
      vrfProviderAddress: EMPTY_ADDRESS,
      randomnessRotationInterval: 1,
      oracleAddress: EMPTY_ADDRESS,
      renderContract: EMPTY_ADDRESS,
      erc721Address: erc721.address,
    }]
  });

  const { request } = await publicClient.simulateContract({
    address: diamond.address,
    abi: diamondCut.abi,
    functionName: "diamondCut",
    args: [
      [],
      diamondInit.address,
      initFunc
    ]
  });

  const tx = await owner.writeContract(request);
  await publicClient.waitForTransactionReceipt({ hash: tx });
  console.log('Executed diamond init');

  const infoContract = await hre.viem.getContractAt("InfoFacet", diamond.address);
  const lordsAddress = await infoContract.read.getLordsAddress();
  console.log('Lords address', lordsAddress);

  const daoAddress = await infoContract.read.getDaoAddress();
  console.log('DAO address', daoAddress);

  const gameContract = await hre.viem.getContractAt("GameFacet", diamond.address);
  await gameContract.write.newGame([
    owner.account.address,
    16,
    'Player One',
    true,
  ]);

  console.log('Game Number', await infoContract.read.getGameCount());

  // Update web env file with new diamond address
  const envFilePath = path.join(__dirname, '../../web/.env');
  updateEnvFile(envFilePath, {
    REACT_APP_INTERLUDE_DIAMOND_ADDRESS: diamond.address,
  });
  console.log('Updated web with new diamond address');

  // Copy diamond ABI to web
  const diamondArtifactPath = path.join(__dirname, '../artifacts/hardhat-diamond-abi/HardhatDiamondABI.sol/InterludeSurvivor.json');
  const diamondWebAbiPath = path.join(__dirname, '../../web/src/abi/interlude-diamond.json');
  copyAbi(diamondArtifactPath, diamondWebAbiPath);
  console.log('Diamond ABI copied to web');

  console.log('Done');
}

const delay = (ms: number) => new Promise(resolve => setTimeout(resolve, ms));

main().catch(console.error);