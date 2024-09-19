// noinspection DuplicatedCode,JSUnusedGlobalSymbols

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

import { Adventurer, Battle, Beast, Discovery, GlobalStats } from "../generated/schema"
import { getBeastName, getHitLocation, getObstacleName } from './utils';

const GLOBAL_ID = "global";

function loadGlobalStats(): GlobalStats {
  let entity = GlobalStats.load(GLOBAL_ID);
  if (!entity) {
    entity = new GlobalStats(GLOBAL_ID);
    entity.countAliveAdventurers = 0;
    entity.countDeadAdventurers = 0;
    entity.countTotalAdventurers = 0;
    entity.countDiscoveriesAndBattles = 0;
    entity.save();
  }
  return entity;
}

function loadAdventurer(adventurerId: string): Adventurer {
  const entity = Adventurer.load(adventurerId);
  if (!entity) {
    throw new Error("Adventurer not found: " + adventurerId);
  }
  return entity;
}

function loadBeast(adventurerId: BigInt, seed: BigInt): Beast {
  const beastId = getBeastEntityId(adventurerId, seed);
  const entity = Beast.load(beastId);
  if (!entity) {
    throw new Error("Beast not found: " + beastId);
  }
  return entity;
}

function getBeastEntityId(adventurerId: BigInt, seed: BigInt): string {
  return adventurerId.toString() + "-" + seed.toString();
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

  const adventurerEntity = new Adventurer(adventurerId);
  adventurerEntity.name = event.params.adventurerName;
  adventurerEntity.level = 1;

  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.birthDate = adventurerMeta.birthDate;
  adventurerEntity.deathDate = adventurerMeta.deathDate;

  adventurerEntity.timestamp = event.block.timestamp;

  adventurerEntity.save();

  const globalStats = loadGlobalStats();
  globalStats.countTotalAdventurers += 1;
  globalStats.countAliveAdventurers += 1;
  globalStats.save();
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
  const adventurerEntity = loadAdventurer(event.params.adventurerId.toString());
  adventurerEntity.name = event.params.name;
  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();
}

export function handleAdventurerLeveledUp(
  event: AdventurerLeveledUpEvent
): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.level = event.params.newLevel;

  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();
}

export function handleAttackedBeast(event: AttackedBeastEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Update beast
  const beastBattleDetails = event.params.beastBattleDetails;
  const beastSpecs = beastBattleDetails.beastSpecs;
  const beastEntity = loadBeast(adventurerState.adventurerId, beastBattleDetails.seed);

  beastEntity.beastId = beastBattleDetails.id;
  beastEntity.beast = getBeastName(beastBattleDetails.id);
  beastEntity.seed = beastBattleDetails.seed;
  beastEntity.special1 = beastSpecs.specials.special1;
  beastEntity.special2 = beastSpecs.specials.special2;
  beastEntity.special3 = beastSpecs.specials.special3;
  beastEntity.health = adventurer.beastHealth;
  beastEntity.level = beastSpecs.level;
  beastEntity.tier = beastSpecs.tier;

  beastEntity.timestamp = event.block.timestamp;
  beastEntity.save();

  // Update battle
  const battleEntity = new Battle(adventurerId.toString() + "-" + event.transaction.hash.toHexString() + "-" + adventurer.battleActionCount.toString());
  battleEntity.adventurerId = adventurerState.adventurerId;
  battleEntity.adventurerHealth = adventurer.health;
  battleEntity.beast = getBeastName(beastBattleDetails.id);
  battleEntity.beastHealth = adventurer.beastHealth;
  battleEntity.beastLevel = beastSpecs.level;
  battleEntity.special1 = beastSpecs.specials.special1;
  battleEntity.special2 = beastSpecs.specials.special2;
  battleEntity.special3 = beastSpecs.specials.special3;
  battleEntity.seed = getEntropy(beastBattleDetails.seed);
  battleEntity.attacker = "Adventurer";
  battleEntity.fled = false;
  battleEntity.damageDealt = beastBattleDetails.damage;
  battleEntity.criticalHit = beastBattleDetails.criticalHit;
  battleEntity.damageTaken = 0;
  battleEntity.xpEarnedAdventurer = 0;
  battleEntity.xpEarnedItems = 0;
  battleEntity.goldEarned = 0;
  battleEntity.txHash = event.transaction.hash;
  battleEntity.timestamp = event.block.timestamp;
  battleEntity.save();
}

export function handleAttackedByBeast(event: AttackedByBeastEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Update beast
  const beastBattleDetails = event.params.beastBattleDetails;
  const beastSpecs = beastBattleDetails.beastSpecs;
  const beastEntity = loadBeast(adventurerState.adventurerId, beastBattleDetails.seed);

  beastEntity.beastId = beastBattleDetails.id;
  beastEntity.beast = getBeastName(beastBattleDetails.id);
  beastEntity.seed = beastBattleDetails.seed;
  beastEntity.special1 = beastSpecs.specials.special1;
  beastEntity.special2 = beastSpecs.specials.special2;
  beastEntity.special3 = beastSpecs.specials.special3;
  beastEntity.health = adventurer.beastHealth;
  beastEntity.level = beastSpecs.level;
  beastEntity.tier = beastSpecs.tier;

  beastEntity.timestamp = event.block.timestamp;
  beastEntity.save();

  // Update battle
  const battleEntity = new Battle(adventurerId.toString() + "-" + event.transaction.hash.toHexString() + "-" + adventurer.battleActionCount.toString());
  battleEntity.adventurerId = adventurerState.adventurerId;
  battleEntity.adventurerHealth = adventurer.health;
  battleEntity.beast = getBeastName(beastBattleDetails.id);
  battleEntity.beastHealth = adventurer.beastHealth;
  battleEntity.beastLevel = beastSpecs.level;
  battleEntity.special1 = beastSpecs.specials.special1;
  battleEntity.special2 = beastSpecs.specials.special2;
  battleEntity.special3 = beastSpecs.specials.special3;
  battleEntity.seed = getEntropy(beastBattleDetails.seed);
  battleEntity.attacker = "Beast";
  battleEntity.fled = false;
  battleEntity.damageDealt = 0;
  battleEntity.criticalHit = beastBattleDetails.criticalHit;
  battleEntity.damageTaken = beastBattleDetails.damage;
  battleEntity.damageLocation = getHitLocation(beastBattleDetails.location);
  battleEntity.xpEarnedAdventurer = 0;
  battleEntity.xpEarnedItems = 0;
  battleEntity.goldEarned = 0;
  battleEntity.txHash = event.transaction.hash;
  battleEntity.timestamp = event.block.timestamp;
  battleEntity.save();
}

export function handleFleeFailed(event: FleeFailedEvent): void {
  const adventurerState = event.params.fleeEvent.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Create battle
  const fleeEvent = event.params.fleeEvent;
  const beastSpecs = fleeEvent.beastSpecs;
  const battleEntity = new Battle(adventurerId.toString() + "-" + event.transaction.hash.toHexString() + "-" + adventurer.battleActionCount.toString());
  battleEntity.adventurerId = adventurerState.adventurerId;
  battleEntity.adventurerHealth = adventurer.health;
  battleEntity.beast = getBeastName(fleeEvent.id);
  battleEntity.beastHealth = adventurer.beastHealth;
  battleEntity.beastLevel = beastSpecs.level;
  battleEntity.special1 = beastSpecs.specials.special1;
  battleEntity.special2 = beastSpecs.specials.special2;
  battleEntity.special3 = beastSpecs.specials.special3;
  battleEntity.seed = getEntropy(fleeEvent.seed);
  battleEntity.attacker = "Adventurer";
  battleEntity.fled = false;
  battleEntity.damageDealt = 0
  battleEntity.criticalHit = false;
  battleEntity.damageTaken = 0;
  battleEntity.xpEarnedAdventurer = 0;
  battleEntity.xpEarnedItems = 0;
  battleEntity.goldEarned = 0;
  battleEntity.txHash = event.transaction.hash;
  battleEntity.timestamp = event.block.timestamp;
  battleEntity.save();
}

export function handleFleeSucceeded(event: FleeSucceededEvent): void {
  const adventurerState = event.params.fleeEvent.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Create battle
  const fleeEvent = event.params.fleeEvent;
  const beastSpecs = fleeEvent.beastSpecs;
  const battleEntity = new Battle(adventurerId.toString() + "-" + event.transaction.hash.toHexString() + "-" + adventurer.battleActionCount.toString());
  battleEntity.adventurerId = adventurerState.adventurerId;
  battleEntity.adventurerHealth = adventurer.health;
  battleEntity.beast = getBeastName(fleeEvent.id);
  battleEntity.beastHealth = adventurer.beastHealth;
  battleEntity.beastLevel = beastSpecs.level;
  battleEntity.special1 = beastSpecs.specials.special1;
  battleEntity.special2 = beastSpecs.specials.special2;
  battleEntity.special3 = beastSpecs.specials.special3;
  battleEntity.seed = getEntropy(fleeEvent.seed);
  battleEntity.attacker = "Adventurer";
  battleEntity.fled = true;
  battleEntity.damageDealt = 0;
  battleEntity.criticalHit = false;
  battleEntity.damageTaken = 0;
  battleEntity.xpEarnedAdventurer = 0;
  battleEntity.xpEarnedItems = 0;
  battleEntity.goldEarned = 0;
  battleEntity.txHash = event.transaction.hash;
  battleEntity.timestamp = event.block.timestamp;
  battleEntity.save();
}

export function handleItemsLeveledUp(event: ItemsLeveledUpEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // TODO: Update items here...
}

export function handleReceivedLevelSeed(event: ReceivedLevelSeedEvent): void {
  const adventurerEntity = loadAdventurer(event.params.adventurerId.toString());
  adventurerEntity.entropy = Bytes.fromByteArray(Bytes.fromBigInt(event.params.seed));
  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();
}

export function handleRequestedItemSpecialsSeed(
  event: RequestedItemSpecialsSeedEvent
): void {}

export function handleRequestedLevelSeed(event: RequestedLevelSeedEvent): void {
  const adventurerEntity = loadAdventurer(event.params.adventurerId.toString());
  adventurerEntity.entropy = Bytes.fromByteArray(Bytes.fromBigInt(event.params.seed));
  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();
}

export function handleSlayedBeast(event: SlayedBeastEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Update beast
  const beastId = event.params.id;
  const beastSeed = event.params.seed;
  const beastSpecs = event.params.beastSpecs;
  const beastEntity = loadBeast(adventurerState.adventurerId, beastSeed);

  beastEntity.beastId = beastId;
  beastEntity.beast = getBeastName(beastId);
  beastEntity.seed = beastSeed;
  beastEntity.special1 = beastSpecs.specials.special1;
  beastEntity.special2 = beastSpecs.specials.special2;
  beastEntity.special3 = beastSpecs.specials.special3;
  beastEntity.health = adventurer.beastHealth;
  beastEntity.level = beastSpecs.level;
  beastEntity.tier = beastSpecs.tier;
  beastEntity.slainOnTime = event.block.timestamp;

  beastEntity.timestamp = event.block.timestamp;
  beastEntity.save();

  // Update battle
  const battleEntity = new Battle(adventurerId.toString() + "-" + event.transaction.hash.toHexString() + "-" + adventurer.battleActionCount.toString());
  battleEntity.adventurerId = adventurerState.adventurerId;
  battleEntity.adventurerHealth = adventurer.health;
  battleEntity.beast = getBeastName(beastId);
  battleEntity.beastHealth = adventurer.beastHealth;
  battleEntity.beastLevel = beastSpecs.level;
  battleEntity.special1 = beastSpecs.specials.special1;
  battleEntity.special2 = beastSpecs.specials.special2;
  battleEntity.special3 = beastSpecs.specials.special3;
  battleEntity.seed = getEntropy(beastSeed);
  battleEntity.attacker = "Adventurer";
  battleEntity.fled = false;
  battleEntity.damageDealt = event.params.damageDealt;
  battleEntity.criticalHit = event.params.criticalHit;
  battleEntity.damageTaken = 0;
  battleEntity.xpEarnedAdventurer = event.params.xpEarnedAdventurer;
  battleEntity.xpEarnedItems = event.params.xpEarnedItems;
  battleEntity.goldEarned = event.params.goldEarned;
  battleEntity.txHash = event.transaction.hash;
  battleEntity.timestamp = event.block.timestamp;
  battleEntity.save();
}

export function handleUpgradesAvailable(event: UpgradesAvailableEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // TODO: Update items here...
}

export function handleAmbushedByBeast(event: AmbushedByBeastEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Update beast
  const beastBattleDetails = event.params.beastBattleDetails;
  const beastSpecs = beastBattleDetails.beastSpecs;
  const beastEntityId = getBeastEntityId(adventurerState.adventurerId, beastBattleDetails.seed);
  const beastEntity = new Beast(beastEntityId);

  beastEntity.adventurerId = adventurerState.adventurerId;
  beastEntity.beastId = beastBattleDetails.id;
  beastEntity.beast = getBeastName(beastBattleDetails.id);
  beastEntity.seed = beastBattleDetails.seed;
  beastEntity.special1 = beastSpecs.specials.special1;
  beastEntity.special2 = beastSpecs.specials.special2;
  beastEntity.special3 = beastSpecs.specials.special3;
  beastEntity.health = adventurer.beastHealth;
  beastEntity.level = beastSpecs.level;
  beastEntity.tier = beastSpecs.tier;
  beastEntity.createdTime = event.block.timestamp;

  beastEntity.timestamp = event.block.timestamp;
  beastEntity.save();

  // Create discovery
  const discoveryId = "beast-" + adventurerState.adventurerId.toString() + "-" + event.params.beastBattleDetails.seed.toString();
  const discoveryEntity = new Discovery(discoveryId);
  discoveryEntity.adventurerId = adventurerState.adventurerId;
  discoveryEntity.adventurerHealth = adventurer.health;
  discoveryEntity.discoveryType = "Beast";
  discoveryEntity.outputAmount = 0;
  discoveryEntity.dodgedObstacle = false;
  discoveryEntity.damageTaken = beastBattleDetails.damage;
  discoveryEntity.damageLocation = getHitLocation(beastBattleDetails.location);
  discoveryEntity.entity = getBeastName(beastBattleDetails.id);
  discoveryEntity.entityLevel = beastSpecs.level;
  discoveryEntity.entityHealth = adventurer.health;
  discoveryEntity.special1 = beastSpecs.specials.special1;
  discoveryEntity.special2 = beastSpecs.specials.special2;
  discoveryEntity.special3 = beastSpecs.specials.special3;
  discoveryEntity.ambushed = true;
  discoveryEntity.seed = getEntropy(beastBattleDetails.seed);
  discoveryEntity.txHash = event.transaction.hash;
  discoveryEntity.timestamp = event.block.timestamp;
  discoveryEntity.save();
}

export function handleDiscoveredBeast(event: DiscoveredBeastEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Update beast
  const beastId = event.params.id;
  const beastSeed = event.params.seed;
  const beastSpecs = event.params.beastSpecs;
  const beastEntityId = getBeastEntityId(adventurerState.adventurerId, beastSeed);
  const beastEntity = new Beast(beastEntityId);

  beastEntity.adventurerId = adventurerState.adventurerId;
  beastEntity.beastId = beastId;
  beastEntity.beast = getBeastName(beastId);
  beastEntity.seed = beastSeed;
  beastEntity.special1 = beastSpecs.specials.special1;
  beastEntity.special2 = beastSpecs.specials.special2;
  beastEntity.special3 = beastSpecs.specials.special3;
  beastEntity.health = adventurer.beastHealth;
  beastEntity.level = beastSpecs.level;
  beastEntity.tier = beastSpecs.tier;
  beastEntity.createdTime = event.block.timestamp;

  beastEntity.timestamp = event.block.timestamp;
  beastEntity.save();

  // Create discovery
  const discoveryId = "beast-" + adventurerState.adventurerId.toString() + "-" + event.params.seed.toString();
  const discoveryEntity = new Discovery(discoveryId);
  discoveryEntity.adventurerId = adventurerState.adventurerId;
  discoveryEntity.adventurerHealth = adventurer.health;
  discoveryEntity.discoveryType = "Beast";
  discoveryEntity.outputAmount = 0;
  discoveryEntity.dodgedObstacle = false;
  discoveryEntity.damageTaken = 0;
  discoveryEntity.damageLocation = null;
  discoveryEntity.entity = getBeastName(beastId);
  discoveryEntity.entityLevel = beastSpecs.level;
  discoveryEntity.entityHealth = adventurer.health;
  discoveryEntity.special1 = beastSpecs.specials.special1;
  discoveryEntity.special2 = beastSpecs.specials.special2;
  discoveryEntity.special3 = beastSpecs.specials.special3;
  discoveryEntity.ambushed = false;
  discoveryEntity.seed = getEntropy(beastSeed);
  discoveryEntity.txHash = event.transaction.hash;
  discoveryEntity.timestamp = event.block.timestamp;
  discoveryEntity.save();
}

export function handleDiscoveredGold(event: DiscoveredGoldEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Create discovery
  const discoveryId = "gold-" + adventurerState.adventurerId.toString() + "-" + event.transaction.hash.toHexString();
  const discoveryEntity = new Discovery(discoveryId);
  discoveryEntity.adventurerId = adventurerState.adventurerId;
  discoveryEntity.adventurerHealth = adventurer.health;
  discoveryEntity.discoveryType = "Item";
  discoveryEntity.subDiscoveryType = "Gold";
  discoveryEntity.outputAmount = event.params.amount;
  discoveryEntity.dodgedObstacle = false;
  discoveryEntity.damageTaken = 0;
  discoveryEntity.ambushed = false;
  discoveryEntity.seed = Bytes.empty();
  discoveryEntity.txHash = event.transaction.hash;
  discoveryEntity.timestamp = event.block.timestamp;
  discoveryEntity.save();
}

export function handleDiscoveredHealth(event: DiscoveredHealthEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Create discovery
  const discoveryId = "health-" + adventurerState.adventurerId.toString() + "-" + event.transaction.hash.toHexString();
  const discoveryEntity = new Discovery(discoveryId);
  discoveryEntity.adventurerId = adventurerState.adventurerId;
  discoveryEntity.adventurerHealth = adventurer.health;
  discoveryEntity.discoveryType = "Item";
  discoveryEntity.subDiscoveryType = "Health";
  discoveryEntity.outputAmount = event.params.amount;
  discoveryEntity.dodgedObstacle = false;
  discoveryEntity.damageTaken = 0;
  discoveryEntity.ambushed = false;
  discoveryEntity.seed = Bytes.empty();
  discoveryEntity.txHash = event.transaction.hash;
  discoveryEntity.timestamp = event.block.timestamp;
  discoveryEntity.save();
}

export function handleDiscoveredLoot(event: DiscoveredLootEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Create discovery
  const discoveryId = "loot-" + adventurerState.adventurerId.toString() + "-" + event.transaction.hash.toHexString();
  const discoveryEntity = new Discovery(discoveryId);
  discoveryEntity.adventurerId = adventurerState.adventurerId;
  discoveryEntity.adventurerHealth = adventurer.health;
  discoveryEntity.discoveryType = "Item";
  discoveryEntity.subDiscoveryType = "Loot";
  discoveryEntity.outputAmount = event.params.itemId;
  discoveryEntity.dodgedObstacle = false;
  discoveryEntity.damageTaken = 0;
  discoveryEntity.ambushed = false;
  discoveryEntity.seed = Bytes.empty();
  discoveryEntity.txHash = event.transaction.hash;
  discoveryEntity.timestamp = event.block.timestamp;
  discoveryEntity.save();
}

export function handleDodgedObstacle(event: DodgedObstacleEvent): void {
  const adventurerState = event.params.obstacleEvent.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Create discovery
  const obstacleDetails = event.params.obstacleEvent.obstacleDetails;
  const discoveryId = "obstacle-" + adventurerState.adventurerId.toString() + "-" + obstacleDetails.id.toString();
  const discoveryEntity = new Discovery(discoveryId);
  discoveryEntity.adventurerId = adventurerState.adventurerId;
  discoveryEntity.adventurerHealth = adventurer.health;
  discoveryEntity.discoveryType = "Obstacle";
  discoveryEntity.outputAmount = 0;
  discoveryEntity.obstacle = getObstacleName(obstacleDetails.id);
  discoveryEntity.obstacleLevel = obstacleDetails.level;
  discoveryEntity.dodgedObstacle = true;
  discoveryEntity.damageTaken = obstacleDetails.damageTaken;
  discoveryEntity.damageLocation = getHitLocation(obstacleDetails.damageLocation);
  discoveryEntity.xpEarnedAdventurer = obstacleDetails.adventurerXpReward;
  discoveryEntity.xpEarnedItems = obstacleDetails.itemXpReward;
  discoveryEntity.ambushed = false;
  discoveryEntity.seed = Bytes.empty();
  discoveryEntity.txHash = event.transaction.hash;
  discoveryEntity.timestamp = event.block.timestamp;
  discoveryEntity.save();
}

export function handleEquipmentChanged(event: EquipmentChangedEvent): void {
  const adventurerState = event.params.adventurerStateWithBag.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // TODO: Update other things here...
}

export function handleHitByObstacle(event: HitByObstacleEvent): void {
  const adventurerState = event.params.obstacleEvent.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // Create discovery
  const obstacleDetails = event.params.obstacleEvent.obstacleDetails;
  const discoveryId = "obstacle-" + adventurerState.adventurerId.toString() + "-" + obstacleDetails.id.toString();
  const discoveryEntity = new Discovery(discoveryId);
  discoveryEntity.adventurerId = adventurerState.adventurerId;
  discoveryEntity.adventurerHealth = adventurer.health;
  discoveryEntity.discoveryType = "Obstacle";
  discoveryEntity.outputAmount = 0;
  discoveryEntity.obstacle = getObstacleName(obstacleDetails.id);
  discoveryEntity.obstacleLevel = obstacleDetails.level;
  discoveryEntity.dodgedObstacle = false;
  discoveryEntity.damageTaken = obstacleDetails.damageTaken;
  discoveryEntity.damageLocation = getHitLocation(obstacleDetails.damageLocation);
  discoveryEntity.xpEarnedAdventurer = obstacleDetails.adventurerXpReward;
  discoveryEntity.xpEarnedItems = obstacleDetails.itemXpReward;
  discoveryEntity.ambushed = false;
  discoveryEntity.seed = Bytes.empty();
  discoveryEntity.txHash = event.transaction.hash;
  discoveryEntity.timestamp = event.block.timestamp;
  discoveryEntity.save();
}

export function handleDroppedItems(event: DroppedItemsEvent): void {
  const adventurerState = event.params.adventurerStateWithBag.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // TODO: Update other things here...
}

export function handleNewHighScore(event: NewHighScore): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.save();

  // TODO: Update other things here...
}

export function handleAdventurerDied(event: AdventurerDied): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.save();

  const globalStats = loadGlobalStats();
  globalStats.countAliveAdventurers -= 1;
  globalStats.countDeadAdventurers += 1;
  globalStats.save();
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

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // TODO: Update other things here...
}

export function handleAdventurerUpgraded(event: AdventurerUpgradedEvent): void {
  const adventurerState = event.params.adventurerStateWithBag.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // TODO: Update other things here...
}

export function handlePurchasedItems(event: PurchasedItemsEvent): void {
  const adventurerState = event.params.adventurerStateWithBag.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // TODO: Update other things here...
}

export function handlePurchasedPotions(event: PurchasedPotionsEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerId = adventurerState.adventurerId.toString();
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  const adventurerEntity = loadAdventurer(adventurerId);
  adventurerEntity.entropy = getEntropy(adventurerState.levelSeed);
  adventurerEntity.owner = adventurerState.owner;
  adventurerEntity.health = adventurer.health;
  adventurerEntity.strength = stats.strength;
  adventurerEntity.dexterity = stats.dexterity;
  adventurerEntity.vitality = stats.vitality;
  adventurerEntity.intelligence = stats.intelligence;
  adventurerEntity.wisdom = stats.wisdom;
  adventurerEntity.charisma = stats.charisma;
  adventurerEntity.luck = stats.luck;
  adventurerEntity.xp = adventurer.xp;
  adventurerEntity.weapon = equipment.weapon.id;
  adventurerEntity.chest = equipment.chest.id;
  adventurerEntity.head = equipment.head.id;
  adventurerEntity.waist = equipment.waist.id;
  adventurerEntity.foot = equipment.foot.id;
  adventurerEntity.hand = equipment.hand.id;
  adventurerEntity.neck = equipment.neck.id;
  adventurerEntity.ring = equipment.ring.id;
  adventurerEntity.beastHealth = adventurer.beastHealth;
  adventurerEntity.statUpgrades = adventurer.statUpgradesAvailable;
  adventurerEntity.battleActionCount = adventurer.battleActionCount;
  adventurerEntity.gold = adventurer.gold;

  adventurerEntity.timestamp = event.block.timestamp;
  adventurerEntity.save();

  // TODO: Update other things here...
}