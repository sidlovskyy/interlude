import React from 'react';

import './GameActions.css';
import { Adventurer } from '../../utils';

type Props = {
  adventurerId: bigint | null;
  adventurer: Adventurer | null;
  onAttackClicked: () => void;
  onFleeClicked: () => void;
  onUpgradeClicked: () => void;
  onExploreClicked: () => void;
};

const GameActions: React.FC<Props> = (props: Props) => {
  const { adventurerId, adventurer, onAttackClicked, onUpgradeClicked, onExploreClicked, onFleeClicked } = props;

  if (!adventurerId || !adventurer) {
    return null;
  }

  const isDead = adventurer.health <= 0;
  const isInBattle = adventurer.beastHealth > 0;

  return (
    <div className="actions-row">
      <h3>Actions</h3>
      {isDead ? (
        <div>
          Adventurer is dead :(
        </div>
      ) : (
        <>
          <div>
            Is in battle: {isInBattle ? 'Yes' : 'No'}
          </div>
          {isInBattle ? (
            <>
              <div>
                Attack the beast: &nbsp;
                <button onClick={onAttackClicked}>Attack</button>
              </div>
              <div>
                Flee from the beast: &nbsp;
                <button onClick={onFleeClicked}>Escape</button>
              </div>
            </>
          ) : (adventurer.statUpgradesAvailable ? (
              <div>
                Please upgrade your adventurer: &nbsp;
                <button onClick={onUpgradeClicked}>Upgrade</button>
              </div>
            ) : (
              <div>
                Please explore world for new adventures: &nbsp;
                <button onClick={onExploreClicked}>Explore</button>
              </div>
            )
          )}
        </>
      )}
      <br />
    </div>
  );
};

export default GameActions;