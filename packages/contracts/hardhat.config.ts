import type { HardhatUserConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-toolbox-viem";
import "@nomicfoundation/hardhat-foundry";
import "hardhat-contract-sizer";
import "hardhat-diamond-abi";

import * as diamondUtils from './utils/diamond';

const abiCache = new diamondUtils.AbiCache();

const config: HardhatUserConfig = {
  solidity: {
    version: "0.8.24",
    settings: {
      viaIR: true,
      optimizer: {
        enabled: true,
        runs: 50,
      },
    }
  },
  diamondAbi: {
    // This plugin will combine all ABIs from any Smart Contract with `Facet` in the name or path and output it as `InterludeSurvivor.json`
    name: 'InterludeSurvivor',
    include: ['Facet', 'LibAdventurerActions', 'LibBeastActions', 'LibCommonActions', 'LibItemsActions', 'LibGameEvents'],
    // We explicitly set `strict` to `true` because we want to validate our facets don't accidentally provide overlapping functions
    strict: false,
    // We use our diamond utils to filter some functions we ignore from the combined ABI
    filter(abiElement: any, index: number, abi: unknown[], fullyQualifiedName: string) {
      if (abiCache.has(abiElement)) {
        return false;
      }

      abiCache.include(abiElement);
      const signature = diamondUtils.toSignature(abiElement);
      return diamondUtils.isIncluded(fullyQualifiedName, signature);
    },
  },
  contractSizer: {
    alphaSort: true,
    disambiguatePaths: false,
    runOnCompile: true,
  },
  networks: {
    hardhat: {
      chainId: 1337,
    },
    local: {
      url: 'http://localhost:8546',
      accounts: ['0x029a482f6f1b98b3a9f7379f983f53d9e19da35c69e8529836fd8170561d0526']
    },
    blastTestnet: {
      chainId: 168587773,
      url: 'https://blast-sepolia.blockpi.network/v1/rpc/public',
      accounts: ['0x029a482f6f1b98b3a9f7379f983f53d9e19da35c69e8529836fd8170561d0526']
    },
  }
};

export default config;
