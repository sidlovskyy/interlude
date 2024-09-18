import { Address, BigInt } from '@graphprotocol/graph-ts';

export interface AdventurerState {
  owner: Address;
  adventurerId: BigInt;
  levelSeed: BigInt;
  adventurer: Adventurer;
}

export interface Adventurer {
  health: i32;
  xp: i32;
  gold: i32;
  beastHealth: i32;
  statUpgradesAvailable: i32;
  stats: AdventurerStats;
  equipment: AdventurerEquipment;
  battleActionCount: i32;
  mutated: boolean;
  awaitingItemSpecials: boolean;
}

export interface AdventurerStats {
  strength: i32;
  dexterity: i32;
  vitality: i32;
  intelligence: i32;
  wisdom: i32;
  charisma: i32;
  luck: i32;
}

export interface AdventurerEquipment {
  weapon: AdventurerEquipmentItem;
  chest: AdventurerEquipmentItem;
  head: AdventurerEquipmentItem;
  waist: AdventurerEquipmentItem;
  foot: AdventurerEquipmentItem;
  hand: AdventurerEquipmentItem;
  neck: AdventurerEquipmentItem;
  ring: AdventurerEquipmentItem;
}

export interface AdventurerEquipmentItem {
  id: i32;
  xp: i32;
}

export interface AdventurerMetadata {
  birthDate: BigInt;
  deathDate: BigInt;
  levelSeed: BigInt;
  itemSpecialsSeed: i32;
  rankAtDeath: i32;
  delayStatReveal: boolean;
}