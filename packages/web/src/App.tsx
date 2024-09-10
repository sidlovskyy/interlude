import React, { useState } from 'react';
import { ethers } from 'ethers';
import './App.css';
import abi from './abi/interlude-diamond.json';
import ConnectWallet from './ConnectWallet';

function App() {
  const [connected, setConnected] = useState(false);
  const [provider, setProvider] = useState<ethers.JsonRpcApiProvider | null>(null);
  const [signer, setSigner] = useState<ethers.JsonRpcSigner | null>(null);
  const [block, setBlock] = useState<number | null>(null);
  const [diamond, setDiamond] = useState<ethers.Contract | null>(null);
  const [balanceString, setBalanceString] = useState<string | null>(null);
  const [numberOfGames, setNumberOfGames] = useState<bigint | null>(null);
  const [events, setEvents] = useState<any[]>([]);

  const onAccountChange = async (provider: ethers.JsonRpcApiProvider, signer: ethers.JsonRpcSigner) => {
    try {
      setProvider(provider);
      setSigner(signer);

      console.log(`Diamond address: ${process.env.REACT_APP_INTERLUDE_DIAMOND_ADDRESS}`);
      const contract = new ethers.Contract(process.env.REACT_APP_INTERLUDE_DIAMOND_ADDRESS, abi, signer);
      setDiamond(contract);
      setBlock(await provider.getBlockNumber());

      const balance = await provider.getBalance(signer.address);
      setBalanceString(ethers.formatEther(balance.toString()));

      try {
        setNumberOfGames(await contract.getGameCount());
      } catch (e) {
        console.error("Error getting number of games", e);
      }

      // Listen to all events
      await contract.on("*", (event) => {
        console.log(`Event: ${event.eventName}`, event);
        setEvents((prevEvents) => [{
          name: event.eventName,
          args: formatArgs(event.args)
        }, ...prevEvents].slice(0, 10));
      });

      setConnected(true);
    } catch (error) {
      console.error("User denied account access or error occurred", error);
    }
  }

  const createNewGame = async () => {
    if (!diamond || !signer) {
      return;
    }

    try {
      console.log(`Creating new game for ${signer.address}`);
      const tx = await diamond.newGame(signer.address, 16, "Player Two", true);

      console.log(`Transaction: ${tx.hash}`);
      await tx.wait();
      setNumberOfGames(await diamond.getGameCount());
    } catch (error) {
      console.error("User denied account access or error occurred", error);
    }
  };

  return (
    <div className="App">
      <div className="App-header">
        <ConnectWallet onAccountChanged={onAccountChange} />
        {connected && (
          <>
            <div>Block: {block}</div>
            <div>Balance: {balanceString} ETH</div>
            <div>
              <button onClick={createNewGame}>New Game</button>
            </div>
          </>
        )}
      </div>
      <div className="App-body">
        <div className="App-body-item">
          {connected && (
            <div>Number of games: {numberOfGames?.toString()}</div>
          )}
        </div>
        <div className="App-body-item">
          {connected && (
            <>
              <div>Events:</div>
              <br />
              {events.map((evt) => (
                <div>
                  <hr />
                  Name: {evt.name}
                  <div className="Args">Args: {JSON.stringify(evt.args, null, 2)}</div>
                </div>
              ))}
            </>
          )}
        </div>
      </div>
    </div>
  );
}

const formatArgs = (args: any[]) => {
  return args.map(arg => {
    if (ethers.isAddress(arg)) {
      return ethers.getAddress(arg); // Format Ethereum address
    } else if (typeof arg === 'bigint') {
      return arg.toString(); // Convert to string
    } else if (typeof arg === 'string') {
      return arg; // Keep string as is
    } else if (typeof arg === 'number') {
      return arg; // Keep number as is
    } else {
      try {
        return JSON.stringify(arg); // Fallback for other types
      } catch (error) {
        return arg.toString();
      }
    }
  });
};

export default App;
