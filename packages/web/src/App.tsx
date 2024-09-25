import React, { useState } from 'react';
import { ethers } from 'ethers';

import './App.css';

import { Adventurer, decodeAdventurer, formatArgs } from './utils';
import Header from './components/header/Header';
import AdventurerInfo from './components/adventurer/AdventurerInfo';
import GameManager from './components/game/GameManager';
import Events from './components/events/Events';
import { GameContract } from './contract';

function App() {
  const [connected, setConnected] = useState(false);
  const [provider, setProvider] = useState<ethers.JsonRpcApiProvider | null>(null);
  const [signer, setSigner] = useState<ethers.JsonRpcSigner | null>(null);
  const [adventurerId, setAdventurerId] = useState<bigint | null>(null);
  const [adventurer, setAdventurer] = useState<Adventurer | null>(null);
  const [block, setBlock] = useState<number | null>(null);
  const [contract, setContract] = useState<GameContract | null>(null);
  const [balance, setBalance] = useState<bigint | null>(null);
  const [numberOfGames, setNumberOfGames] = useState<bigint | null>(null);
  const [events, setEvents] = useState<any[]>([]);

  const onAccountChange = async (provider: ethers.JsonRpcApiProvider, signer: ethers.JsonRpcSigner) => {
    try {
      setProvider(provider);
      setSigner(signer);

      const contract = new GameContract(process.env.REACT_APP_INTERLUDE_DIAMOND_ADDRESS, signer);
      setContract(contract);
      setBlock(await provider.getBlockNumber());

      const balance = await provider.getBalance(signer.address);
      setBalance(balance);

      const lastAdventurerId = await contract.getGameCount();
      setNumberOfGames(lastAdventurerId);
      setAdventurerId(lastAdventurerId);
      setAdventurer(await contract.getAdventurer(lastAdventurerId));

      const pastEvents = await contract.getPastEvents();
      setEvents(pastEvents.reverse().slice(0, 10));

      // Listen to all events
      await contract.onEvent((event) => {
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
    if (!contract || !signer) {
      return;
    }

    try {
      await contract.newGame(signer.address, 16, "Player Two", true);

      const lastAdventurerId = await contract.getGameCount();
      setNumberOfGames(lastAdventurerId);
      setAdventurerId(lastAdventurerId);

      setAdventurer(await contract.getAdventurer(lastAdventurerId));
    } catch (error) {
      console.error("User denied account access or error occurred", error);
    }
  };

  const attack = async () => {
    if (!adventurerId || !contract || !signer) {
      return;
    }

    try {
      await contract.attack(adventurerId, true);

      setAdventurer(await contract.getAdventurer(adventurerId));
    } catch (error) {
      console.error("Attack error occurred", error);
    }
  };

  const upgrade = async () => {
    if (!adventurerId || !contract || !signer) {
      return;
    }

    try {
      await contract.upgrade(adventurerId, 0, {
        strength: 0,
        dexterity: 0,
        vitality: 0,
        intelligence: 0,
        wisdom: 0,
        charisma: 1,
        luck: 0
      }, []);

      setAdventurer(await contract.getAdventurer(adventurerId));
    } catch (error) {
      console.error("Upgrade error occurred", error);
    }
  };

  const explore = async () => {
    if (!adventurerId || !contract || !signer) {
      return;
    }

    try {
      await contract.explore(adventurerId, true);

      setAdventurer(await contract.getAdventurer(adventurerId));
    } catch (error) {
      console.error("Explore error occurred", error);
    }
  };

  const onAdventurerIdChanged = async (id: bigint) => {
    if (!contract) {
      return;
    }

    setAdventurerId(id);
    setAdventurer(decodeAdventurer(await contract.getAdventurer(id)));
  };

  return (
    <div className="App">
      <Header
        block={block}
        balance={balance}
        onAccountChanged={onAccountChange}
      />
      {(connected && !!adventurer) && (
        <>
          <div className="App-header">
            <GameManager
              adventurerId={adventurerId}
              numberOfGames={numberOfGames}
              onAdventurerIdChanged={onAdventurerIdChanged}
              onCreateNewGameClicked={createNewGame}
            />
            <AdventurerInfo
              adventurerId={adventurerId}
              adventurer={adventurer}
            />
            <div>
              <button onClick={attack}>Attack</button>
            </div>
            <div>
              <button onClick={upgrade}>Upgrade</button>
            </div>
            <div>
              <button onClick={explore}>Explore</button>
            </div>
          </div>
          <Events events={events} />
        </>
      )}
    </div>
  );
}

export default App;
