import { newMockEvent } from "matchstick-as"
import { ethereum, BigInt, Address, Bytes } from "@graphprotocol/graph-ts"
import {
  PriceChangeEvent,
  SetAdventurerObituary,
  UpdatedAdventurerName,
  AdventurerLeveledUp,
  AttackedBeast,
  AttackedByBeast,
  FleeFailed,
  FleeSucceeded,
  ItemsLeveledUp,
  ReceivedLevelSeed,
  RequestedItemSpecialsSeed,
  RequestedLevelSeed,
  SlayedBeast,
  UpgradesAvailable,
  AdventurerLeveledUp1,
  AmbushedByBeast,
  DiscoveredBeast,
  DiscoveredGold,
  DiscoveredHealth,
  DiscoveredLoot,
  DodgedObstacle,
  EquipmentChanged,
  HitByObstacle,
  ItemsLeveledUp1,
  ReceivedLevelSeed1,
  RequestedItemSpecialsSeed1,
  RequestedLevelSeed1,
  UpgradesAvailable1,
  AmbushedByBeast1,
  RewardDistribution,
  StartGame,
  AttackedByBeast1,
  DroppedItems,
  EquippedItems,
  ReceivedLevelSeed2,
  UpgradesAvailable2,
  AdventurerUpgraded,
  EquippedItems1,
  PurchasedItems,
  PurchasedPotions,
  DiamondCut,
  OwnershipTransferred,
  OwnershipTransferred1
} from "../generated/InterludeSurvivor/InterludeSurvivor"

export function createPriceChangeEventEvent(
  previousPrice: BigInt,
  newPrice: BigInt,
  lordsPrice: BigInt,
  changer: Address
): PriceChangeEvent {
  let priceChangeEventEvent = changetype<PriceChangeEvent>(newMockEvent())

  priceChangeEventEvent.parameters = new Array()

  priceChangeEventEvent.parameters.push(
    new ethereum.EventParam(
      "previousPrice",
      ethereum.Value.fromUnsignedBigInt(previousPrice)
    )
  )
  priceChangeEventEvent.parameters.push(
    new ethereum.EventParam(
      "newPrice",
      ethereum.Value.fromUnsignedBigInt(newPrice)
    )
  )
  priceChangeEventEvent.parameters.push(
    new ethereum.EventParam(
      "lordsPrice",
      ethereum.Value.fromUnsignedBigInt(lordsPrice)
    )
  )
  priceChangeEventEvent.parameters.push(
    new ethereum.EventParam("changer", ethereum.Value.fromAddress(changer))
  )

  return priceChangeEventEvent
}

export function createSetAdventurerObituaryEvent(
  adventurerId: BigInt,
  obituary: string
): SetAdventurerObituary {
  let setAdventurerObituaryEvent = changetype<SetAdventurerObituary>(
    newMockEvent()
  )

  setAdventurerObituaryEvent.parameters = new Array()

  setAdventurerObituaryEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerId",
      ethereum.Value.fromUnsignedBigInt(adventurerId)
    )
  )
  setAdventurerObituaryEvent.parameters.push(
    new ethereum.EventParam("obituary", ethereum.Value.fromString(obituary))
  )

  return setAdventurerObituaryEvent
}

export function createUpdatedAdventurerNameEvent(
  adventurerId: BigInt,
  name: string
): UpdatedAdventurerName {
  let updatedAdventurerNameEvent = changetype<UpdatedAdventurerName>(
    newMockEvent()
  )

  updatedAdventurerNameEvent.parameters = new Array()

  updatedAdventurerNameEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerId",
      ethereum.Value.fromUnsignedBigInt(adventurerId)
    )
  )
  updatedAdventurerNameEvent.parameters.push(
    new ethereum.EventParam("name", ethereum.Value.fromString(name))
  )

  return updatedAdventurerNameEvent
}

export function createAdventurerLeveledUpEvent(
  adventurerState: ethereum.Tuple,
  previousLevel: i32,
  newLevel: i32
): AdventurerLeveledUp {
  let adventurerLeveledUpEvent = changetype<AdventurerLeveledUp>(newMockEvent())

  adventurerLeveledUpEvent.parameters = new Array()

  adventurerLeveledUpEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  adventurerLeveledUpEvent.parameters.push(
    new ethereum.EventParam(
      "previousLevel",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(previousLevel))
    )
  )
  adventurerLeveledUpEvent.parameters.push(
    new ethereum.EventParam(
      "newLevel",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(newLevel))
    )
  )

  return adventurerLeveledUpEvent
}

export function createAttackedBeastEvent(
  adventurerState: ethereum.Tuple,
  beastBattleDetails: ethereum.Tuple
): AttackedBeast {
  let attackedBeastEvent = changetype<AttackedBeast>(newMockEvent())

  attackedBeastEvent.parameters = new Array()

  attackedBeastEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  attackedBeastEvent.parameters.push(
    new ethereum.EventParam(
      "beastBattleDetails",
      ethereum.Value.fromTuple(beastBattleDetails)
    )
  )

  return attackedBeastEvent
}

export function createAttackedByBeastEvent(
  adventurerState: ethereum.Tuple,
  beastBattleDetails: ethereum.Tuple
): AttackedByBeast {
  let attackedByBeastEvent = changetype<AttackedByBeast>(newMockEvent())

  attackedByBeastEvent.parameters = new Array()

  attackedByBeastEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  attackedByBeastEvent.parameters.push(
    new ethereum.EventParam(
      "beastBattleDetails",
      ethereum.Value.fromTuple(beastBattleDetails)
    )
  )

  return attackedByBeastEvent
}

export function createFleeFailedEvent(fleeEvent: ethereum.Tuple): FleeFailed {
  let fleeFailedEvent = changetype<FleeFailed>(newMockEvent())

  fleeFailedEvent.parameters = new Array()

  fleeFailedEvent.parameters.push(
    new ethereum.EventParam("fleeEvent", ethereum.Value.fromTuple(fleeEvent))
  )

  return fleeFailedEvent
}

export function createFleeSucceededEvent(
  fleeEvent: ethereum.Tuple
): FleeSucceeded {
  let fleeSucceededEvent = changetype<FleeSucceeded>(newMockEvent())

  fleeSucceededEvent.parameters = new Array()

  fleeSucceededEvent.parameters.push(
    new ethereum.EventParam("fleeEvent", ethereum.Value.fromTuple(fleeEvent))
  )

  return fleeSucceededEvent
}

export function createItemsLeveledUpEvent(
  adventurerState: ethereum.Tuple,
  items: Array<ethereum.Tuple>
): ItemsLeveledUp {
  let itemsLeveledUpEvent = changetype<ItemsLeveledUp>(newMockEvent())

  itemsLeveledUpEvent.parameters = new Array()

  itemsLeveledUpEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  itemsLeveledUpEvent.parameters.push(
    new ethereum.EventParam("items", ethereum.Value.fromTupleArray(items))
  )

  return itemsLeveledUpEvent
}

export function createReceivedLevelSeedEvent(
  adventurerId: BigInt,
  vrfAddress: Address,
  seed: BigInt,
  requestId: BigInt
): ReceivedLevelSeed {
  let receivedLevelSeedEvent = changetype<ReceivedLevelSeed>(newMockEvent())

  receivedLevelSeedEvent.parameters = new Array()

  receivedLevelSeedEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerId",
      ethereum.Value.fromUnsignedBigInt(adventurerId)
    )
  )
  receivedLevelSeedEvent.parameters.push(
    new ethereum.EventParam(
      "vrfAddress",
      ethereum.Value.fromAddress(vrfAddress)
    )
  )
  receivedLevelSeedEvent.parameters.push(
    new ethereum.EventParam("seed", ethereum.Value.fromUnsignedBigInt(seed))
  )
  receivedLevelSeedEvent.parameters.push(
    new ethereum.EventParam(
      "requestId",
      ethereum.Value.fromUnsignedBigInt(requestId)
    )
  )

  return receivedLevelSeedEvent
}

export function createRequestedItemSpecialsSeedEvent(
  adventurerId: BigInt,
  vrfAddress: Address
): RequestedItemSpecialsSeed {
  let requestedItemSpecialsSeedEvent = changetype<RequestedItemSpecialsSeed>(
    newMockEvent()
  )

  requestedItemSpecialsSeedEvent.parameters = new Array()

  requestedItemSpecialsSeedEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerId",
      ethereum.Value.fromUnsignedBigInt(adventurerId)
    )
  )
  requestedItemSpecialsSeedEvent.parameters.push(
    new ethereum.EventParam(
      "vrfAddress",
      ethereum.Value.fromAddress(vrfAddress)
    )
  )

  return requestedItemSpecialsSeedEvent
}

export function createRequestedLevelSeedEvent(
  adventurerId: BigInt,
  vrfAddress: Address,
  seed: BigInt
): RequestedLevelSeed {
  let requestedLevelSeedEvent = changetype<RequestedLevelSeed>(newMockEvent())

  requestedLevelSeedEvent.parameters = new Array()

  requestedLevelSeedEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerId",
      ethereum.Value.fromUnsignedBigInt(adventurerId)
    )
  )
  requestedLevelSeedEvent.parameters.push(
    new ethereum.EventParam(
      "vrfAddress",
      ethereum.Value.fromAddress(vrfAddress)
    )
  )
  requestedLevelSeedEvent.parameters.push(
    new ethereum.EventParam("seed", ethereum.Value.fromUnsignedBigInt(seed))
  )

  return requestedLevelSeedEvent
}

export function createSlayedBeastEvent(
  adventurerState: ethereum.Tuple,
  seed: BigInt,
  id: i32,
  beastSpecs: ethereum.Tuple,
  damageDealt: i32,
  criticalHit: boolean,
  xpEarnedAdventurer: i32,
  xpEarnedItems: i32,
  goldEarned: i32
): SlayedBeast {
  let slayedBeastEvent = changetype<SlayedBeast>(newMockEvent())

  slayedBeastEvent.parameters = new Array()

  slayedBeastEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  slayedBeastEvent.parameters.push(
    new ethereum.EventParam("seed", ethereum.Value.fromUnsignedBigInt(seed))
  )
  slayedBeastEvent.parameters.push(
    new ethereum.EventParam(
      "id",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(id))
    )
  )
  slayedBeastEvent.parameters.push(
    new ethereum.EventParam("beastSpecs", ethereum.Value.fromTuple(beastSpecs))
  )
  slayedBeastEvent.parameters.push(
    new ethereum.EventParam(
      "damageDealt",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(damageDealt))
    )
  )
  slayedBeastEvent.parameters.push(
    new ethereum.EventParam(
      "criticalHit",
      ethereum.Value.fromBoolean(criticalHit)
    )
  )
  slayedBeastEvent.parameters.push(
    new ethereum.EventParam(
      "xpEarnedAdventurer",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(xpEarnedAdventurer))
    )
  )
  slayedBeastEvent.parameters.push(
    new ethereum.EventParam(
      "xpEarnedItems",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(xpEarnedItems))
    )
  )
  slayedBeastEvent.parameters.push(
    new ethereum.EventParam(
      "goldEarned",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(goldEarned))
    )
  )

  return slayedBeastEvent
}

export function createUpgradesAvailableEvent(
  adventurerState: ethereum.Tuple,
  items: Array<i32>
): UpgradesAvailable {
  let upgradesAvailableEvent = changetype<UpgradesAvailable>(newMockEvent())

  upgradesAvailableEvent.parameters = new Array()

  upgradesAvailableEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  upgradesAvailableEvent.parameters.push(
    new ethereum.EventParam("items", ethereum.Value.fromI32Array(items))
  )

  return upgradesAvailableEvent
}

export function createAdventurerLeveledUp1Event(
  adventurerState: ethereum.Tuple,
  previousLevel: i32,
  newLevel: i32
): AdventurerLeveledUp1 {
  let adventurerLeveledUp1Event = changetype<AdventurerLeveledUp1>(
    newMockEvent()
  )

  adventurerLeveledUp1Event.parameters = new Array()

  adventurerLeveledUp1Event.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  adventurerLeveledUp1Event.parameters.push(
    new ethereum.EventParam(
      "previousLevel",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(previousLevel))
    )
  )
  adventurerLeveledUp1Event.parameters.push(
    new ethereum.EventParam(
      "newLevel",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(newLevel))
    )
  )

  return adventurerLeveledUp1Event
}

export function createAmbushedByBeastEvent(
  adventurerState: ethereum.Tuple,
  beastBattleDetails: ethereum.Tuple
): AmbushedByBeast {
  let ambushedByBeastEvent = changetype<AmbushedByBeast>(newMockEvent())

  ambushedByBeastEvent.parameters = new Array()

  ambushedByBeastEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  ambushedByBeastEvent.parameters.push(
    new ethereum.EventParam(
      "beastBattleDetails",
      ethereum.Value.fromTuple(beastBattleDetails)
    )
  )

  return ambushedByBeastEvent
}

export function createDiscoveredBeastEvent(
  adventurerState: ethereum.Tuple,
  seed: BigInt,
  id: i32,
  beastSpecs: ethereum.Tuple
): DiscoveredBeast {
  let discoveredBeastEvent = changetype<DiscoveredBeast>(newMockEvent())

  discoveredBeastEvent.parameters = new Array()

  discoveredBeastEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  discoveredBeastEvent.parameters.push(
    new ethereum.EventParam("seed", ethereum.Value.fromUnsignedBigInt(seed))
  )
  discoveredBeastEvent.parameters.push(
    new ethereum.EventParam(
      "id",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(id))
    )
  )
  discoveredBeastEvent.parameters.push(
    new ethereum.EventParam("beastSpecs", ethereum.Value.fromTuple(beastSpecs))
  )

  return discoveredBeastEvent
}

export function createDiscoveredGoldEvent(
  adventurerState: ethereum.Tuple,
  amount: i32
): DiscoveredGold {
  let discoveredGoldEvent = changetype<DiscoveredGold>(newMockEvent())

  discoveredGoldEvent.parameters = new Array()

  discoveredGoldEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  discoveredGoldEvent.parameters.push(
    new ethereum.EventParam(
      "amount",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(amount))
    )
  )

  return discoveredGoldEvent
}

export function createDiscoveredHealthEvent(
  adventurerState: ethereum.Tuple,
  amount: i32
): DiscoveredHealth {
  let discoveredHealthEvent = changetype<DiscoveredHealth>(newMockEvent())

  discoveredHealthEvent.parameters = new Array()

  discoveredHealthEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  discoveredHealthEvent.parameters.push(
    new ethereum.EventParam(
      "amount",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(amount))
    )
  )

  return discoveredHealthEvent
}

export function createDiscoveredLootEvent(
  adventurerState: ethereum.Tuple,
  itemId: i32
): DiscoveredLoot {
  let discoveredLootEvent = changetype<DiscoveredLoot>(newMockEvent())

  discoveredLootEvent.parameters = new Array()

  discoveredLootEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  discoveredLootEvent.parameters.push(
    new ethereum.EventParam(
      "itemId",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(itemId))
    )
  )

  return discoveredLootEvent
}

export function createDodgedObstacleEvent(
  obstacleEvent: ethereum.Tuple
): DodgedObstacle {
  let dodgedObstacleEvent = changetype<DodgedObstacle>(newMockEvent())

  dodgedObstacleEvent.parameters = new Array()

  dodgedObstacleEvent.parameters.push(
    new ethereum.EventParam(
      "obstacleEvent",
      ethereum.Value.fromTuple(obstacleEvent)
    )
  )

  return dodgedObstacleEvent
}

export function createEquipmentChangedEvent(
  adventurerStateWithBag: ethereum.Tuple,
  equippedItems: Array<i32>,
  baggedItems: Array<i32>,
  droppedItems: Array<i32>
): EquipmentChanged {
  let equipmentChangedEvent = changetype<EquipmentChanged>(newMockEvent())

  equipmentChangedEvent.parameters = new Array()

  equipmentChangedEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerStateWithBag",
      ethereum.Value.fromTuple(adventurerStateWithBag)
    )
  )
  equipmentChangedEvent.parameters.push(
    new ethereum.EventParam(
      "equippedItems",
      ethereum.Value.fromI32Array(equippedItems)
    )
  )
  equipmentChangedEvent.parameters.push(
    new ethereum.EventParam(
      "baggedItems",
      ethereum.Value.fromI32Array(baggedItems)
    )
  )
  equipmentChangedEvent.parameters.push(
    new ethereum.EventParam(
      "droppedItems",
      ethereum.Value.fromI32Array(droppedItems)
    )
  )

  return equipmentChangedEvent
}

export function createHitByObstacleEvent(
  obstacleEvent: ethereum.Tuple
): HitByObstacle {
  let hitByObstacleEvent = changetype<HitByObstacle>(newMockEvent())

  hitByObstacleEvent.parameters = new Array()

  hitByObstacleEvent.parameters.push(
    new ethereum.EventParam(
      "obstacleEvent",
      ethereum.Value.fromTuple(obstacleEvent)
    )
  )

  return hitByObstacleEvent
}

export function createItemsLeveledUp1Event(
  adventurerState: ethereum.Tuple,
  items: Array<ethereum.Tuple>
): ItemsLeveledUp1 {
  let itemsLeveledUp1Event = changetype<ItemsLeveledUp1>(newMockEvent())

  itemsLeveledUp1Event.parameters = new Array()

  itemsLeveledUp1Event.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  itemsLeveledUp1Event.parameters.push(
    new ethereum.EventParam("items", ethereum.Value.fromTupleArray(items))
  )

  return itemsLeveledUp1Event
}

export function createReceivedLevelSeed1Event(
  adventurerId: BigInt,
  vrfAddress: Address,
  seed: BigInt,
  requestId: BigInt
): ReceivedLevelSeed1 {
  let receivedLevelSeed1Event = changetype<ReceivedLevelSeed1>(newMockEvent())

  receivedLevelSeed1Event.parameters = new Array()

  receivedLevelSeed1Event.parameters.push(
    new ethereum.EventParam(
      "adventurerId",
      ethereum.Value.fromUnsignedBigInt(adventurerId)
    )
  )
  receivedLevelSeed1Event.parameters.push(
    new ethereum.EventParam(
      "vrfAddress",
      ethereum.Value.fromAddress(vrfAddress)
    )
  )
  receivedLevelSeed1Event.parameters.push(
    new ethereum.EventParam("seed", ethereum.Value.fromUnsignedBigInt(seed))
  )
  receivedLevelSeed1Event.parameters.push(
    new ethereum.EventParam(
      "requestId",
      ethereum.Value.fromUnsignedBigInt(requestId)
    )
  )

  return receivedLevelSeed1Event
}

export function createRequestedItemSpecialsSeed1Event(
  adventurerId: BigInt,
  vrfAddress: Address
): RequestedItemSpecialsSeed1 {
  let requestedItemSpecialsSeed1Event = changetype<RequestedItemSpecialsSeed1>(
    newMockEvent()
  )

  requestedItemSpecialsSeed1Event.parameters = new Array()

  requestedItemSpecialsSeed1Event.parameters.push(
    new ethereum.EventParam(
      "adventurerId",
      ethereum.Value.fromUnsignedBigInt(adventurerId)
    )
  )
  requestedItemSpecialsSeed1Event.parameters.push(
    new ethereum.EventParam(
      "vrfAddress",
      ethereum.Value.fromAddress(vrfAddress)
    )
  )

  return requestedItemSpecialsSeed1Event
}

export function createRequestedLevelSeed1Event(
  adventurerId: BigInt,
  vrfAddress: Address,
  seed: BigInt
): RequestedLevelSeed1 {
  let requestedLevelSeed1Event = changetype<RequestedLevelSeed1>(newMockEvent())

  requestedLevelSeed1Event.parameters = new Array()

  requestedLevelSeed1Event.parameters.push(
    new ethereum.EventParam(
      "adventurerId",
      ethereum.Value.fromUnsignedBigInt(adventurerId)
    )
  )
  requestedLevelSeed1Event.parameters.push(
    new ethereum.EventParam(
      "vrfAddress",
      ethereum.Value.fromAddress(vrfAddress)
    )
  )
  requestedLevelSeed1Event.parameters.push(
    new ethereum.EventParam("seed", ethereum.Value.fromUnsignedBigInt(seed))
  )

  return requestedLevelSeed1Event
}

export function createUpgradesAvailable1Event(
  adventurerState: ethereum.Tuple,
  items: Array<i32>
): UpgradesAvailable1 {
  let upgradesAvailable1Event = changetype<UpgradesAvailable1>(newMockEvent())

  upgradesAvailable1Event.parameters = new Array()

  upgradesAvailable1Event.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  upgradesAvailable1Event.parameters.push(
    new ethereum.EventParam("items", ethereum.Value.fromI32Array(items))
  )

  return upgradesAvailable1Event
}

export function createAmbushedByBeast1Event(
  adventurerState: ethereum.Tuple,
  beastBattleDetails: ethereum.Tuple
): AmbushedByBeast1 {
  let ambushedByBeast1Event = changetype<AmbushedByBeast1>(newMockEvent())

  ambushedByBeast1Event.parameters = new Array()

  ambushedByBeast1Event.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  ambushedByBeast1Event.parameters.push(
    new ethereum.EventParam(
      "beastBattleDetails",
      ethereum.Value.fromTuple(beastBattleDetails)
    )
  )

  return ambushedByBeast1Event
}

export function createRewardDistributionEvent(
  firstPlace: ethereum.Tuple,
  secondPlace: ethereum.Tuple,
  thirdPlace: ethereum.Tuple,
  client: ethereum.Tuple,
  dao: BigInt,
  pg: BigInt
): RewardDistribution {
  let rewardDistributionEvent = changetype<RewardDistribution>(newMockEvent())

  rewardDistributionEvent.parameters = new Array()

  rewardDistributionEvent.parameters.push(
    new ethereum.EventParam("firstPlace", ethereum.Value.fromTuple(firstPlace))
  )
  rewardDistributionEvent.parameters.push(
    new ethereum.EventParam(
      "secondPlace",
      ethereum.Value.fromTuple(secondPlace)
    )
  )
  rewardDistributionEvent.parameters.push(
    new ethereum.EventParam("thirdPlace", ethereum.Value.fromTuple(thirdPlace))
  )
  rewardDistributionEvent.parameters.push(
    new ethereum.EventParam("client", ethereum.Value.fromTuple(client))
  )
  rewardDistributionEvent.parameters.push(
    new ethereum.EventParam("dao", ethereum.Value.fromUnsignedBigInt(dao))
  )
  rewardDistributionEvent.parameters.push(
    new ethereum.EventParam("pg", ethereum.Value.fromUnsignedBigInt(pg))
  )

  return rewardDistributionEvent
}

export function createStartGameEvent(
  adventurerState: ethereum.Tuple,
  adventurerMeta: ethereum.Tuple,
  adventurerName: string
): StartGame {
  let startGameEvent = changetype<StartGame>(newMockEvent())

  startGameEvent.parameters = new Array()

  startGameEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  startGameEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerMeta",
      ethereum.Value.fromTuple(adventurerMeta)
    )
  )
  startGameEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerName",
      ethereum.Value.fromString(adventurerName)
    )
  )

  return startGameEvent
}

export function createAttackedByBeast1Event(
  adventurerState: ethereum.Tuple,
  beastBattleDetails: ethereum.Tuple
): AttackedByBeast1 {
  let attackedByBeast1Event = changetype<AttackedByBeast1>(newMockEvent())

  attackedByBeast1Event.parameters = new Array()

  attackedByBeast1Event.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  attackedByBeast1Event.parameters.push(
    new ethereum.EventParam(
      "beastBattleDetails",
      ethereum.Value.fromTuple(beastBattleDetails)
    )
  )

  return attackedByBeast1Event
}

export function createDroppedItemsEvent(
  adventurerStateWithBag: ethereum.Tuple,
  itemIds: Array<i32>
): DroppedItems {
  let droppedItemsEvent = changetype<DroppedItems>(newMockEvent())

  droppedItemsEvent.parameters = new Array()

  droppedItemsEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerStateWithBag",
      ethereum.Value.fromTuple(adventurerStateWithBag)
    )
  )
  droppedItemsEvent.parameters.push(
    new ethereum.EventParam("itemIds", ethereum.Value.fromI32Array(itemIds))
  )

  return droppedItemsEvent
}

export function createEquippedItemsEvent(
  adventurerStateWithBag: ethereum.Tuple,
  equippedItems: Array<i32>,
  unequippedItems: Array<i32>
): EquippedItems {
  let equippedItemsEvent = changetype<EquippedItems>(newMockEvent())

  equippedItemsEvent.parameters = new Array()

  equippedItemsEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerStateWithBag",
      ethereum.Value.fromTuple(adventurerStateWithBag)
    )
  )
  equippedItemsEvent.parameters.push(
    new ethereum.EventParam(
      "equippedItems",
      ethereum.Value.fromI32Array(equippedItems)
    )
  )
  equippedItemsEvent.parameters.push(
    new ethereum.EventParam(
      "unequippedItems",
      ethereum.Value.fromI32Array(unequippedItems)
    )
  )

  return equippedItemsEvent
}

export function createReceivedLevelSeed2Event(
  adventurerId: BigInt,
  vrfAddress: Address,
  seed: BigInt,
  requestId: BigInt
): ReceivedLevelSeed2 {
  let receivedLevelSeed2Event = changetype<ReceivedLevelSeed2>(newMockEvent())

  receivedLevelSeed2Event.parameters = new Array()

  receivedLevelSeed2Event.parameters.push(
    new ethereum.EventParam(
      "adventurerId",
      ethereum.Value.fromUnsignedBigInt(adventurerId)
    )
  )
  receivedLevelSeed2Event.parameters.push(
    new ethereum.EventParam(
      "vrfAddress",
      ethereum.Value.fromAddress(vrfAddress)
    )
  )
  receivedLevelSeed2Event.parameters.push(
    new ethereum.EventParam("seed", ethereum.Value.fromUnsignedBigInt(seed))
  )
  receivedLevelSeed2Event.parameters.push(
    new ethereum.EventParam(
      "requestId",
      ethereum.Value.fromUnsignedBigInt(requestId)
    )
  )

  return receivedLevelSeed2Event
}

export function createUpgradesAvailable2Event(
  adventurerState: ethereum.Tuple,
  items: Array<i32>
): UpgradesAvailable2 {
  let upgradesAvailable2Event = changetype<UpgradesAvailable2>(newMockEvent())

  upgradesAvailable2Event.parameters = new Array()

  upgradesAvailable2Event.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  upgradesAvailable2Event.parameters.push(
    new ethereum.EventParam("items", ethereum.Value.fromI32Array(items))
  )

  return upgradesAvailable2Event
}

export function createAdventurerUpgradedEvent(
  adventurerStateWithBag: ethereum.Tuple,
  strengthIncrease: i32,
  dexterityIncrease: i32,
  vitalityIncrease: i32,
  intelligenceIncrease: i32,
  wisdomIncrease: i32,
  charismaIncrease: i32
): AdventurerUpgraded {
  let adventurerUpgradedEvent = changetype<AdventurerUpgraded>(newMockEvent())

  adventurerUpgradedEvent.parameters = new Array()

  adventurerUpgradedEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerStateWithBag",
      ethereum.Value.fromTuple(adventurerStateWithBag)
    )
  )
  adventurerUpgradedEvent.parameters.push(
    new ethereum.EventParam(
      "strengthIncrease",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(strengthIncrease))
    )
  )
  adventurerUpgradedEvent.parameters.push(
    new ethereum.EventParam(
      "dexterityIncrease",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(dexterityIncrease))
    )
  )
  adventurerUpgradedEvent.parameters.push(
    new ethereum.EventParam(
      "vitalityIncrease",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(vitalityIncrease))
    )
  )
  adventurerUpgradedEvent.parameters.push(
    new ethereum.EventParam(
      "intelligenceIncrease",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(intelligenceIncrease))
    )
  )
  adventurerUpgradedEvent.parameters.push(
    new ethereum.EventParam(
      "wisdomIncrease",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(wisdomIncrease))
    )
  )
  adventurerUpgradedEvent.parameters.push(
    new ethereum.EventParam(
      "charismaIncrease",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(charismaIncrease))
    )
  )

  return adventurerUpgradedEvent
}

export function createEquippedItems1Event(
  adventurerStateWithBag: ethereum.Tuple,
  equippedItems: Array<i32>,
  unequippedItems: Array<i32>
): EquippedItems1 {
  let equippedItems1Event = changetype<EquippedItems1>(newMockEvent())

  equippedItems1Event.parameters = new Array()

  equippedItems1Event.parameters.push(
    new ethereum.EventParam(
      "adventurerStateWithBag",
      ethereum.Value.fromTuple(adventurerStateWithBag)
    )
  )
  equippedItems1Event.parameters.push(
    new ethereum.EventParam(
      "equippedItems",
      ethereum.Value.fromI32Array(equippedItems)
    )
  )
  equippedItems1Event.parameters.push(
    new ethereum.EventParam(
      "unequippedItems",
      ethereum.Value.fromI32Array(unequippedItems)
    )
  )

  return equippedItems1Event
}

export function createPurchasedItemsEvent(
  adventurerStateWithBag: ethereum.Tuple,
  purchases: Array<ethereum.Tuple>
): PurchasedItems {
  let purchasedItemsEvent = changetype<PurchasedItems>(newMockEvent())

  purchasedItemsEvent.parameters = new Array()

  purchasedItemsEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerStateWithBag",
      ethereum.Value.fromTuple(adventurerStateWithBag)
    )
  )
  purchasedItemsEvent.parameters.push(
    new ethereum.EventParam(
      "purchases",
      ethereum.Value.fromTupleArray(purchases)
    )
  )

  return purchasedItemsEvent
}

export function createPurchasedPotionsEvent(
  adventurerState: ethereum.Tuple,
  quantity: i32,
  cost: i32,
  health: i32
): PurchasedPotions {
  let purchasedPotionsEvent = changetype<PurchasedPotions>(newMockEvent())

  purchasedPotionsEvent.parameters = new Array()

  purchasedPotionsEvent.parameters.push(
    new ethereum.EventParam(
      "adventurerState",
      ethereum.Value.fromTuple(adventurerState)
    )
  )
  purchasedPotionsEvent.parameters.push(
    new ethereum.EventParam(
      "quantity",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(quantity))
    )
  )
  purchasedPotionsEvent.parameters.push(
    new ethereum.EventParam(
      "cost",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(cost))
    )
  )
  purchasedPotionsEvent.parameters.push(
    new ethereum.EventParam(
      "health",
      ethereum.Value.fromUnsignedBigInt(BigInt.fromI32(health))
    )
  )

  return purchasedPotionsEvent
}

export function createDiamondCutEvent(
  _diamondCut: Array<ethereum.Tuple>,
  _init: Address,
  _calldata: Bytes
): DiamondCut {
  let diamondCutEvent = changetype<DiamondCut>(newMockEvent())

  diamondCutEvent.parameters = new Array()

  diamondCutEvent.parameters.push(
    new ethereum.EventParam(
      "_diamondCut",
      ethereum.Value.fromTupleArray(_diamondCut)
    )
  )
  diamondCutEvent.parameters.push(
    new ethereum.EventParam("_init", ethereum.Value.fromAddress(_init))
  )
  diamondCutEvent.parameters.push(
    new ethereum.EventParam("_calldata", ethereum.Value.fromBytes(_calldata))
  )

  return diamondCutEvent
}

export function createOwnershipTransferredEvent(
  previousOwner: Address,
  newOwner: Address
): OwnershipTransferred {
  let ownershipTransferredEvent = changetype<OwnershipTransferred>(
    newMockEvent()
  )

  ownershipTransferredEvent.parameters = new Array()

  ownershipTransferredEvent.parameters.push(
    new ethereum.EventParam(
      "previousOwner",
      ethereum.Value.fromAddress(previousOwner)
    )
  )
  ownershipTransferredEvent.parameters.push(
    new ethereum.EventParam("newOwner", ethereum.Value.fromAddress(newOwner))
  )

  return ownershipTransferredEvent
}

export function createOwnershipTransferred1Event(
  previousOwner: Address,
  newOwner: Address
): OwnershipTransferred1 {
  let ownershipTransferred1Event = changetype<OwnershipTransferred1>(
    newMockEvent()
  )

  ownershipTransferred1Event.parameters = new Array()

  ownershipTransferred1Event.parameters.push(
    new ethereum.EventParam(
      "previousOwner",
      ethereum.Value.fromAddress(previousOwner)
    )
  )
  ownershipTransferred1Event.parameters.push(
    new ethereum.EventParam("newOwner", ethereum.Value.fromAddress(newOwner))
  )

  return ownershipTransferred1Event
}
