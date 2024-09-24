import React from 'react';

import { Adventurer, getItemName } from '../../utils';

import './AdventurerInfo.css';

import Row from '../common/Row';

type Props = {
  adventurerId: bigint | null;
  adventurer: Adventurer | null;
};

const AdventurerInfo: React.FC<Props> = ({ adventurer, adventurerId }: Props) => {
  if (!adventurer || !adventurerId) {
    return null;
  }

  const { stats, equipment } = adventurer;

  return (
    <div className='adventurer-info'>
      <div className='stats-column'>
        <h3>Main Stats</h3>
        <Row label="Adventurer ID" value={adventurerId.toString()} />
        <Row label="Health" value={adventurer.health.toString()} />
        <Row label="XP" value={adventurer.xp.toString()} />
        <Row label="Gold" value={adventurer.gold.toString()} />
        <Row label="Beast Health" value={adventurer.beastHealth.toString()} />
        <Row label="Battle Action Count" value={adventurer.battleActionCount.toString()} />
        <Row label="Stats Upgrade Available" value={adventurer.statUpgradesAvailable ? 'Yes' : 'No'} />
        <Row label="Awaiting Item Special" value={adventurer.awaitingItemSpecials ? 'Yes' : 'No'} />
      </div>
      <div className='stats-column'>
        <h3>Stats</h3>
        <Row label="Strength" value={stats.strength.toString()} />
        <Row label="Dexterity" value={stats.dexterity.toString()} />
        <Row label="Vitality" value={stats.vitality.toString()} />
        <Row label="Intelligence" value={stats.intelligence.toString()} />
        <Row label="Wisdom" value={stats.wisdom.toString()} />
        <Row label="Charisma" value={stats.charisma.toString()} />
        <Row label="Luck" value={stats.luck.toString()} />
      </div>
      <div className='stats-column'>
        <h3>Equipment</h3>
        <Row label="Weapon" value={`${getItemName(equipment.weapon.id)} (${equipment.weapon.xp.toString()} xp)`} />
        <Row label="Chest" value={`${getItemName(equipment.chest.id)} (${equipment.chest.xp.toString()} xp)`} />
        <Row label="Head" value={`${getItemName(equipment.head.id)} (${equipment.head.xp.toString()} xp)`} />
        <Row label="Waist" value={`${getItemName(equipment.waist.id)} (${equipment.waist.xp.toString()} xp)`} />
        <Row label="Foot" value={`${getItemName(equipment.foot.id)} (${equipment.foot.xp.toString()} xp)`} />
        <Row label="Hand" value={`${getItemName(equipment.hand.id)} (${equipment.hand.xp.toString()} xp)`} />
        <Row label="Neck" value={`${getItemName(equipment.neck.id)} (${equipment.neck.xp.toString()} xp)`} />
        <Row label="Ring" value={`${getItemName(equipment.ring.id)} (${equipment.ring.xp.toString()} xp)`} />
      </div>
    </div>
  );
};

export default AdventurerInfo;