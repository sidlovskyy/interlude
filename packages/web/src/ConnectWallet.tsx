import React, { useState } from 'react';
import { ethers } from 'ethers';

declare global {
  interface Window {
    ethereum: any;
  }
}

type Props = {
  onAccountChanged: (provider: ethers.JsonRpcApiProvider, signer: ethers.JsonRpcSigner) => void;
}

const ConnectWallet: React.FC<Props> = ({ onAccountChanged }: Props) => {
  const [account, setAccount] = useState<string | null>(null);

  const connectToMetaMask = async () => {
    if (window.ethereum) {
      try {
        const provider = new ethers.BrowserProvider(window.ethereum);
        await provider.send("eth_requestAccounts", []);
        const signer = await provider.getSigner();
        setAccount(signer.address);
        onAccountChanged(provider, signer);
        console.log('Account changed successfully.', signer.address);
      } catch (error) {
        console.error("User denied account access or error occurred", error);
      }
    } else {
      console.log("MetaMask is not installed");
    }
  };

  return (
    <div>
      <button onClick={connectToMetaMask}>
        {account ? `Connected: ${account}` : "Connect to MetaMask"}
      </button>
    </div>
  );
}

export default ConnectWallet;
