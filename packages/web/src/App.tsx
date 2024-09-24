import React, { useState } from 'react';
import { ethers } from 'ethers';
import './App.css';
import abi from './abi/interlude-diamond.json';
import ConnectWallet from './ConnectWallet';

function App() {
  const [connected, setConnected] = useState(false);
  const [provider, setProvider] = useState<ethers.JsonRpcApiProvider | null>(null);
  const [signer, setSigner] = useState<ethers.JsonRpcSigner | null>(null);
  const [adventurerId, setAdventurerId] = useState<bigint | null>(null);
  const [adventurer, setAdventurer] = useState<any| null>(null);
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

      const numberOfGames = await contract.getGameCount();
      setNumberOfGames(numberOfGames);
      setAdventurerId(numberOfGames);

      const updatedAdventurer = await contract.getAdventurer(numberOfGames);
      setAdventurer(updatedAdventurer);
      console.log(updatedAdventurer);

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

  const attack = async () => {
    if (!diamond || !signer) {
      return;
    }

    try {
      console.log(`Attacking ${adventurerId}`);
      const tx = await diamond.attack(adventurerId, true);

      console.log(`Transaction: ${tx.hash}`);
      await tx.wait();
      const updatedAdventurer = await diamond.getAdventurer(numberOfGames);
      setAdventurer(updatedAdventurer);
      console.log(updatedAdventurer);
    } catch (error) {
      console.error("Attack error occurred", error);
    }
  };

  const upgrade = async () => {
    if (!diamond || !signer) {
      return;
    }

    try {
      console.log(`Upgrading ${adventurerId}`);
      const tx = await diamond.upgrade(adventurerId, 0, {
        strength: 0,
        dexterity: 0,
        vitality: 0,
        intelligence: 0,
        wisdom: 0,
        charisma: 1,
        luck: 0
      }, []);

      console.log(`Transaction: ${tx.hash}`);
      await tx.wait();
      const updatedAdventurer = await diamond.getAdventurer(numberOfGames);
      setAdventurer(updatedAdventurer);
      console.log(updatedAdventurer);
    } catch (error) {
      console.error("Upgrade error occurred", error);
    }
  };

  const explore = async () => {
    if (!diamond || !signer) {
      return;
    }

    try {
      console.log(`Exploring ${adventurerId}`);
      const tx = await diamond.explore(adventurerId, true);

      console.log(`Transaction: ${tx.hash}`);
      await tx.wait();
      const updatedAdventurer = await diamond.getAdventurer(numberOfGames);
      setAdventurer(updatedAdventurer);
      console.log(updatedAdventurer);
    } catch (error) {
      console.error("Explore error occurred", error);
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
            <div>
              Adventurer ID:
              <input
                type='text'
                value={adventurerId?.toString()}
                onChange={(e) => setAdventurerId(BigInt(e.target.value))}
              />
            </div>
            <div>
              <button onClick={attack}>Attack</button>
            </div>
            <hr />
            <div>
              <button onClick={upgrade}>Upgrade</button>
            </div>
            <hr />
            <div>
              <button onClick={explore}>Explore</button>
            </div>
            <hr />
            <div>
              Adventurer XP: {adventurer?.xp}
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
