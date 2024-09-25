import React, { useEffect, useState } from 'react';

import './GameManager.css';

type Props = {
  adventurerId: bigint | null;
  numberOfGames: bigint | null;
  onAdventurerIdChanged: (adventurerId: bigint) => void;
  onCreateNewGameClicked: () => void;
};

const GameManager: React.FC<Props> = (props: Props) => {
  const { adventurerId, numberOfGames, onAdventurerIdChanged, onCreateNewGameClicked } = props;

  const [id, setId] = useState<bigint | null>(adventurerId);

  useEffect(() => {
    setId(adventurerId);
  }, [adventurerId]);

  const onChangeAdventurerClick = () => {
    if (id) {
      onAdventurerIdChanged(id);
    }
  };

  if (!adventurerId) {
    return null;
  }

  return (
    <div className='manager-row'>
      <div>
        Adventurer / Game ID:
        <input
          type='text'
          value={id?.toString()}
          onChange={(e) => setId(BigInt(e.target.value))}
          style={{ marginLeft: '1rem', width: '3rem' }}
        />
        <span style={{ marginLeft: '1rem' }}>
          (out of {numberOfGames?.toString()} games)
        </span>
        <button onClick={onChangeAdventurerClick} style={{ marginLeft: '1.5rem' }}>Reload</button>
      </div>
      <div>
        <button onClick={onCreateNewGameClicked}>New Game</button>
      </div>
    </div>
  );
};

export default GameManager;