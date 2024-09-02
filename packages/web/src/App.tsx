import React, { useState } from 'react';
import { ethers } from 'ethers';
import './App.css';
import artifact from './abi/interlude-diamond.json';

const provider = new ethers.JsonRpcProvider(process.env.REACT_APP_RPC);
const diamond = new ethers.Contract(process.env.REACT_APP_INTERLUDE_DIAMOND_ADDRESS, artifact.abi, provider);

function App() {
  const [block, setBlock] = useState<number | null>(null);
  const [lords, setLords] = useState<string | null>(null);
  const [dao, setDao] = useState<string | null>(null);

  const getData = async () => {
    setBlock(await provider.getBlockNumber());
    setLords(await diamond.getLordsAddress());
    setDao(await diamond.getDaoAddress());
  };

  return (
    <div className="App">
      <header className="App-header">
        <p>
          Block: {block}
        </p>
        <p>
          Lords: {lords}
        </p>
        <p>
          Dao: {dao}
        </p>
        <button className="button" onClick={getData}>Click Me!</button>
      </header>
    </div>
  );
}

export default App;
