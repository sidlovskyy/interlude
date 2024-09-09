import {
  PriceChangeEvent as PriceChangeEventEvent,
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
  AdventurerLeveledUp1 as AdventurerLeveledUp1Event,
  AmbushedByBeast as AmbushedByBeastEvent,
  DiscoveredBeast as DiscoveredBeastEvent,
  DiscoveredGold as DiscoveredGoldEvent,
  DiscoveredHealth as DiscoveredHealthEvent,
  DiscoveredLoot as DiscoveredLootEvent,
  DodgedObstacle as DodgedObstacleEvent,
  EquipmentChanged as EquipmentChangedEvent,
  HitByObstacle as HitByObstacleEvent,
  ItemsLeveledUp1 as ItemsLeveledUp1Event,
  ReceivedLevelSeed1 as ReceivedLevelSeed1Event,
  RequestedItemSpecialsSeed1 as RequestedItemSpecialsSeed1Event,
  RequestedLevelSeed1 as RequestedLevelSeed1Event,
  UpgradesAvailable1 as UpgradesAvailable1Event,
  AmbushedByBeast1 as AmbushedByBeast1Event,
  RewardDistribution as RewardDistributionEvent,
  StartGame as StartGameEvent,
  AttackedByBeast1 as AttackedByBeast1Event,
  DroppedItems as DroppedItemsEvent,
  EquippedItems as EquippedItemsEvent,
  ReceivedLevelSeed2 as ReceivedLevelSeed2Event,
  UpgradesAvailable2 as UpgradesAvailable2Event,
  AdventurerUpgraded as AdventurerUpgradedEvent,
  EquippedItems1 as EquippedItems1Event,
  PurchasedItems as PurchasedItemsEvent,
  PurchasedPotions as PurchasedPotionsEvent,
  DiamondCut as DiamondCutEvent,
  OwnershipTransferred as OwnershipTransferredEvent,
  OwnershipTransferred1 as OwnershipTransferred1Event
} from "../generated/InterludeSurvivor/InterludeSurvivor"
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
} from "../generated/schema"

export function handlePriceChangeEvent(event: PriceChangeEventEvent): void {
  let entity = new PriceChangeEvent(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.previousPrice = event.params.previousPrice
  entity.newPrice = event.params.newPrice
  entity.lordsPrice = event.params.lordsPrice
  entity.changer = event.params.changer

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleSetAdventurerObituary(
  event: SetAdventurerObituaryEvent
): void {
  let entity = new SetAdventurerObituary(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerId = event.params.adventurerId
  entity.obituary = event.params.obituary

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleUpdatedAdventurerName(
  event: UpdatedAdventurerNameEvent
): void {
  let entity = new UpdatedAdventurerName(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerId = event.params.adventurerId
  entity.name = event.params.name

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleAdventurerLeveledUp(
  event: AdventurerLeveledUpEvent
): void {
  let entity = new AdventurerLeveledUp(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.previousLevel = event.params.previousLevel
  entity.newLevel = event.params.newLevel

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleAttackedBeast(event: AttackedBeastEvent): void {
  let entity = new AttackedBeast(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.beastBattleDetails_seed = event.params.beastBattleDetails.seed
  entity.beastBattleDetails_id = event.params.beastBattleDetails.id
  entity.beastBattleDetails_beastSpecs_tier =
    event.params.beastBattleDetails.beastSpecs.tier
  entity.beastBattleDetails_beastSpecs_itemType =
    event.params.beastBattleDetails.beastSpecs.itemType
  entity.beastBattleDetails_beastSpecs_level =
    event.params.beastBattleDetails.beastSpecs.level
  entity.beastBattleDetails_beastSpecs_specials_special1 =
    event.params.beastBattleDetails.beastSpecs.specials.special1
  entity.beastBattleDetails_beastSpecs_specials_special2 =
    event.params.beastBattleDetails.beastSpecs.specials.special2
  entity.beastBattleDetails_beastSpecs_specials_special3 =
    event.params.beastBattleDetails.beastSpecs.specials.special3
  entity.beastBattleDetails_damage = event.params.beastBattleDetails.damage
  entity.beastBattleDetails_criticalHit =
    event.params.beastBattleDetails.criticalHit
  entity.beastBattleDetails_location = event.params.beastBattleDetails.location

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleAttackedByBeast(event: AttackedByBeastEvent): void {
  let entity = new AttackedByBeast(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.beastBattleDetails_seed = event.params.beastBattleDetails.seed
  entity.beastBattleDetails_id = event.params.beastBattleDetails.id
  entity.beastBattleDetails_beastSpecs_tier =
    event.params.beastBattleDetails.beastSpecs.tier
  entity.beastBattleDetails_beastSpecs_itemType =
    event.params.beastBattleDetails.beastSpecs.itemType
  entity.beastBattleDetails_beastSpecs_level =
    event.params.beastBattleDetails.beastSpecs.level
  entity.beastBattleDetails_beastSpecs_specials_special1 =
    event.params.beastBattleDetails.beastSpecs.specials.special1
  entity.beastBattleDetails_beastSpecs_specials_special2 =
    event.params.beastBattleDetails.beastSpecs.specials.special2
  entity.beastBattleDetails_beastSpecs_specials_special3 =
    event.params.beastBattleDetails.beastSpecs.specials.special3
  entity.beastBattleDetails_damage = event.params.beastBattleDetails.damage
  entity.beastBattleDetails_criticalHit =
    event.params.beastBattleDetails.criticalHit
  entity.beastBattleDetails_location = event.params.beastBattleDetails.location

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleFleeFailed(event: FleeFailedEvent): void {
  let entity = new FleeFailed(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.fleeEvent_adventurerState_owner =
    event.params.fleeEvent.adventurerState.owner
  entity.fleeEvent_adventurerState_adventurerId =
    event.params.fleeEvent.adventurerState.adventurerId
  entity.fleeEvent_adventurerState_levelSeed =
    event.params.fleeEvent.adventurerState.levelSeed
  entity.fleeEvent_adventurerState_adventurer_health =
    event.params.fleeEvent.adventurerState.adventurer.health
  entity.fleeEvent_adventurerState_adventurer_xp =
    event.params.fleeEvent.adventurerState.adventurer.xp
  entity.fleeEvent_adventurerState_adventurer_gold =
    event.params.fleeEvent.adventurerState.adventurer.gold
  entity.fleeEvent_adventurerState_adventurer_beastHealth =
    event.params.fleeEvent.adventurerState.adventurer.beastHealth
  entity.fleeEvent_adventurerState_adventurer_statUpgradesAvailable =
    event.params.fleeEvent.adventurerState.adventurer.statUpgradesAvailable
  entity.fleeEvent_adventurerState_adventurer_stats_strength =
    event.params.fleeEvent.adventurerState.adventurer.stats.strength
  entity.fleeEvent_adventurerState_adventurer_stats_dexterity =
    event.params.fleeEvent.adventurerState.adventurer.stats.dexterity
  entity.fleeEvent_adventurerState_adventurer_stats_vitality =
    event.params.fleeEvent.adventurerState.adventurer.stats.vitality
  entity.fleeEvent_adventurerState_adventurer_stats_intelligence =
    event.params.fleeEvent.adventurerState.adventurer.stats.intelligence
  entity.fleeEvent_adventurerState_adventurer_stats_wisdom =
    event.params.fleeEvent.adventurerState.adventurer.stats.wisdom
  entity.fleeEvent_adventurerState_adventurer_stats_charisma =
    event.params.fleeEvent.adventurerState.adventurer.stats.charisma
  entity.fleeEvent_adventurerState_adventurer_stats_luck =
    event.params.fleeEvent.adventurerState.adventurer.stats.luck
  entity.fleeEvent_adventurerState_adventurer_equipment_weapon_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.weapon.id
  entity.fleeEvent_adventurerState_adventurer_equipment_weapon_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.weapon.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_chest_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.chest.id
  entity.fleeEvent_adventurerState_adventurer_equipment_chest_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.chest.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_head_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.head.id
  entity.fleeEvent_adventurerState_adventurer_equipment_head_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.head.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_waist_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.waist.id
  entity.fleeEvent_adventurerState_adventurer_equipment_waist_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.waist.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_foot_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.foot.id
  entity.fleeEvent_adventurerState_adventurer_equipment_foot_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.foot.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_hand_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.hand.id
  entity.fleeEvent_adventurerState_adventurer_equipment_hand_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.hand.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_neck_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.neck.id
  entity.fleeEvent_adventurerState_adventurer_equipment_neck_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.neck.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_ring_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.ring.id
  entity.fleeEvent_adventurerState_adventurer_equipment_ring_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.ring.xp
  entity.fleeEvent_adventurerState_adventurer_battleActionCount =
    event.params.fleeEvent.adventurerState.adventurer.battleActionCount
  entity.fleeEvent_adventurerState_adventurer_mutated =
    event.params.fleeEvent.adventurerState.adventurer.mutated
  entity.fleeEvent_adventurerState_adventurer_awaitingItemSpecials =
    event.params.fleeEvent.adventurerState.adventurer.awaitingItemSpecials
  entity.fleeEvent_seed = event.params.fleeEvent.seed
  entity.fleeEvent_id = event.params.fleeEvent.id
  entity.fleeEvent_beastSpecs_tier = event.params.fleeEvent.beastSpecs.tier
  entity.fleeEvent_beastSpecs_itemType =
    event.params.fleeEvent.beastSpecs.itemType
  entity.fleeEvent_beastSpecs_level = event.params.fleeEvent.beastSpecs.level
  entity.fleeEvent_beastSpecs_specials_special1 =
    event.params.fleeEvent.beastSpecs.specials.special1
  entity.fleeEvent_beastSpecs_specials_special2 =
    event.params.fleeEvent.beastSpecs.specials.special2
  entity.fleeEvent_beastSpecs_specials_special3 =
    event.params.fleeEvent.beastSpecs.specials.special3

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleFleeSucceeded(event: FleeSucceededEvent): void {
  let entity = new FleeSucceeded(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.fleeEvent_adventurerState_owner =
    event.params.fleeEvent.adventurerState.owner
  entity.fleeEvent_adventurerState_adventurerId =
    event.params.fleeEvent.adventurerState.adventurerId
  entity.fleeEvent_adventurerState_levelSeed =
    event.params.fleeEvent.adventurerState.levelSeed
  entity.fleeEvent_adventurerState_adventurer_health =
    event.params.fleeEvent.adventurerState.adventurer.health
  entity.fleeEvent_adventurerState_adventurer_xp =
    event.params.fleeEvent.adventurerState.adventurer.xp
  entity.fleeEvent_adventurerState_adventurer_gold =
    event.params.fleeEvent.adventurerState.adventurer.gold
  entity.fleeEvent_adventurerState_adventurer_beastHealth =
    event.params.fleeEvent.adventurerState.adventurer.beastHealth
  entity.fleeEvent_adventurerState_adventurer_statUpgradesAvailable =
    event.params.fleeEvent.adventurerState.adventurer.statUpgradesAvailable
  entity.fleeEvent_adventurerState_adventurer_stats_strength =
    event.params.fleeEvent.adventurerState.adventurer.stats.strength
  entity.fleeEvent_adventurerState_adventurer_stats_dexterity =
    event.params.fleeEvent.adventurerState.adventurer.stats.dexterity
  entity.fleeEvent_adventurerState_adventurer_stats_vitality =
    event.params.fleeEvent.adventurerState.adventurer.stats.vitality
  entity.fleeEvent_adventurerState_adventurer_stats_intelligence =
    event.params.fleeEvent.adventurerState.adventurer.stats.intelligence
  entity.fleeEvent_adventurerState_adventurer_stats_wisdom =
    event.params.fleeEvent.adventurerState.adventurer.stats.wisdom
  entity.fleeEvent_adventurerState_adventurer_stats_charisma =
    event.params.fleeEvent.adventurerState.adventurer.stats.charisma
  entity.fleeEvent_adventurerState_adventurer_stats_luck =
    event.params.fleeEvent.adventurerState.adventurer.stats.luck
  entity.fleeEvent_adventurerState_adventurer_equipment_weapon_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.weapon.id
  entity.fleeEvent_adventurerState_adventurer_equipment_weapon_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.weapon.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_chest_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.chest.id
  entity.fleeEvent_adventurerState_adventurer_equipment_chest_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.chest.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_head_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.head.id
  entity.fleeEvent_adventurerState_adventurer_equipment_head_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.head.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_waist_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.waist.id
  entity.fleeEvent_adventurerState_adventurer_equipment_waist_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.waist.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_foot_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.foot.id
  entity.fleeEvent_adventurerState_adventurer_equipment_foot_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.foot.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_hand_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.hand.id
  entity.fleeEvent_adventurerState_adventurer_equipment_hand_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.hand.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_neck_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.neck.id
  entity.fleeEvent_adventurerState_adventurer_equipment_neck_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.neck.xp
  entity.fleeEvent_adventurerState_adventurer_equipment_ring_id =
    event.params.fleeEvent.adventurerState.adventurer.equipment.ring.id
  entity.fleeEvent_adventurerState_adventurer_equipment_ring_xp =
    event.params.fleeEvent.adventurerState.adventurer.equipment.ring.xp
  entity.fleeEvent_adventurerState_adventurer_battleActionCount =
    event.params.fleeEvent.adventurerState.adventurer.battleActionCount
  entity.fleeEvent_adventurerState_adventurer_mutated =
    event.params.fleeEvent.adventurerState.adventurer.mutated
  entity.fleeEvent_adventurerState_adventurer_awaitingItemSpecials =
    event.params.fleeEvent.adventurerState.adventurer.awaitingItemSpecials
  entity.fleeEvent_seed = event.params.fleeEvent.seed
  entity.fleeEvent_id = event.params.fleeEvent.id
  entity.fleeEvent_beastSpecs_tier = event.params.fleeEvent.beastSpecs.tier
  entity.fleeEvent_beastSpecs_itemType =
    event.params.fleeEvent.beastSpecs.itemType
  entity.fleeEvent_beastSpecs_level = event.params.fleeEvent.beastSpecs.level
  entity.fleeEvent_beastSpecs_specials_special1 =
    event.params.fleeEvent.beastSpecs.specials.special1
  entity.fleeEvent_beastSpecs_specials_special2 =
    event.params.fleeEvent.beastSpecs.specials.special2
  entity.fleeEvent_beastSpecs_specials_special3 =
    event.params.fleeEvent.beastSpecs.specials.special3

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleItemsLeveledUp(event: ItemsLeveledUpEvent): void {
  let entity = new ItemsLeveledUp(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.items = event.params.items

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleReceivedLevelSeed(event: ReceivedLevelSeedEvent): void {
  let entity = new ReceivedLevelSeed(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerId = event.params.adventurerId
  entity.vrfAddress = event.params.vrfAddress
  entity.seed = event.params.seed
  entity.requestId = event.params.requestId

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleRequestedItemSpecialsSeed(
  event: RequestedItemSpecialsSeedEvent
): void {
  let entity = new RequestedItemSpecialsSeed(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerId = event.params.adventurerId
  entity.vrfAddress = event.params.vrfAddress

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleRequestedLevelSeed(event: RequestedLevelSeedEvent): void {
  let entity = new RequestedLevelSeed(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerId = event.params.adventurerId
  entity.vrfAddress = event.params.vrfAddress
  entity.seed = event.params.seed

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleSlayedBeast(event: SlayedBeastEvent): void {
  let entity = new SlayedBeast(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.seed = event.params.seed
  entity.InterludeSurvivor_id = event.params.id
  entity.beastSpecs_tier = event.params.beastSpecs.tier
  entity.beastSpecs_itemType = event.params.beastSpecs.itemType
  entity.beastSpecs_level = event.params.beastSpecs.level
  entity.beastSpecs_specials_special1 =
    event.params.beastSpecs.specials.special1
  entity.beastSpecs_specials_special2 =
    event.params.beastSpecs.specials.special2
  entity.beastSpecs_specials_special3 =
    event.params.beastSpecs.specials.special3
  entity.damageDealt = event.params.damageDealt
  entity.criticalHit = event.params.criticalHit
  entity.xpEarnedAdventurer = event.params.xpEarnedAdventurer
  entity.xpEarnedItems = event.params.xpEarnedItems
  entity.goldEarned = event.params.goldEarned

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleUpgradesAvailable(event: UpgradesAvailableEvent): void {
  let entity = new UpgradesAvailable(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.items = event.params.items

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleAdventurerLeveledUp1(
  event: AdventurerLeveledUp1Event
): void {
  let entity = new AdventurerLeveledUp1(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.previousLevel = event.params.previousLevel
  entity.newLevel = event.params.newLevel

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleAmbushedByBeast(event: AmbushedByBeastEvent): void {
  let entity = new AmbushedByBeast(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.beastBattleDetails_seed = event.params.beastBattleDetails.seed
  entity.beastBattleDetails_id = event.params.beastBattleDetails.id
  entity.beastBattleDetails_beastSpecs_tier =
    event.params.beastBattleDetails.beastSpecs.tier
  entity.beastBattleDetails_beastSpecs_itemType =
    event.params.beastBattleDetails.beastSpecs.itemType
  entity.beastBattleDetails_beastSpecs_level =
    event.params.beastBattleDetails.beastSpecs.level
  entity.beastBattleDetails_beastSpecs_specials_special1 =
    event.params.beastBattleDetails.beastSpecs.specials.special1
  entity.beastBattleDetails_beastSpecs_specials_special2 =
    event.params.beastBattleDetails.beastSpecs.specials.special2
  entity.beastBattleDetails_beastSpecs_specials_special3 =
    event.params.beastBattleDetails.beastSpecs.specials.special3
  entity.beastBattleDetails_damage = event.params.beastBattleDetails.damage
  entity.beastBattleDetails_criticalHit =
    event.params.beastBattleDetails.criticalHit
  entity.beastBattleDetails_location = event.params.beastBattleDetails.location

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleDiscoveredBeast(event: DiscoveredBeastEvent): void {
  let entity = new DiscoveredBeast(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.seed = event.params.seed
  entity.InterludeSurvivor_id = event.params.id
  entity.beastSpecs_tier = event.params.beastSpecs.tier
  entity.beastSpecs_itemType = event.params.beastSpecs.itemType
  entity.beastSpecs_level = event.params.beastSpecs.level
  entity.beastSpecs_specials_special1 =
    event.params.beastSpecs.specials.special1
  entity.beastSpecs_specials_special2 =
    event.params.beastSpecs.specials.special2
  entity.beastSpecs_specials_special3 =
    event.params.beastSpecs.specials.special3

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleDiscoveredGold(event: DiscoveredGoldEvent): void {
  let entity = new DiscoveredGold(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.amount = event.params.amount

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleDiscoveredHealth(event: DiscoveredHealthEvent): void {
  let entity = new DiscoveredHealth(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.amount = event.params.amount

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleDiscoveredLoot(event: DiscoveredLootEvent): void {
  let entity = new DiscoveredLoot(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.itemId = event.params.itemId

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleDodgedObstacle(event: DodgedObstacleEvent): void {
  let entity = new DodgedObstacle(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.obstacleEvent_adventurerState_owner =
    event.params.obstacleEvent.adventurerState.owner
  entity.obstacleEvent_adventurerState_adventurerId =
    event.params.obstacleEvent.adventurerState.adventurerId
  entity.obstacleEvent_adventurerState_levelSeed =
    event.params.obstacleEvent.adventurerState.levelSeed
  entity.obstacleEvent_adventurerState_adventurer_health =
    event.params.obstacleEvent.adventurerState.adventurer.health
  entity.obstacleEvent_adventurerState_adventurer_xp =
    event.params.obstacleEvent.adventurerState.adventurer.xp
  entity.obstacleEvent_adventurerState_adventurer_gold =
    event.params.obstacleEvent.adventurerState.adventurer.gold
  entity.obstacleEvent_adventurerState_adventurer_beastHealth =
    event.params.obstacleEvent.adventurerState.adventurer.beastHealth
  entity.obstacleEvent_adventurerState_adventurer_statUpgradesAvailable =
    event.params.obstacleEvent.adventurerState.adventurer.statUpgradesAvailable
  entity.obstacleEvent_adventurerState_adventurer_stats_strength =
    event.params.obstacleEvent.adventurerState.adventurer.stats.strength
  entity.obstacleEvent_adventurerState_adventurer_stats_dexterity =
    event.params.obstacleEvent.adventurerState.adventurer.stats.dexterity
  entity.obstacleEvent_adventurerState_adventurer_stats_vitality =
    event.params.obstacleEvent.adventurerState.adventurer.stats.vitality
  entity.obstacleEvent_adventurerState_adventurer_stats_intelligence =
    event.params.obstacleEvent.adventurerState.adventurer.stats.intelligence
  entity.obstacleEvent_adventurerState_adventurer_stats_wisdom =
    event.params.obstacleEvent.adventurerState.adventurer.stats.wisdom
  entity.obstacleEvent_adventurerState_adventurer_stats_charisma =
    event.params.obstacleEvent.adventurerState.adventurer.stats.charisma
  entity.obstacleEvent_adventurerState_adventurer_stats_luck =
    event.params.obstacleEvent.adventurerState.adventurer.stats.luck
  entity.obstacleEvent_adventurerState_adventurer_equipment_weapon_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.weapon.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_weapon_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.weapon.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_chest_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.chest.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_chest_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.chest.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_head_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.head.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_head_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.head.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_waist_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.waist.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_waist_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.waist.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_foot_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.foot.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_foot_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.foot.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_hand_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.hand.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_hand_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.hand.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_neck_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.neck.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_neck_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.neck.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_ring_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.ring.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_ring_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.ring.xp
  entity.obstacleEvent_adventurerState_adventurer_battleActionCount =
    event.params.obstacleEvent.adventurerState.adventurer.battleActionCount
  entity.obstacleEvent_adventurerState_adventurer_mutated =
    event.params.obstacleEvent.adventurerState.adventurer.mutated
  entity.obstacleEvent_adventurerState_adventurer_awaitingItemSpecials =
    event.params.obstacleEvent.adventurerState.adventurer.awaitingItemSpecials
  entity.obstacleEvent_obstacleDetails_id =
    event.params.obstacleEvent.obstacleDetails.id
  entity.obstacleEvent_obstacleDetails_level =
    event.params.obstacleEvent.obstacleDetails.level
  entity.obstacleEvent_obstacleDetails_damageTaken =
    event.params.obstacleEvent.obstacleDetails.damageTaken
  entity.obstacleEvent_obstacleDetails_damageLocation =
    event.params.obstacleEvent.obstacleDetails.damageLocation
  entity.obstacleEvent_obstacleDetails_criticalHit =
    event.params.obstacleEvent.obstacleDetails.criticalHit
  entity.obstacleEvent_obstacleDetails_adventurerXpReward =
    event.params.obstacleEvent.obstacleDetails.adventurerXpReward
  entity.obstacleEvent_obstacleDetails_itemXpReward =
    event.params.obstacleEvent.obstacleDetails.itemXpReward

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleEquipmentChanged(event: EquipmentChangedEvent): void {
  let entity = new EquipmentChanged(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerStateWithBag_adventurerState_owner =
    event.params.adventurerStateWithBag.adventurerState.owner
  entity.adventurerStateWithBag_adventurerState_adventurerId =
    event.params.adventurerStateWithBag.adventurerState.adventurerId
  entity.adventurerStateWithBag_adventurerState_levelSeed =
    event.params.adventurerStateWithBag.adventurerState.levelSeed
  entity.adventurerStateWithBag_adventurerState_adventurer_health =
    event.params.adventurerStateWithBag.adventurerState.adventurer.health
  entity.adventurerStateWithBag_adventurerState_adventurer_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_gold =
    event.params.adventurerStateWithBag.adventurerState.adventurer.gold
  entity.adventurerStateWithBag_adventurerState_adventurer_beastHealth =
    event.params.adventurerStateWithBag.adventurerState.adventurer.beastHealth
  entity.adventurerStateWithBag_adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerStateWithBag.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_strength =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.strength
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_dexterity =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.dexterity
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_vitality =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.vitality
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_intelligence =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.intelligence
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_wisdom =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.wisdom
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_charisma =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.charisma
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_luck =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.luck
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_battleActionCount =
    event.params.adventurerStateWithBag.adventurerState.adventurer.battleActionCount
  entity.adventurerStateWithBag_adventurerState_adventurer_mutated =
    event.params.adventurerStateWithBag.adventurerState.adventurer.mutated
  entity.adventurerStateWithBag_adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerStateWithBag.adventurerState.adventurer.awaitingItemSpecials
  entity.adventurerStateWithBag_bag_item1_id =
    event.params.adventurerStateWithBag.bag.item1.id
  entity.adventurerStateWithBag_bag_item1_xp =
    event.params.adventurerStateWithBag.bag.item1.xp
  entity.adventurerStateWithBag_bag_item2_id =
    event.params.adventurerStateWithBag.bag.item2.id
  entity.adventurerStateWithBag_bag_item2_xp =
    event.params.adventurerStateWithBag.bag.item2.xp
  entity.adventurerStateWithBag_bag_item3_id =
    event.params.adventurerStateWithBag.bag.item3.id
  entity.adventurerStateWithBag_bag_item3_xp =
    event.params.adventurerStateWithBag.bag.item3.xp
  entity.adventurerStateWithBag_bag_item4_id =
    event.params.adventurerStateWithBag.bag.item4.id
  entity.adventurerStateWithBag_bag_item4_xp =
    event.params.adventurerStateWithBag.bag.item4.xp
  entity.adventurerStateWithBag_bag_item5_id =
    event.params.adventurerStateWithBag.bag.item5.id
  entity.adventurerStateWithBag_bag_item5_xp =
    event.params.adventurerStateWithBag.bag.item5.xp
  entity.adventurerStateWithBag_bag_item6_id =
    event.params.adventurerStateWithBag.bag.item6.id
  entity.adventurerStateWithBag_bag_item6_xp =
    event.params.adventurerStateWithBag.bag.item6.xp
  entity.adventurerStateWithBag_bag_item7_id =
    event.params.adventurerStateWithBag.bag.item7.id
  entity.adventurerStateWithBag_bag_item7_xp =
    event.params.adventurerStateWithBag.bag.item7.xp
  entity.adventurerStateWithBag_bag_item8_id =
    event.params.adventurerStateWithBag.bag.item8.id
  entity.adventurerStateWithBag_bag_item8_xp =
    event.params.adventurerStateWithBag.bag.item8.xp
  entity.adventurerStateWithBag_bag_item9_id =
    event.params.adventurerStateWithBag.bag.item9.id
  entity.adventurerStateWithBag_bag_item9_xp =
    event.params.adventurerStateWithBag.bag.item9.xp
  entity.adventurerStateWithBag_bag_item10_id =
    event.params.adventurerStateWithBag.bag.item10.id
  entity.adventurerStateWithBag_bag_item10_xp =
    event.params.adventurerStateWithBag.bag.item10.xp
  entity.adventurerStateWithBag_bag_item11_id =
    event.params.adventurerStateWithBag.bag.item11.id
  entity.adventurerStateWithBag_bag_item11_xp =
    event.params.adventurerStateWithBag.bag.item11.xp
  entity.adventurerStateWithBag_bag_item12_id =
    event.params.adventurerStateWithBag.bag.item12.id
  entity.adventurerStateWithBag_bag_item12_xp =
    event.params.adventurerStateWithBag.bag.item12.xp
  entity.adventurerStateWithBag_bag_item13_id =
    event.params.adventurerStateWithBag.bag.item13.id
  entity.adventurerStateWithBag_bag_item13_xp =
    event.params.adventurerStateWithBag.bag.item13.xp
  entity.adventurerStateWithBag_bag_item14_id =
    event.params.adventurerStateWithBag.bag.item14.id
  entity.adventurerStateWithBag_bag_item14_xp =
    event.params.adventurerStateWithBag.bag.item14.xp
  entity.adventurerStateWithBag_bag_item15_id =
    event.params.adventurerStateWithBag.bag.item15.id
  entity.adventurerStateWithBag_bag_item15_xp =
    event.params.adventurerStateWithBag.bag.item15.xp
  entity.adventurerStateWithBag_bag_mutated =
    event.params.adventurerStateWithBag.bag.mutated
  entity.equippedItems = event.params.equippedItems
  entity.baggedItems = event.params.baggedItems
  entity.droppedItems = event.params.droppedItems

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleHitByObstacle(event: HitByObstacleEvent): void {
  let entity = new HitByObstacle(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.obstacleEvent_adventurerState_owner =
    event.params.obstacleEvent.adventurerState.owner
  entity.obstacleEvent_adventurerState_adventurerId =
    event.params.obstacleEvent.adventurerState.adventurerId
  entity.obstacleEvent_adventurerState_levelSeed =
    event.params.obstacleEvent.adventurerState.levelSeed
  entity.obstacleEvent_adventurerState_adventurer_health =
    event.params.obstacleEvent.adventurerState.adventurer.health
  entity.obstacleEvent_adventurerState_adventurer_xp =
    event.params.obstacleEvent.adventurerState.adventurer.xp
  entity.obstacleEvent_adventurerState_adventurer_gold =
    event.params.obstacleEvent.adventurerState.adventurer.gold
  entity.obstacleEvent_adventurerState_adventurer_beastHealth =
    event.params.obstacleEvent.adventurerState.adventurer.beastHealth
  entity.obstacleEvent_adventurerState_adventurer_statUpgradesAvailable =
    event.params.obstacleEvent.adventurerState.adventurer.statUpgradesAvailable
  entity.obstacleEvent_adventurerState_adventurer_stats_strength =
    event.params.obstacleEvent.adventurerState.adventurer.stats.strength
  entity.obstacleEvent_adventurerState_adventurer_stats_dexterity =
    event.params.obstacleEvent.adventurerState.adventurer.stats.dexterity
  entity.obstacleEvent_adventurerState_adventurer_stats_vitality =
    event.params.obstacleEvent.adventurerState.adventurer.stats.vitality
  entity.obstacleEvent_adventurerState_adventurer_stats_intelligence =
    event.params.obstacleEvent.adventurerState.adventurer.stats.intelligence
  entity.obstacleEvent_adventurerState_adventurer_stats_wisdom =
    event.params.obstacleEvent.adventurerState.adventurer.stats.wisdom
  entity.obstacleEvent_adventurerState_adventurer_stats_charisma =
    event.params.obstacleEvent.adventurerState.adventurer.stats.charisma
  entity.obstacleEvent_adventurerState_adventurer_stats_luck =
    event.params.obstacleEvent.adventurerState.adventurer.stats.luck
  entity.obstacleEvent_adventurerState_adventurer_equipment_weapon_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.weapon.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_weapon_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.weapon.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_chest_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.chest.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_chest_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.chest.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_head_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.head.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_head_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.head.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_waist_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.waist.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_waist_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.waist.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_foot_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.foot.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_foot_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.foot.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_hand_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.hand.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_hand_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.hand.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_neck_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.neck.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_neck_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.neck.xp
  entity.obstacleEvent_adventurerState_adventurer_equipment_ring_id =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.ring.id
  entity.obstacleEvent_adventurerState_adventurer_equipment_ring_xp =
    event.params.obstacleEvent.adventurerState.adventurer.equipment.ring.xp
  entity.obstacleEvent_adventurerState_adventurer_battleActionCount =
    event.params.obstacleEvent.adventurerState.adventurer.battleActionCount
  entity.obstacleEvent_adventurerState_adventurer_mutated =
    event.params.obstacleEvent.adventurerState.adventurer.mutated
  entity.obstacleEvent_adventurerState_adventurer_awaitingItemSpecials =
    event.params.obstacleEvent.adventurerState.adventurer.awaitingItemSpecials
  entity.obstacleEvent_obstacleDetails_id =
    event.params.obstacleEvent.obstacleDetails.id
  entity.obstacleEvent_obstacleDetails_level =
    event.params.obstacleEvent.obstacleDetails.level
  entity.obstacleEvent_obstacleDetails_damageTaken =
    event.params.obstacleEvent.obstacleDetails.damageTaken
  entity.obstacleEvent_obstacleDetails_damageLocation =
    event.params.obstacleEvent.obstacleDetails.damageLocation
  entity.obstacleEvent_obstacleDetails_criticalHit =
    event.params.obstacleEvent.obstacleDetails.criticalHit
  entity.obstacleEvent_obstacleDetails_adventurerXpReward =
    event.params.obstacleEvent.obstacleDetails.adventurerXpReward
  entity.obstacleEvent_obstacleDetails_itemXpReward =
    event.params.obstacleEvent.obstacleDetails.itemXpReward

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleItemsLeveledUp1(event: ItemsLeveledUp1Event): void {
  let entity = new ItemsLeveledUp1(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.items = event.params.items

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleReceivedLevelSeed1(event: ReceivedLevelSeed1Event): void {
  let entity = new ReceivedLevelSeed1(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerId = event.params.adventurerId
  entity.vrfAddress = event.params.vrfAddress
  entity.seed = event.params.seed
  entity.requestId = event.params.requestId

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleRequestedItemSpecialsSeed1(
  event: RequestedItemSpecialsSeed1Event
): void {
  let entity = new RequestedItemSpecialsSeed1(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerId = event.params.adventurerId
  entity.vrfAddress = event.params.vrfAddress

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleRequestedLevelSeed1(
  event: RequestedLevelSeed1Event
): void {
  let entity = new RequestedLevelSeed1(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerId = event.params.adventurerId
  entity.vrfAddress = event.params.vrfAddress
  entity.seed = event.params.seed

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleUpgradesAvailable1(event: UpgradesAvailable1Event): void {
  let entity = new UpgradesAvailable1(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.items = event.params.items

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleAmbushedByBeast1(event: AmbushedByBeast1Event): void {
  let entity = new AmbushedByBeast1(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.beastBattleDetails_seed = event.params.beastBattleDetails.seed
  entity.beastBattleDetails_id = event.params.beastBattleDetails.id
  entity.beastBattleDetails_beastSpecs_tier =
    event.params.beastBattleDetails.beastSpecs.tier
  entity.beastBattleDetails_beastSpecs_itemType =
    event.params.beastBattleDetails.beastSpecs.itemType
  entity.beastBattleDetails_beastSpecs_level =
    event.params.beastBattleDetails.beastSpecs.level
  entity.beastBattleDetails_beastSpecs_specials_special1 =
    event.params.beastBattleDetails.beastSpecs.specials.special1
  entity.beastBattleDetails_beastSpecs_specials_special2 =
    event.params.beastBattleDetails.beastSpecs.specials.special2
  entity.beastBattleDetails_beastSpecs_specials_special3 =
    event.params.beastBattleDetails.beastSpecs.specials.special3
  entity.beastBattleDetails_damage = event.params.beastBattleDetails.damage
  entity.beastBattleDetails_criticalHit =
    event.params.beastBattleDetails.criticalHit
  entity.beastBattleDetails_location = event.params.beastBattleDetails.location

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleRewardDistribution(event: RewardDistributionEvent): void {
  let entity = new RewardDistribution(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.firstPlace_adventurerId = event.params.firstPlace.adventurerId
  entity.firstPlace_rank = event.params.firstPlace.rank
  entity.firstPlace_amount = event.params.firstPlace.amount
  entity.firstPlace_playerAddress = event.params.firstPlace.playerAddress
  entity.secondPlace_adventurerId = event.params.secondPlace.adventurerId
  entity.secondPlace_rank = event.params.secondPlace.rank
  entity.secondPlace_amount = event.params.secondPlace.amount
  entity.secondPlace_playerAddress = event.params.secondPlace.playerAddress
  entity.thirdPlace_adventurerId = event.params.thirdPlace.adventurerId
  entity.thirdPlace_rank = event.params.thirdPlace.rank
  entity.thirdPlace_amount = event.params.thirdPlace.amount
  entity.thirdPlace_playerAddress = event.params.thirdPlace.playerAddress
  entity.client_amount = event.params.client.amount
  entity.client_clientAddress = event.params.client.clientAddress
  entity.dao = event.params.dao
  entity.pg = event.params.pg

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleStartGame(event: StartGameEvent): void {
  let entity = new StartGame(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.adventurerMeta_birthDate = event.params.adventurerMeta.birthDate
  entity.adventurerMeta_deathDate = event.params.adventurerMeta.deathDate
  entity.adventurerMeta_levelSeed = event.params.adventurerMeta.levelSeed
  entity.adventurerMeta_itemSpecialsSeed =
    event.params.adventurerMeta.itemSpecialsSeed
  entity.adventurerMeta_rankAtDeath = event.params.adventurerMeta.rankAtDeath
  entity.adventurerMeta_delayStatReveal =
    event.params.adventurerMeta.delayStatReveal
  entity.adventurerName = event.params.adventurerName

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleAttackedByBeast1(event: AttackedByBeast1Event): void {
  let entity = new AttackedByBeast1(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.beastBattleDetails_seed = event.params.beastBattleDetails.seed
  entity.beastBattleDetails_id = event.params.beastBattleDetails.id
  entity.beastBattleDetails_beastSpecs_tier =
    event.params.beastBattleDetails.beastSpecs.tier
  entity.beastBattleDetails_beastSpecs_itemType =
    event.params.beastBattleDetails.beastSpecs.itemType
  entity.beastBattleDetails_beastSpecs_level =
    event.params.beastBattleDetails.beastSpecs.level
  entity.beastBattleDetails_beastSpecs_specials_special1 =
    event.params.beastBattleDetails.beastSpecs.specials.special1
  entity.beastBattleDetails_beastSpecs_specials_special2 =
    event.params.beastBattleDetails.beastSpecs.specials.special2
  entity.beastBattleDetails_beastSpecs_specials_special3 =
    event.params.beastBattleDetails.beastSpecs.specials.special3
  entity.beastBattleDetails_damage = event.params.beastBattleDetails.damage
  entity.beastBattleDetails_criticalHit =
    event.params.beastBattleDetails.criticalHit
  entity.beastBattleDetails_location = event.params.beastBattleDetails.location

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleDroppedItems(event: DroppedItemsEvent): void {
  let entity = new DroppedItems(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerStateWithBag_adventurerState_owner =
    event.params.adventurerStateWithBag.adventurerState.owner
  entity.adventurerStateWithBag_adventurerState_adventurerId =
    event.params.adventurerStateWithBag.adventurerState.adventurerId
  entity.adventurerStateWithBag_adventurerState_levelSeed =
    event.params.adventurerStateWithBag.adventurerState.levelSeed
  entity.adventurerStateWithBag_adventurerState_adventurer_health =
    event.params.adventurerStateWithBag.adventurerState.adventurer.health
  entity.adventurerStateWithBag_adventurerState_adventurer_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_gold =
    event.params.adventurerStateWithBag.adventurerState.adventurer.gold
  entity.adventurerStateWithBag_adventurerState_adventurer_beastHealth =
    event.params.adventurerStateWithBag.adventurerState.adventurer.beastHealth
  entity.adventurerStateWithBag_adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerStateWithBag.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_strength =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.strength
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_dexterity =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.dexterity
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_vitality =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.vitality
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_intelligence =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.intelligence
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_wisdom =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.wisdom
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_charisma =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.charisma
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_luck =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.luck
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_battleActionCount =
    event.params.adventurerStateWithBag.adventurerState.adventurer.battleActionCount
  entity.adventurerStateWithBag_adventurerState_adventurer_mutated =
    event.params.adventurerStateWithBag.adventurerState.adventurer.mutated
  entity.adventurerStateWithBag_adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerStateWithBag.adventurerState.adventurer.awaitingItemSpecials
  entity.adventurerStateWithBag_bag_item1_id =
    event.params.adventurerStateWithBag.bag.item1.id
  entity.adventurerStateWithBag_bag_item1_xp =
    event.params.adventurerStateWithBag.bag.item1.xp
  entity.adventurerStateWithBag_bag_item2_id =
    event.params.adventurerStateWithBag.bag.item2.id
  entity.adventurerStateWithBag_bag_item2_xp =
    event.params.adventurerStateWithBag.bag.item2.xp
  entity.adventurerStateWithBag_bag_item3_id =
    event.params.adventurerStateWithBag.bag.item3.id
  entity.adventurerStateWithBag_bag_item3_xp =
    event.params.adventurerStateWithBag.bag.item3.xp
  entity.adventurerStateWithBag_bag_item4_id =
    event.params.adventurerStateWithBag.bag.item4.id
  entity.adventurerStateWithBag_bag_item4_xp =
    event.params.adventurerStateWithBag.bag.item4.xp
  entity.adventurerStateWithBag_bag_item5_id =
    event.params.adventurerStateWithBag.bag.item5.id
  entity.adventurerStateWithBag_bag_item5_xp =
    event.params.adventurerStateWithBag.bag.item5.xp
  entity.adventurerStateWithBag_bag_item6_id =
    event.params.adventurerStateWithBag.bag.item6.id
  entity.adventurerStateWithBag_bag_item6_xp =
    event.params.adventurerStateWithBag.bag.item6.xp
  entity.adventurerStateWithBag_bag_item7_id =
    event.params.adventurerStateWithBag.bag.item7.id
  entity.adventurerStateWithBag_bag_item7_xp =
    event.params.adventurerStateWithBag.bag.item7.xp
  entity.adventurerStateWithBag_bag_item8_id =
    event.params.adventurerStateWithBag.bag.item8.id
  entity.adventurerStateWithBag_bag_item8_xp =
    event.params.adventurerStateWithBag.bag.item8.xp
  entity.adventurerStateWithBag_bag_item9_id =
    event.params.adventurerStateWithBag.bag.item9.id
  entity.adventurerStateWithBag_bag_item9_xp =
    event.params.adventurerStateWithBag.bag.item9.xp
  entity.adventurerStateWithBag_bag_item10_id =
    event.params.adventurerStateWithBag.bag.item10.id
  entity.adventurerStateWithBag_bag_item10_xp =
    event.params.adventurerStateWithBag.bag.item10.xp
  entity.adventurerStateWithBag_bag_item11_id =
    event.params.adventurerStateWithBag.bag.item11.id
  entity.adventurerStateWithBag_bag_item11_xp =
    event.params.adventurerStateWithBag.bag.item11.xp
  entity.adventurerStateWithBag_bag_item12_id =
    event.params.adventurerStateWithBag.bag.item12.id
  entity.adventurerStateWithBag_bag_item12_xp =
    event.params.adventurerStateWithBag.bag.item12.xp
  entity.adventurerStateWithBag_bag_item13_id =
    event.params.adventurerStateWithBag.bag.item13.id
  entity.adventurerStateWithBag_bag_item13_xp =
    event.params.adventurerStateWithBag.bag.item13.xp
  entity.adventurerStateWithBag_bag_item14_id =
    event.params.adventurerStateWithBag.bag.item14.id
  entity.adventurerStateWithBag_bag_item14_xp =
    event.params.adventurerStateWithBag.bag.item14.xp
  entity.adventurerStateWithBag_bag_item15_id =
    event.params.adventurerStateWithBag.bag.item15.id
  entity.adventurerStateWithBag_bag_item15_xp =
    event.params.adventurerStateWithBag.bag.item15.xp
  entity.adventurerStateWithBag_bag_mutated =
    event.params.adventurerStateWithBag.bag.mutated
  entity.itemIds = event.params.itemIds

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleEquippedItems(event: EquippedItemsEvent): void {
  let entity = new EquippedItems(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerStateWithBag_adventurerState_owner =
    event.params.adventurerStateWithBag.adventurerState.owner
  entity.adventurerStateWithBag_adventurerState_adventurerId =
    event.params.adventurerStateWithBag.adventurerState.adventurerId
  entity.adventurerStateWithBag_adventurerState_levelSeed =
    event.params.adventurerStateWithBag.adventurerState.levelSeed
  entity.adventurerStateWithBag_adventurerState_adventurer_health =
    event.params.adventurerStateWithBag.adventurerState.adventurer.health
  entity.adventurerStateWithBag_adventurerState_adventurer_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_gold =
    event.params.adventurerStateWithBag.adventurerState.adventurer.gold
  entity.adventurerStateWithBag_adventurerState_adventurer_beastHealth =
    event.params.adventurerStateWithBag.adventurerState.adventurer.beastHealth
  entity.adventurerStateWithBag_adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerStateWithBag.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_strength =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.strength
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_dexterity =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.dexterity
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_vitality =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.vitality
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_intelligence =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.intelligence
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_wisdom =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.wisdom
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_charisma =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.charisma
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_luck =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.luck
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_battleActionCount =
    event.params.adventurerStateWithBag.adventurerState.adventurer.battleActionCount
  entity.adventurerStateWithBag_adventurerState_adventurer_mutated =
    event.params.adventurerStateWithBag.adventurerState.adventurer.mutated
  entity.adventurerStateWithBag_adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerStateWithBag.adventurerState.adventurer.awaitingItemSpecials
  entity.adventurerStateWithBag_bag_item1_id =
    event.params.adventurerStateWithBag.bag.item1.id
  entity.adventurerStateWithBag_bag_item1_xp =
    event.params.adventurerStateWithBag.bag.item1.xp
  entity.adventurerStateWithBag_bag_item2_id =
    event.params.adventurerStateWithBag.bag.item2.id
  entity.adventurerStateWithBag_bag_item2_xp =
    event.params.adventurerStateWithBag.bag.item2.xp
  entity.adventurerStateWithBag_bag_item3_id =
    event.params.adventurerStateWithBag.bag.item3.id
  entity.adventurerStateWithBag_bag_item3_xp =
    event.params.adventurerStateWithBag.bag.item3.xp
  entity.adventurerStateWithBag_bag_item4_id =
    event.params.adventurerStateWithBag.bag.item4.id
  entity.adventurerStateWithBag_bag_item4_xp =
    event.params.adventurerStateWithBag.bag.item4.xp
  entity.adventurerStateWithBag_bag_item5_id =
    event.params.adventurerStateWithBag.bag.item5.id
  entity.adventurerStateWithBag_bag_item5_xp =
    event.params.adventurerStateWithBag.bag.item5.xp
  entity.adventurerStateWithBag_bag_item6_id =
    event.params.adventurerStateWithBag.bag.item6.id
  entity.adventurerStateWithBag_bag_item6_xp =
    event.params.adventurerStateWithBag.bag.item6.xp
  entity.adventurerStateWithBag_bag_item7_id =
    event.params.adventurerStateWithBag.bag.item7.id
  entity.adventurerStateWithBag_bag_item7_xp =
    event.params.adventurerStateWithBag.bag.item7.xp
  entity.adventurerStateWithBag_bag_item8_id =
    event.params.adventurerStateWithBag.bag.item8.id
  entity.adventurerStateWithBag_bag_item8_xp =
    event.params.adventurerStateWithBag.bag.item8.xp
  entity.adventurerStateWithBag_bag_item9_id =
    event.params.adventurerStateWithBag.bag.item9.id
  entity.adventurerStateWithBag_bag_item9_xp =
    event.params.adventurerStateWithBag.bag.item9.xp
  entity.adventurerStateWithBag_bag_item10_id =
    event.params.adventurerStateWithBag.bag.item10.id
  entity.adventurerStateWithBag_bag_item10_xp =
    event.params.adventurerStateWithBag.bag.item10.xp
  entity.adventurerStateWithBag_bag_item11_id =
    event.params.adventurerStateWithBag.bag.item11.id
  entity.adventurerStateWithBag_bag_item11_xp =
    event.params.adventurerStateWithBag.bag.item11.xp
  entity.adventurerStateWithBag_bag_item12_id =
    event.params.adventurerStateWithBag.bag.item12.id
  entity.adventurerStateWithBag_bag_item12_xp =
    event.params.adventurerStateWithBag.bag.item12.xp
  entity.adventurerStateWithBag_bag_item13_id =
    event.params.adventurerStateWithBag.bag.item13.id
  entity.adventurerStateWithBag_bag_item13_xp =
    event.params.adventurerStateWithBag.bag.item13.xp
  entity.adventurerStateWithBag_bag_item14_id =
    event.params.adventurerStateWithBag.bag.item14.id
  entity.adventurerStateWithBag_bag_item14_xp =
    event.params.adventurerStateWithBag.bag.item14.xp
  entity.adventurerStateWithBag_bag_item15_id =
    event.params.adventurerStateWithBag.bag.item15.id
  entity.adventurerStateWithBag_bag_item15_xp =
    event.params.adventurerStateWithBag.bag.item15.xp
  entity.adventurerStateWithBag_bag_mutated =
    event.params.adventurerStateWithBag.bag.mutated
  entity.equippedItems = event.params.equippedItems
  entity.unequippedItems = event.params.unequippedItems

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleReceivedLevelSeed2(event: ReceivedLevelSeed2Event): void {
  let entity = new ReceivedLevelSeed2(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerId = event.params.adventurerId
  entity.vrfAddress = event.params.vrfAddress
  entity.seed = event.params.seed
  entity.requestId = event.params.requestId

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleUpgradesAvailable2(event: UpgradesAvailable2Event): void {
  let entity = new UpgradesAvailable2(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.items = event.params.items

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleAdventurerUpgraded(event: AdventurerUpgradedEvent): void {
  let entity = new AdventurerUpgraded(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerStateWithBag_adventurerState_owner =
    event.params.adventurerStateWithBag.adventurerState.owner
  entity.adventurerStateWithBag_adventurerState_adventurerId =
    event.params.adventurerStateWithBag.adventurerState.adventurerId
  entity.adventurerStateWithBag_adventurerState_levelSeed =
    event.params.adventurerStateWithBag.adventurerState.levelSeed
  entity.adventurerStateWithBag_adventurerState_adventurer_health =
    event.params.adventurerStateWithBag.adventurerState.adventurer.health
  entity.adventurerStateWithBag_adventurerState_adventurer_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_gold =
    event.params.adventurerStateWithBag.adventurerState.adventurer.gold
  entity.adventurerStateWithBag_adventurerState_adventurer_beastHealth =
    event.params.adventurerStateWithBag.adventurerState.adventurer.beastHealth
  entity.adventurerStateWithBag_adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerStateWithBag.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_strength =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.strength
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_dexterity =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.dexterity
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_vitality =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.vitality
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_intelligence =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.intelligence
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_wisdom =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.wisdom
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_charisma =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.charisma
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_luck =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.luck
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_battleActionCount =
    event.params.adventurerStateWithBag.adventurerState.adventurer.battleActionCount
  entity.adventurerStateWithBag_adventurerState_adventurer_mutated =
    event.params.adventurerStateWithBag.adventurerState.adventurer.mutated
  entity.adventurerStateWithBag_adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerStateWithBag.adventurerState.adventurer.awaitingItemSpecials
  entity.adventurerStateWithBag_bag_item1_id =
    event.params.adventurerStateWithBag.bag.item1.id
  entity.adventurerStateWithBag_bag_item1_xp =
    event.params.adventurerStateWithBag.bag.item1.xp
  entity.adventurerStateWithBag_bag_item2_id =
    event.params.adventurerStateWithBag.bag.item2.id
  entity.adventurerStateWithBag_bag_item2_xp =
    event.params.adventurerStateWithBag.bag.item2.xp
  entity.adventurerStateWithBag_bag_item3_id =
    event.params.adventurerStateWithBag.bag.item3.id
  entity.adventurerStateWithBag_bag_item3_xp =
    event.params.adventurerStateWithBag.bag.item3.xp
  entity.adventurerStateWithBag_bag_item4_id =
    event.params.adventurerStateWithBag.bag.item4.id
  entity.adventurerStateWithBag_bag_item4_xp =
    event.params.adventurerStateWithBag.bag.item4.xp
  entity.adventurerStateWithBag_bag_item5_id =
    event.params.adventurerStateWithBag.bag.item5.id
  entity.adventurerStateWithBag_bag_item5_xp =
    event.params.adventurerStateWithBag.bag.item5.xp
  entity.adventurerStateWithBag_bag_item6_id =
    event.params.adventurerStateWithBag.bag.item6.id
  entity.adventurerStateWithBag_bag_item6_xp =
    event.params.adventurerStateWithBag.bag.item6.xp
  entity.adventurerStateWithBag_bag_item7_id =
    event.params.adventurerStateWithBag.bag.item7.id
  entity.adventurerStateWithBag_bag_item7_xp =
    event.params.adventurerStateWithBag.bag.item7.xp
  entity.adventurerStateWithBag_bag_item8_id =
    event.params.adventurerStateWithBag.bag.item8.id
  entity.adventurerStateWithBag_bag_item8_xp =
    event.params.adventurerStateWithBag.bag.item8.xp
  entity.adventurerStateWithBag_bag_item9_id =
    event.params.adventurerStateWithBag.bag.item9.id
  entity.adventurerStateWithBag_bag_item9_xp =
    event.params.adventurerStateWithBag.bag.item9.xp
  entity.adventurerStateWithBag_bag_item10_id =
    event.params.adventurerStateWithBag.bag.item10.id
  entity.adventurerStateWithBag_bag_item10_xp =
    event.params.adventurerStateWithBag.bag.item10.xp
  entity.adventurerStateWithBag_bag_item11_id =
    event.params.adventurerStateWithBag.bag.item11.id
  entity.adventurerStateWithBag_bag_item11_xp =
    event.params.adventurerStateWithBag.bag.item11.xp
  entity.adventurerStateWithBag_bag_item12_id =
    event.params.adventurerStateWithBag.bag.item12.id
  entity.adventurerStateWithBag_bag_item12_xp =
    event.params.adventurerStateWithBag.bag.item12.xp
  entity.adventurerStateWithBag_bag_item13_id =
    event.params.adventurerStateWithBag.bag.item13.id
  entity.adventurerStateWithBag_bag_item13_xp =
    event.params.adventurerStateWithBag.bag.item13.xp
  entity.adventurerStateWithBag_bag_item14_id =
    event.params.adventurerStateWithBag.bag.item14.id
  entity.adventurerStateWithBag_bag_item14_xp =
    event.params.adventurerStateWithBag.bag.item14.xp
  entity.adventurerStateWithBag_bag_item15_id =
    event.params.adventurerStateWithBag.bag.item15.id
  entity.adventurerStateWithBag_bag_item15_xp =
    event.params.adventurerStateWithBag.bag.item15.xp
  entity.adventurerStateWithBag_bag_mutated =
    event.params.adventurerStateWithBag.bag.mutated
  entity.strengthIncrease = event.params.strengthIncrease
  entity.dexterityIncrease = event.params.dexterityIncrease
  entity.vitalityIncrease = event.params.vitalityIncrease
  entity.intelligenceIncrease = event.params.intelligenceIncrease
  entity.wisdomIncrease = event.params.wisdomIncrease
  entity.charismaIncrease = event.params.charismaIncrease

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleEquippedItems1(event: EquippedItems1Event): void {
  let entity = new EquippedItems1(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerStateWithBag_adventurerState_owner =
    event.params.adventurerStateWithBag.adventurerState.owner
  entity.adventurerStateWithBag_adventurerState_adventurerId =
    event.params.adventurerStateWithBag.adventurerState.adventurerId
  entity.adventurerStateWithBag_adventurerState_levelSeed =
    event.params.adventurerStateWithBag.adventurerState.levelSeed
  entity.adventurerStateWithBag_adventurerState_adventurer_health =
    event.params.adventurerStateWithBag.adventurerState.adventurer.health
  entity.adventurerStateWithBag_adventurerState_adventurer_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_gold =
    event.params.adventurerStateWithBag.adventurerState.adventurer.gold
  entity.adventurerStateWithBag_adventurerState_adventurer_beastHealth =
    event.params.adventurerStateWithBag.adventurerState.adventurer.beastHealth
  entity.adventurerStateWithBag_adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerStateWithBag.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_strength =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.strength
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_dexterity =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.dexterity
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_vitality =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.vitality
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_intelligence =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.intelligence
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_wisdom =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.wisdom
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_charisma =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.charisma
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_luck =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.luck
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_battleActionCount =
    event.params.adventurerStateWithBag.adventurerState.adventurer.battleActionCount
  entity.adventurerStateWithBag_adventurerState_adventurer_mutated =
    event.params.adventurerStateWithBag.adventurerState.adventurer.mutated
  entity.adventurerStateWithBag_adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerStateWithBag.adventurerState.adventurer.awaitingItemSpecials
  entity.adventurerStateWithBag_bag_item1_id =
    event.params.adventurerStateWithBag.bag.item1.id
  entity.adventurerStateWithBag_bag_item1_xp =
    event.params.adventurerStateWithBag.bag.item1.xp
  entity.adventurerStateWithBag_bag_item2_id =
    event.params.adventurerStateWithBag.bag.item2.id
  entity.adventurerStateWithBag_bag_item2_xp =
    event.params.adventurerStateWithBag.bag.item2.xp
  entity.adventurerStateWithBag_bag_item3_id =
    event.params.adventurerStateWithBag.bag.item3.id
  entity.adventurerStateWithBag_bag_item3_xp =
    event.params.adventurerStateWithBag.bag.item3.xp
  entity.adventurerStateWithBag_bag_item4_id =
    event.params.adventurerStateWithBag.bag.item4.id
  entity.adventurerStateWithBag_bag_item4_xp =
    event.params.adventurerStateWithBag.bag.item4.xp
  entity.adventurerStateWithBag_bag_item5_id =
    event.params.adventurerStateWithBag.bag.item5.id
  entity.adventurerStateWithBag_bag_item5_xp =
    event.params.adventurerStateWithBag.bag.item5.xp
  entity.adventurerStateWithBag_bag_item6_id =
    event.params.adventurerStateWithBag.bag.item6.id
  entity.adventurerStateWithBag_bag_item6_xp =
    event.params.adventurerStateWithBag.bag.item6.xp
  entity.adventurerStateWithBag_bag_item7_id =
    event.params.adventurerStateWithBag.bag.item7.id
  entity.adventurerStateWithBag_bag_item7_xp =
    event.params.adventurerStateWithBag.bag.item7.xp
  entity.adventurerStateWithBag_bag_item8_id =
    event.params.adventurerStateWithBag.bag.item8.id
  entity.adventurerStateWithBag_bag_item8_xp =
    event.params.adventurerStateWithBag.bag.item8.xp
  entity.adventurerStateWithBag_bag_item9_id =
    event.params.adventurerStateWithBag.bag.item9.id
  entity.adventurerStateWithBag_bag_item9_xp =
    event.params.adventurerStateWithBag.bag.item9.xp
  entity.adventurerStateWithBag_bag_item10_id =
    event.params.adventurerStateWithBag.bag.item10.id
  entity.adventurerStateWithBag_bag_item10_xp =
    event.params.adventurerStateWithBag.bag.item10.xp
  entity.adventurerStateWithBag_bag_item11_id =
    event.params.adventurerStateWithBag.bag.item11.id
  entity.adventurerStateWithBag_bag_item11_xp =
    event.params.adventurerStateWithBag.bag.item11.xp
  entity.adventurerStateWithBag_bag_item12_id =
    event.params.adventurerStateWithBag.bag.item12.id
  entity.adventurerStateWithBag_bag_item12_xp =
    event.params.adventurerStateWithBag.bag.item12.xp
  entity.adventurerStateWithBag_bag_item13_id =
    event.params.adventurerStateWithBag.bag.item13.id
  entity.adventurerStateWithBag_bag_item13_xp =
    event.params.adventurerStateWithBag.bag.item13.xp
  entity.adventurerStateWithBag_bag_item14_id =
    event.params.adventurerStateWithBag.bag.item14.id
  entity.adventurerStateWithBag_bag_item14_xp =
    event.params.adventurerStateWithBag.bag.item14.xp
  entity.adventurerStateWithBag_bag_item15_id =
    event.params.adventurerStateWithBag.bag.item15.id
  entity.adventurerStateWithBag_bag_item15_xp =
    event.params.adventurerStateWithBag.bag.item15.xp
  entity.adventurerStateWithBag_bag_mutated =
    event.params.adventurerStateWithBag.bag.mutated
  entity.equippedItems = event.params.equippedItems
  entity.unequippedItems = event.params.unequippedItems

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handlePurchasedItems(event: PurchasedItemsEvent): void {
  let entity = new PurchasedItems(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerStateWithBag_adventurerState_owner =
    event.params.adventurerStateWithBag.adventurerState.owner
  entity.adventurerStateWithBag_adventurerState_adventurerId =
    event.params.adventurerStateWithBag.adventurerState.adventurerId
  entity.adventurerStateWithBag_adventurerState_levelSeed =
    event.params.adventurerStateWithBag.adventurerState.levelSeed
  entity.adventurerStateWithBag_adventurerState_adventurer_health =
    event.params.adventurerStateWithBag.adventurerState.adventurer.health
  entity.adventurerStateWithBag_adventurerState_adventurer_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_gold =
    event.params.adventurerStateWithBag.adventurerState.adventurer.gold
  entity.adventurerStateWithBag_adventurerState_adventurer_beastHealth =
    event.params.adventurerStateWithBag.adventurerState.adventurer.beastHealth
  entity.adventurerStateWithBag_adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerStateWithBag.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_strength =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.strength
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_dexterity =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.dexterity
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_vitality =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.vitality
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_intelligence =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.intelligence
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_wisdom =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.wisdom
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_charisma =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.charisma
  entity.adventurerStateWithBag_adventurerState_adventurer_stats_luck =
    event.params.adventurerStateWithBag.adventurerState.adventurer.stats.luck
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.head.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.id
  entity.adventurerStateWithBag_adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerStateWithBag.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerStateWithBag_adventurerState_adventurer_battleActionCount =
    event.params.adventurerStateWithBag.adventurerState.adventurer.battleActionCount
  entity.adventurerStateWithBag_adventurerState_adventurer_mutated =
    event.params.adventurerStateWithBag.adventurerState.adventurer.mutated
  entity.adventurerStateWithBag_adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerStateWithBag.adventurerState.adventurer.awaitingItemSpecials
  entity.adventurerStateWithBag_bag_item1_id =
    event.params.adventurerStateWithBag.bag.item1.id
  entity.adventurerStateWithBag_bag_item1_xp =
    event.params.adventurerStateWithBag.bag.item1.xp
  entity.adventurerStateWithBag_bag_item2_id =
    event.params.adventurerStateWithBag.bag.item2.id
  entity.adventurerStateWithBag_bag_item2_xp =
    event.params.adventurerStateWithBag.bag.item2.xp
  entity.adventurerStateWithBag_bag_item3_id =
    event.params.adventurerStateWithBag.bag.item3.id
  entity.adventurerStateWithBag_bag_item3_xp =
    event.params.adventurerStateWithBag.bag.item3.xp
  entity.adventurerStateWithBag_bag_item4_id =
    event.params.adventurerStateWithBag.bag.item4.id
  entity.adventurerStateWithBag_bag_item4_xp =
    event.params.adventurerStateWithBag.bag.item4.xp
  entity.adventurerStateWithBag_bag_item5_id =
    event.params.adventurerStateWithBag.bag.item5.id
  entity.adventurerStateWithBag_bag_item5_xp =
    event.params.adventurerStateWithBag.bag.item5.xp
  entity.adventurerStateWithBag_bag_item6_id =
    event.params.adventurerStateWithBag.bag.item6.id
  entity.adventurerStateWithBag_bag_item6_xp =
    event.params.adventurerStateWithBag.bag.item6.xp
  entity.adventurerStateWithBag_bag_item7_id =
    event.params.adventurerStateWithBag.bag.item7.id
  entity.adventurerStateWithBag_bag_item7_xp =
    event.params.adventurerStateWithBag.bag.item7.xp
  entity.adventurerStateWithBag_bag_item8_id =
    event.params.adventurerStateWithBag.bag.item8.id
  entity.adventurerStateWithBag_bag_item8_xp =
    event.params.adventurerStateWithBag.bag.item8.xp
  entity.adventurerStateWithBag_bag_item9_id =
    event.params.adventurerStateWithBag.bag.item9.id
  entity.adventurerStateWithBag_bag_item9_xp =
    event.params.adventurerStateWithBag.bag.item9.xp
  entity.adventurerStateWithBag_bag_item10_id =
    event.params.adventurerStateWithBag.bag.item10.id
  entity.adventurerStateWithBag_bag_item10_xp =
    event.params.adventurerStateWithBag.bag.item10.xp
  entity.adventurerStateWithBag_bag_item11_id =
    event.params.adventurerStateWithBag.bag.item11.id
  entity.adventurerStateWithBag_bag_item11_xp =
    event.params.adventurerStateWithBag.bag.item11.xp
  entity.adventurerStateWithBag_bag_item12_id =
    event.params.adventurerStateWithBag.bag.item12.id
  entity.adventurerStateWithBag_bag_item12_xp =
    event.params.adventurerStateWithBag.bag.item12.xp
  entity.adventurerStateWithBag_bag_item13_id =
    event.params.adventurerStateWithBag.bag.item13.id
  entity.adventurerStateWithBag_bag_item13_xp =
    event.params.adventurerStateWithBag.bag.item13.xp
  entity.adventurerStateWithBag_bag_item14_id =
    event.params.adventurerStateWithBag.bag.item14.id
  entity.adventurerStateWithBag_bag_item14_xp =
    event.params.adventurerStateWithBag.bag.item14.xp
  entity.adventurerStateWithBag_bag_item15_id =
    event.params.adventurerStateWithBag.bag.item15.id
  entity.adventurerStateWithBag_bag_item15_xp =
    event.params.adventurerStateWithBag.bag.item15.xp
  entity.adventurerStateWithBag_bag_mutated =
    event.params.adventurerStateWithBag.bag.mutated
  entity.purchases = event.params.purchases

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handlePurchasedPotions(event: PurchasedPotionsEvent): void {
  let entity = new PurchasedPotions(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.adventurerState_owner = event.params.adventurerState.owner
  entity.adventurerState_adventurerId =
    event.params.adventurerState.adventurerId
  entity.adventurerState_levelSeed = event.params.adventurerState.levelSeed
  entity.adventurerState_adventurer_health =
    event.params.adventurerState.adventurer.health
  entity.adventurerState_adventurer_xp =
    event.params.adventurerState.adventurer.xp
  entity.adventurerState_adventurer_gold =
    event.params.adventurerState.adventurer.gold
  entity.adventurerState_adventurer_beastHealth =
    event.params.adventurerState.adventurer.beastHealth
  entity.adventurerState_adventurer_statUpgradesAvailable =
    event.params.adventurerState.adventurer.statUpgradesAvailable
  entity.adventurerState_adventurer_stats_strength =
    event.params.adventurerState.adventurer.stats.strength
  entity.adventurerState_adventurer_stats_dexterity =
    event.params.adventurerState.adventurer.stats.dexterity
  entity.adventurerState_adventurer_stats_vitality =
    event.params.adventurerState.adventurer.stats.vitality
  entity.adventurerState_adventurer_stats_intelligence =
    event.params.adventurerState.adventurer.stats.intelligence
  entity.adventurerState_adventurer_stats_wisdom =
    event.params.adventurerState.adventurer.stats.wisdom
  entity.adventurerState_adventurer_stats_charisma =
    event.params.adventurerState.adventurer.stats.charisma
  entity.adventurerState_adventurer_stats_luck =
    event.params.adventurerState.adventurer.stats.luck
  entity.adventurerState_adventurer_equipment_weapon_id =
    event.params.adventurerState.adventurer.equipment.weapon.id
  entity.adventurerState_adventurer_equipment_weapon_xp =
    event.params.adventurerState.adventurer.equipment.weapon.xp
  entity.adventurerState_adventurer_equipment_chest_id =
    event.params.adventurerState.adventurer.equipment.chest.id
  entity.adventurerState_adventurer_equipment_chest_xp =
    event.params.adventurerState.adventurer.equipment.chest.xp
  entity.adventurerState_adventurer_equipment_head_id =
    event.params.adventurerState.adventurer.equipment.head.id
  entity.adventurerState_adventurer_equipment_head_xp =
    event.params.adventurerState.adventurer.equipment.head.xp
  entity.adventurerState_adventurer_equipment_waist_id =
    event.params.adventurerState.adventurer.equipment.waist.id
  entity.adventurerState_adventurer_equipment_waist_xp =
    event.params.adventurerState.adventurer.equipment.waist.xp
  entity.adventurerState_adventurer_equipment_foot_id =
    event.params.adventurerState.adventurer.equipment.foot.id
  entity.adventurerState_adventurer_equipment_foot_xp =
    event.params.adventurerState.adventurer.equipment.foot.xp
  entity.adventurerState_adventurer_equipment_hand_id =
    event.params.adventurerState.adventurer.equipment.hand.id
  entity.adventurerState_adventurer_equipment_hand_xp =
    event.params.adventurerState.adventurer.equipment.hand.xp
  entity.adventurerState_adventurer_equipment_neck_id =
    event.params.adventurerState.adventurer.equipment.neck.id
  entity.adventurerState_adventurer_equipment_neck_xp =
    event.params.adventurerState.adventurer.equipment.neck.xp
  entity.adventurerState_adventurer_equipment_ring_id =
    event.params.adventurerState.adventurer.equipment.ring.id
  entity.adventurerState_adventurer_equipment_ring_xp =
    event.params.adventurerState.adventurer.equipment.ring.xp
  entity.adventurerState_adventurer_battleActionCount =
    event.params.adventurerState.adventurer.battleActionCount
  entity.adventurerState_adventurer_mutated =
    event.params.adventurerState.adventurer.mutated
  entity.adventurerState_adventurer_awaitingItemSpecials =
    event.params.adventurerState.adventurer.awaitingItemSpecials
  entity.quantity = event.params.quantity
  entity.cost = event.params.cost
  entity.health = event.params.health

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleDiamondCut(event: DiamondCutEvent): void {
  let entity = new DiamondCut(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity._diamondCut = event.params._diamondCut
  entity._init = event.params._init
  entity._calldata = event.params._calldata

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleOwnershipTransferred(
  event: OwnershipTransferredEvent
): void {
  let entity = new OwnershipTransferred(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.previousOwner = event.params.previousOwner
  entity.newOwner = event.params.newOwner

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}

export function handleOwnershipTransferred1(
  event: OwnershipTransferred1Event
): void {
  let entity = new OwnershipTransferred1(
    event.transaction.hash.concatI32(event.logIndex.toI32())
  )
  entity.previousOwner = event.params.previousOwner
  entity.newOwner = event.params.newOwner

  entity.blockNumber = event.block.number
  entity.blockTimestamp = event.block.timestamp
  entity.transactionHash = event.transaction.hash

  entity.save()
}
