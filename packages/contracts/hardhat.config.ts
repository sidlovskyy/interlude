import type { HardhatUserConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-toolbox-viem";
import "@nomicfoundation/hardhat-foundry";
import "hardhat-contract-sizer";
import "hardhat-diamond-abi";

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
    name: "InterludeDiamond",
    include: ["Facet"],
    strict: false,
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
  }
};

export default config;
