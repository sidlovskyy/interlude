export type Adventurer = {
  health: bigint;
  xp: bigint;
  gold: bigint;
  beastHealth: bigint;
  statUpgradesAvailable: boolean;
  stats: AdventurerStats;
  equipment: AdventurerEquipment;
  battleActionCount: bigint;
  mutated: boolean;
  awaitingItemSpecials: boolean;
};

export type AdventurerStats = {
  strength: bigint;
  dexterity: bigint;
  vitality: bigint;
  intelligence: bigint;
  wisdom: bigint;
  charisma: bigint;
  luck: bigint;
};

export type AdventurerEquipment = {
  weapon: AdventurerEquipmentItem;
  chest: AdventurerEquipmentItem;
  head: AdventurerEquipmentItem;
  waist: AdventurerEquipmentItem;
  foot: AdventurerEquipmentItem;
  hand: AdventurerEquipmentItem;
  neck: AdventurerEquipmentItem;
  ring: AdventurerEquipmentItem;
};

export type AdventurerEquipmentItem = {
  id: bigint;
  xp: bigint;
};

export const decodeAdventurer = (adventurer: any): Adventurer => {
  const [health,
    xp,
    gold,
    beastHealth,
    statUpgradesAvailable,
    [
      strength,
      dexterity,
      vitality,
      intelligence,
      wisdom,
      charisma,
      luck
    ],
    [
      [
        weaponId,
        weaponXp
      ],
      [
        chestId,
        chestXp
      ],
      [
        headId,
        headXp
      ],
      [
        waistId,
        waistXp
      ],
      [
        footId,
        footXp
      ],
      [
        handId,
        handXp
      ],
      [
        neckId,
        neckXp
      ],
      [
        ringId,
        ringXp
      ]
    ],
    battleActionCount,
    mutated,
    awaitingItemSpecials,
  ] = adventurer;

  return {
    health,
    xp,
    gold,
    beastHealth,
    statUpgradesAvailable,
    stats: {
      strength,
      dexterity,
      vitality,
      intelligence,
      wisdom,
      charisma,
      luck,
    },
    equipment: {
      weapon: {
        id: weaponId,
        xp: weaponXp,
      },
      chest: {
        id: chestId,
        xp: chestXp,
      },
      head: {
        id: headId,
        xp: headXp,
      },
      waist: {
        id: waistId,
        xp: waistXp,
      },
      foot: {
        id: footId,
        xp: footXp,
      },
      hand: {
        id: handId,
        xp: handXp,
      },
      neck: {
        id: neckId,
        xp: neckXp,
      },
      ring: {
        id: ringId,
        xp: ringXp,
      },
    },
    battleActionCount,
    mutated,
    awaitingItemSpecials,
  }
};