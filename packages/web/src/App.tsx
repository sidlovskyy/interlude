import React, { useState } from 'react';
import { ethers } from 'ethers';
import './App.css';

const provider = new ethers.JsonRpcProvider(process.env.REACT_APP_RPC);

function App() {
  const [block, setBlock] = useState<number | null>(null);

  const getBlock = async () => {
    setBlock(await provider.getBlockNumber());
  };

  return (
    <div className="App">
      <header className="App-header">
        <p>
          Block: { block }
        </p>
        <button className="button" onClick={getBlock}>Click Me!</button>
      </header>
    </div>
  );
}

export default App;
