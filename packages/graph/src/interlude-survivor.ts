// noinspection DuplicatedCode

import { BigInt, Bytes, log } from '@graphprotocol/graph-ts';

import {
  SetAdventurerObituary as SetAdventurerObituaryEvent,
  UpdatedAdventurerName as UpdatedAdventurerNameEvent,
  AdventurerLeveledUp as AdventurerLeveledUpEvent,
  AttackedBeast as AttackedBeastEvent,
  AttackedByBeast as AttackedByBeastEvent,
  FleeFailed as FleeFailedEvent,
  FleeSucceeded as FleeSucceededEvent,
  ItemsLeveledUp as ItemsLeveledUpEvent,
  ReceivedLevelSeed as ReceivedLevelSeedEvent,
  RequestedItemSpecialsSeed as RequestedItemSpecialsSeedEvent,
  RequestedLevelSeed as RequestedLevelSeedEvent,
  SlayedBeast as SlayedBeastEvent,
  UpgradesAvailable as UpgradesAvailableEvent,
  AmbushedByBeast as AmbushedByBeastEvent,
  DiscoveredBeast as DiscoveredBeastEvent,
  DiscoveredGold as DiscoveredGoldEvent,
  DiscoveredHealth as DiscoveredHealthEvent,
  DiscoveredLoot as DiscoveredLootEvent,
  DodgedObstacle as DodgedObstacleEvent,
  EquipmentChanged as EquipmentChangedEvent,
  HitByObstacle as HitByObstacleEvent,
  RewardDistribution as RewardDistributionEvent,
  StartGame as StartGameEvent,
  DroppedItems as DroppedItemsEvent,
  EquippedItems as EquippedItemsEvent,
  AdventurerUpgraded as AdventurerUpgradedEvent,
  PurchasedItems as PurchasedItemsEvent,
  PurchasedPotions as PurchasedPotionsEvent, NewHighScore, AdventurerDied, ReceivedItemSpecialsSeed,
} from "../generated/InterludeSurvivor/InterludeSurvivor"

import { Adventurer } from "../generated/schema"

function loadAdventurer(adventurerId: string): Adventurer {
  let entity = Adventurer.load(adventurerId);
  if (!entity) {
    throw new Error("Adventurer not found: " + adventurerId);
  }
  return entity;
}

function getEntropy(seed: BigInt): Bytes {
  return Bytes.fromByteArray(Bytes.fromBigInt(seed));
}

export function handleStartGame(event: StartGameEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerMeta = event.params.adventurerMeta;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;
  log.info("Starting new game. Adventurer ID: {}", [adventurerId]);

  const entity = new Adventurer(adventurerId);
  entity.name = event.params.adventurerName;
  entity.level = 1;

  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.birthDate = adventurerMeta.birthDate;
  entity.deathDate = adventurerMeta.deathDate;

  entity.timestamp = event.block.timestamp;

  entity.save();
}

export function handleRewardDistribution(
  event: RewardDistributionEvent
): void {

  // TODO: Implement this one...
}

export function handleSetAdventurerObituary(
  event: SetAdventurerObituaryEvent
): void {}

export function handleUpdatedAdventurerName(
  event: UpdatedAdventurerNameEvent
): void {
  const entity = loadAdventurer(event.params.adventurerId.toString());
  entity.name = event.params.name;
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleAdventurerLeveledUp(
  event: AdventurerLeveledUpEvent
): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.level = event.params.newLevel;

  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleAttackedBeast(event: AttackedBeastEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update beasts here...
}

export function handleAttackedByBeast(event: AttackedByBeastEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update beasts here...
}

export function handleFleeFailed(event: FleeFailedEvent): void {
  const adventurerState = event.params.fleeEvent.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update beasts here...
}

export function handleFleeSucceeded(event: FleeSucceededEvent): void {
  const adventurerState = event.params.fleeEvent.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update beasts here...
}

export function handleItemsLeveledUp(event: ItemsLeveledUpEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update items here...
}

export function handleReceivedLevelSeed(event: ReceivedLevelSeedEvent): void {
  const entity = loadAdventurer(event.params.adventurerId.toString());
  entity.entropy = Bytes.fromByteArray(Bytes.fromBigInt(event.params.seed));
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleRequestedItemSpecialsSeed(
  event: RequestedItemSpecialsSeedEvent
): void {}

export function handleRequestedLevelSeed(event: RequestedLevelSeedEvent): void {
  const entity = loadAdventurer(event.params.adventurerId.toString());
  entity.entropy = Bytes.fromByteArray(Bytes.fromBigInt(event.params.seed));
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleSlayedBeast(event: SlayedBeastEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update beasts and battles here...
}

export function handleUpgradesAvailable(event: UpgradesAvailableEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update items here...
}

export function handleAmbushedByBeast(event: AmbushedByBeastEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update beasts here...
}

export function handleDiscoveredBeast(event: DiscoveredBeastEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handleDiscoveredGold(event: DiscoveredGoldEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handleDiscoveredHealth(event: DiscoveredHealthEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handleDiscoveredLoot(event: DiscoveredLootEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handleDodgedObstacle(event: DodgedObstacleEvent): void {
  const adventurerState = event.params.obstacleEvent.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handleEquipmentChanged(event: EquipmentChangedEvent): void {
  const adventurerState = event.params.adventurerStateWithBag.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handleHitByObstacle(event: HitByObstacleEvent): void {
  const adventurerState = event.params.obstacleEvent.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handleDroppedItems(event: DroppedItemsEvent): void {
  const adventurerState = event.params.adventurerStateWithBag.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handleNewHighScore(event: NewHighScore): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.save();

  // TODO: Update other things here...
}

export function handleAdventurerDied(event: AdventurerDied): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.save();

  // TODO: Update other things here...
}

export function handleReceivedItemSpecialsSeed(event: ReceivedItemSpecialsSeed): void {
  // TODO: Update other things here...
}

export function handleEquippedItems(event: EquippedItemsEvent): void {
  const adventurerState = event.params.adventurerStateWithBag.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handleAdventurerUpgraded(event: AdventurerUpgradedEvent): void {
  const adventurerState = event.params.adventurerStateWithBag.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handlePurchasedItems(event: PurchasedItemsEvent): void {
  const adventurerState = event.params.adventurerStateWithBag.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}

export function handlePurchasedPotions(event: PurchasedPotionsEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const entity = loadAdventurer(adventurerId);
  entity.entropy = getEntropy(adventurerState.levelSeed);
  entity.owner = adventurerState.owner;
  entity.health = adventurer.health;
  entity.strength = stats.strength;
  entity.dexterity = stats.dexterity;
  entity.vitality = stats.vitality;
  entity.intelligence = stats.intelligence;
  entity.wisdom = stats.wisdom;
  entity.charisma = stats.charisma;
  entity.luck = stats.luck;
  entity.xp = adventurer.xp;
  entity.weapon = equipment.weapon.id;
  entity.chest = equipment.chest.id;
  entity.head = equipment.head.id;
  entity.waist = equipment.waist.id;
  entity.foot = equipment.foot.id;
  entity.hand = equipment.hand.id;
  entity.neck = equipment.neck.id;
  entity.ring = equipment.ring.id;
  entity.beastHealth = adventurer.beastHealth;
  entity.statUpgrades = adventurer.statUpgradesAvailable;
  entity.battleActionCount = adventurer.battleActionCount;
  entity.gold = adventurer.gold;

  entity.timestamp = event.block.timestamp;
  entity.save();

  // TODO: Update other things here...
}