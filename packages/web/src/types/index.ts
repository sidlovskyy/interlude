import { ethers } from 'ethers';

declare global {
  interface Window {
    ethereum: any;
  }
}

export type OnAccountChanged = (provider: ethers.JsonRpcApiProvider, signer: ethers.JsonRpcSigner) => void;