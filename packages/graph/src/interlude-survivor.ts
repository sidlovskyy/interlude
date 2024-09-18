import { Bytes, log } from '@graphprotocol/graph-ts';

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
  PurchasedPotions as PurchasedPotionsEvent,
} from "../generated/InterludeSurvivor/InterludeSurvivor"

import { Adventurer } from "../generated/schema"
import { AdventurerMetadata, AdventurerState } from './interfaces';

function updateAdventurerFromState(entity: Adventurer, adventurerState: AdventurerState): void {
  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  entity.entropy = Bytes.fromByteArray(Bytes.fromBigInt(adventurerState.levelSeed));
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
}

function updateAdventurerFromMetadata(entity: Adventurer, adventurerMeta: AdventurerMetadata): void {
  entity.birthDate = adventurerMeta.birthDate;
  entity.deathDate = adventurerMeta.deathDate;
  entity.entropy = Bytes.fromByteArray(Bytes.fromBigInt(adventurerMeta.levelSeed));
}

function loadAdventurer(adventurerId: string): Adventurer {
  let entity = Adventurer.load(adventurerId);
  if (!entity) {
    throw new Error("Adventurer not found: " + adventurerId);
  }
  return entity;
}

export function handleStartGame(event: StartGameEvent): void {
  const adventurerState = event.params.adventurerState;
  const adventurerMeta = event.params.adventurerMeta;
  const adventurerId = event.params.adventurerState.adventurerId.toString();
  log.info("Starting new game. Adventurer ID: {}", [adventurerId]);

  const entity = new Adventurer(adventurerId);
  entity.name = event.params.adventurerName;
  entity.level = 1;

  const adventurer = adventurerState.adventurer;
  const stats = adventurer.stats;
  const equipment = adventurer.equipment;

  entity.entropy = Bytes.fromByteArray(Bytes.fromBigInt(adventurerState.levelSeed));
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
  entity.entropy = Bytes.fromByteArray(Bytes.fromBigInt(adventurerMeta.levelSeed));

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
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  entity.level = event.params.newLevel;
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleAttackedBeast(event: AttackedBeastEvent): void {
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update beasts here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleAttackedByBeast(event: AttackedByBeastEvent): void {
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update beasts here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleFleeFailed(event: FleeFailedEvent): void {
  const entity = loadAdventurer(event.params.fleeEvent.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.fleeEvent.adventurerState);
  // TODO: Update beasts here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleFleeSucceeded(event: FleeSucceededEvent): void {
  const entity = loadAdventurer(event.params.fleeEvent.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.fleeEvent.adventurerState);
  // TODO: Update beasts here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleItemsLeveledUp(event: ItemsLeveledUpEvent): void {
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update items here...
  entity.timestamp = event.block.timestamp;
  entity.save();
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
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update beasts and battles here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleUpgradesAvailable(event: UpgradesAvailableEvent): void {
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update items here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleAmbushedByBeast(event: AmbushedByBeastEvent): void {
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update beasts here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleDiscoveredBeast(event: DiscoveredBeastEvent): void {
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleDiscoveredGold(event: DiscoveredGoldEvent): void {
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleDiscoveredHealth(event: DiscoveredHealthEvent): void {
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleDiscoveredLoot(event: DiscoveredLootEvent): void {
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleDodgedObstacle(event: DodgedObstacleEvent): void {
  const entity = loadAdventurer(event.params.obstacleEvent.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.obstacleEvent.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleEquipmentChanged(event: EquipmentChangedEvent): void {
  const entity = loadAdventurer(event.params.adventurerStateWithBag.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerStateWithBag.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleHitByObstacle(event: HitByObstacleEvent): void {
  const entity = loadAdventurer(event.params.obstacleEvent.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.obstacleEvent.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleDroppedItems(event: DroppedItemsEvent): void {
  const entity = loadAdventurer(event.params.adventurerStateWithBag.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerStateWithBag.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

// TODO: To be updated
export function handleNewHighScore(): void {}

export function handleAdventurerDied(): void {}

export function handleReceivedItemSpecialsSeed(): void {}

export function handleEquippedItems(event: EquippedItemsEvent): void {
  const entity = loadAdventurer(event.params.adventurerStateWithBag.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerStateWithBag.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handleAdventurerUpgraded(event: AdventurerUpgradedEvent): void {
  const entity = loadAdventurer(event.params.adventurerStateWithBag.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerStateWithBag.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handlePurchasedItems(event: PurchasedItemsEvent): void {
  const entity = loadAdventurer(event.params.adventurerStateWithBag.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerStateWithBag.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}

export function handlePurchasedPotions(event: PurchasedPotionsEvent): void {
  const entity = loadAdventurer(event.params.adventurerState.adventurerId.toString());
  //  updateAdventurerFromState(entity, event.params.adventurerState);
  // TODO: Update other things here...
  entity.timestamp = event.block.timestamp;
  entity.save();
}