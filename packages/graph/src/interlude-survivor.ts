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
import { AdventurerState} from "../generated/schema"

import { log } from '@graphprotocol/graph-ts';

export function handleRewardDistribution(
  event: RewardDistributionEvent
): void {
  // TODO: Implement this one...
}

export function handleSetAdventurerObituary(
  event: SetAdventurerObituaryEvent
): void {
  let entity = new AdventurerState(event.params.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleUpdatedAdventurerName(
  event: UpdatedAdventurerNameEvent
): void {
  let entity = new AdventurerState(event.params.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleAdventurerLeveledUp(
  event: AdventurerLeveledUpEvent
): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleAttackedBeast(event: AttackedBeastEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleAttackedByBeast(event: AttackedByBeastEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleFleeFailed(event: FleeFailedEvent): void {
  let entity = new AdventurerState(event.params.fleeEvent.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleFleeSucceeded(event: FleeSucceededEvent): void {
  let entity = new AdventurerState(event.params.fleeEvent.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleItemsLeveledUp(event: ItemsLeveledUpEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleReceivedLevelSeed(event: ReceivedLevelSeedEvent): void {
  let entity = new AdventurerState(event.params.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleRequestedItemSpecialsSeed(
  event: RequestedItemSpecialsSeedEvent
): void {
  let entity = new AdventurerState(event.params.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleRequestedLevelSeed(event: RequestedLevelSeedEvent): void {
  let entity = new AdventurerState(event.params.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleSlayedBeast(event: SlayedBeastEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleUpgradesAvailable(event: UpgradesAvailableEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleAmbushedByBeast(event: AmbushedByBeastEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleDiscoveredBeast(event: DiscoveredBeastEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleDiscoveredGold(event: DiscoveredGoldEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleDiscoveredHealth(event: DiscoveredHealthEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleDiscoveredLoot(event: DiscoveredLootEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleDodgedObstacle(event: DodgedObstacleEvent): void {
  let entity = new AdventurerState(event.params.obstacleEvent.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleEquipmentChanged(event: EquipmentChangedEvent): void {
  let entity = new AdventurerState(event.params.adventurerStateWithBag.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleHitByObstacle(event: HitByObstacleEvent): void {
  let entity = new AdventurerState(event.params.obstacleEvent.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleStartGame(event: StartGameEvent): void {
  log.info("StartGameEvent!!!: {}", [event.params.adventurerState.adventurerId.toString()]);
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  // entity.save();
}

export function handleDroppedItems(event: DroppedItemsEvent): void {
  let entity = new AdventurerState(event.params.adventurerStateWithBag.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

// TODO: To be updated
export function handleNewHighScore(): void {}

export function handleAdventurerDied(): void {}

export function handleReceivedItemSpecialsSeed(): void {}

export function handleEquippedItems(event: EquippedItemsEvent): void {
  let entity = new AdventurerState(event.params.adventurerStateWithBag.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handleAdventurerUpgraded(event: AdventurerUpgradedEvent): void {
  let entity = new AdventurerState(event.params.adventurerStateWithBag.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handlePurchasedItems(event: PurchasedItemsEvent): void {
  let entity = new AdventurerState(event.params.adventurerStateWithBag.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}

export function handlePurchasedPotions(event: PurchasedPotionsEvent): void {
  let entity = new AdventurerState(event.params.adventurerState.adventurerId.toString());
  // TODO: Implement this one...
  entity.save();
}