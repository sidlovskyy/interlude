// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../combat/CombatTypes.sol";

import "../beasts/BeastTypes.sol";
import "../beasts/BeastLib.sol";

import "../loot/LootLib.sol";

import "../obstacles/ObstacleTypes.sol";
import "../obstacles/ObstacleLib.sol";

import "./Stats.sol";
import "./Equipment.sol";
import "./Bag.sol";

import "./constants/AdventurerConstants.sol";
import "./constants/DiscoveryConstants.sol";

/// Adventurer Implementation
/// @notice This module provides the implementation for the Adventurer struct.
library AdventurerLib {
    using BeastLib for Beast;
    using EquipmentLib for EquipmentLib.Equipment;
    using ItemLib for ItemLib.Item;
    using BagLib for BagLib.Bag;

    error SlotOutOfRange();

    struct Adventurer {
        uint16 health;
        uint16 xp;
        uint16 gold;
        uint16 beastHealth;
        uint8 statUpgradesAvailable;
        StatsLib.Stats stats;
        EquipmentLib.Equipment equipment;
        uint8 battleActionCount;
        bool mutated;
        bool awaitingItemSpecials;
    }

    struct ItemSpecial {
        uint8 itemId;
        SpecialPowers specialPower;
    }

    /// @notice Creates a new Adventurer struct.
    /// @param startingItem The ID of the starting weapon item.
    /// @return The new Adventurer struct.
    function createAdventurer(
        uint8 startingItem
    ) external pure returns (Adventurer memory) {
        return
            Adventurer({
                health: AdventurerConstants.STARTING_HEALTH,
                xp: 0,
                gold: AdventurerConstants.STARTING_GOLD,
                beastHealth: 0,
                statUpgradesAvailable: 0,
                stats: StatsLib.Stats({
                    strength: 0,
                    dexterity: 0,
                    vitality: 0,
                    intelligence: 0,
                    wisdom: 0,
                    charisma: 0,
                    luck: 0
                }),
                equipment: EquipmentLib.Equipment({
                    weapon: ItemLib.Item({id: startingItem, xp: 0}),
                    chest: ItemLib.Item({id: 0, xp: 0}),
                    head: ItemLib.Item({id: 0, xp: 0}),
                    waist: ItemLib.Item({id: 0, xp: 0}),
                    foot: ItemLib.Item({id: 0, xp: 0}),
                    hand: ItemLib.Item({id: 0, xp: 0}),
                    neck: ItemLib.Item({id: 0, xp: 0}),
                    ring: ItemLib.Item({id: 0, xp: 0})
                }),
                battleActionCount: 0,
                mutated: false,
                awaitingItemSpecials: false
            });
    }

    /// @notice Calculates the charisma potion discount for the adventurer based on their charisma stat.
    /// @return The charisma potion discount.
    function charismaPotionDiscount(
        StatsLib.Stats memory stats
    ) internal pure returns (uint16) {
        return AdventurerConstants.CHARISMA_POTION_DISCOUNT * stats.charisma;
    }

    /// @notice Calculates the charisma item discount for the adventurer based on their charisma stat.
    /// @return The charisma item discount.
    function charismaItemDiscount(
        StatsLib.Stats memory stats
    ) internal pure returns (uint16) {
        return AdventurerConstants.CHARISMA_POTION_DISCOUNT * stats.charisma;
    }

    /// @notice Gets the item cost for the adventurer after applying any charisma discounts.
    /// @param itemCost The original cost of the item.
    /// @return The final cost of the item after applying discounts.
    function charismaAdjustedItemPrice(
        StatsLib.Stats memory stats,
        uint16 itemCost
    ) external pure returns (uint16) {
        uint16 charismaDiscount = charismaItemDiscount(stats);
        if (charismaDiscount >= itemCost) {
            return AdventurerConstants.MINIMUM_ITEM_PRICE;
        }

        return itemCost - charismaDiscount;
    }

    /// @notice Gets the potion cost for the adventurer after applying any charisma discounts.
    /// @param adventurer: Adventurer to get the potion cost for after charisma discounts
    /// @return The final cost of the potion after applying discounts.
    function charismaAdjustedPotionPrice(
        Adventurer memory adventurer
    ) external pure returns (uint16) {
        uint16 charismaDiscount = charismaPotionDiscount(adventurer.stats);
        uint16 potionPrice = AdventurerConstants.BASE_POTION_PRICE * getLevel(adventurer);

        if (charismaDiscount >= potionPrice) {
            return AdventurerConstants.MINIMUM_POTION_PRICE;
        }

        return potionPrice - charismaDiscount;
    }

    /// @notice Deducts a specified amount of gold from the adventurer, preventing underflow.
    /// @param amount The amount of gold to be deducted.
    function deductGold(Adventurer memory adventurer, uint16 amount) external pure {
        // underflow protection
        if (amount > adventurer.gold) {
            adventurer.gold = 0;
        } else {
            adventurer.gold -= amount;
        }
    }

    /// @notice Gets the current level of the adventurer based on their XP.
    /// @param adventurer: Adventurer to get level for
    /// @return The current level of the adventurer.
    function getLevel(
        Adventurer memory adventurer
    ) public pure returns (uint8) {
        return CombatLib.getLevelFromXp(adventurer.xp);
    }

    /// @notice Gets the beast for the adventurer
    /// @param adventurerLevel: Level of the adventurer
    /// @param adventurerWeaponId: ID of the adventurer's weapon
    /// @param seed: Seed for the beast
    /// @param healthRnd: Random value used to generate beast's health
    /// @param levelRnd: Random value used to generate beast's level
    /// @param special2Rnd: Random value used to generate beast's special2
    /// @param special3Rnd: Random value used to generate beast's special3
    /// @return A beast based on the provided entropy
    function getBeast(
        uint8 adventurerLevel,
        uint8 adventurerWeaponId,
        uint32 seed,
        uint16 healthRnd,
        uint16 levelRnd,
        uint8 special2Rnd,
        uint8 special3Rnd
    ) external pure returns (Beast memory) {
        if (adventurerLevel == 1) {
            return BeastLib.getStarterBeast(LootLib.getType(adventurerWeaponId), seed);
        } else {
            uint8 id = BeastLib.getBeastId(seed);
            uint16 startingHealth = BeastLib.getStartingHealth(adventurerLevel, healthRnd);
            Tier beastTier = BeastLib.getTier(id);
            ItemType beastType = BeastLib.getType(id);
            uint16 level = BeastLib.getLevel(adventurerLevel, levelRnd);

            SpecialPowers memory specials;
            if (level >= AdventurerConstants.BEAST_SPECIAL_NAME_LEVEL_UNLOCK) {
                specials = BeastLib.getSpecials(special2Rnd, special3Rnd);
            } else {
                specials = SpecialPowers({ special1: 0, special2: 0, special3: 0 });
            }

            CombatSpec memory combatSpec = CombatSpec({
                tier: beastTier,
                itemType: beastType,
                level: level,
                specials: specials
            });

            return Beast({ id: id, startingHealth: startingHealth, combatSpec: combatSpec });
        }
    }

    /// @notice Checks if the adventurer was ambushed
    /// @param adventurerLevel: Level of the adventurer
    /// @param adventurerWisdom: Wisdom of the adventurer
    /// @param rnd: Random value used to determine if the adventurer was ambushed
    /// @return bool: True if the adventurer was ambushed, false if not
    function isAmbushed(uint8 adventurerLevel, uint8 adventurerWisdom, uint8 rnd) external pure returns (bool) {
        return !CombatLib.abilityBasedAvoidThreat(adventurerLevel, adventurerWisdom, rnd);
    }

    /// @notice Handles encountering a discovery
    /// @param adventurerLevel The level of the adventurer.
    /// @param discoveryTypeRnd A random value used to determine the discovery type.
    /// @param amountRnd1 A random value used to determine the value of the discovery.
    /// @param amountRnd2 A random value used to determine the value of the discovery.
    /// @return The DiscoveryType with the amount packaged inside.
    function getDiscovery(
        uint8 adventurerLevel,
        uint8 discoveryTypeRnd,
        uint8 amountRnd1,
        uint8 amountRnd2
    ) external pure returns (DiscoveryType, uint16, uint8) {
        uint8 discoveryType = scaleU8ToPercent(discoveryTypeRnd);

        if (discoveryType < 45) {
            return (
                DiscoveryType.Gold,
                getGoldDiscovery(adventurerLevel, amountRnd1),
                0
            );
        } else if (discoveryType < 90) {
            return (
                DiscoveryType.Health,
                getHealthDiscovery(adventurerLevel, amountRnd1),
                0
            );
        } else {
            return (
                DiscoveryType.Loot,
                0,
                getLootDiscovery(amountRnd1, amountRnd2)
            );
        }
    }

    /// @notice Gets the gold discovery
    /// @param adventurerLevel: Level of the adventurer
    /// @param rnd: Random value used to determine the amount of gold
    /// @return The amount of gold discovered
    function getGoldDiscovery(
        uint8 adventurerLevel,
        uint8 rnd
    ) internal pure returns (uint16) {
        return ((rnd % adventurerLevel) + 1 * 2);
    }

    /// @notice Gets the health discovery
    /// @param adventurerLevel: Level of the adventurer
    /// @param rnd: Random value used to determine the amount of health
    /// @return The amount of health discovered
    function getHealthDiscovery(
        uint8 adventurerLevel,
        uint8 rnd
    ) internal pure returns (uint16) {
        return ((rnd % adventurerLevel) + 1) * 2;
    }

    /// @notice Scales a uint8 to a percent
    /// @param rnd: Random value to scale
    /// @return The scaled value (0-100)
    function scaleU8ToPercent(uint8 rnd) internal pure returns (uint8) {
        return ((rnd * 100 + 127) / 255);
    }

    /// @notice Gets the loot discovery
    /// @param tierRnd: Random value used to determine the item tier
    /// @param itemRnd: Random value used to determine the item item
    /// @return The id of the item discovered
    function getLootDiscovery(uint8 tierRnd, uint8 itemRnd) internal pure returns (uint8) {
        uint8 outcome = scaleU8ToPercent(tierRnd);

        if (outcome < 50) {
            // 50% chance of T5
            uint8[] memory t5Items = ItemUtils.getT5Items();
            uint16 itemIndex = uint16(itemRnd % t5Items.length);
            return t5Items[itemIndex];
        } else if (outcome < 80) {
            // 30% chance of T4
            uint8[] memory t4Items = ItemUtils.getT4Items();
            uint16 itemIndex = uint16(itemRnd % t4Items.length);
            return t4Items[itemIndex];
        } else if (outcome < 92) {
            // 12% chance of T3
            uint8[] memory t3Items = ItemUtils.getT3Items();
            uint16 itemIndex = uint16(itemRnd % t3Items.length);
            return t3Items[itemIndex];
        } else if (outcome < 98) {
            // 6% chance of T2
            uint8[] memory t2Items = ItemUtils.getT2Items();
            uint16 itemIndex = uint16(itemRnd % t2Items.length);
            return t2Items[itemIndex];
        } else {
            // 2% chance of T1
            uint8[] memory t1Items = ItemUtils.getT1Items();
            uint16 itemIndex = uint16(itemRnd % t1Items.length);
            return t1Items[itemIndex];
        }
    }

    /// @notice Calculates the adventurer's luck based on the greatness of their jewelry
    /// @param equipment: Equipment to calculate luck for
    /// @param bag: Bag to calculate luck for
    /// @return The adventurer's luck based on their equipment and bag
    function calculateLuck(
        EquipmentLib.Equipment memory equipment,
        BagLib.Bag memory bag
    ) internal pure returns (uint8) {
        uint8 equippedNecklaceLuck = equipment.neck.getGreatness();
        uint8 equippedRingLuck = equipment.ring.getGreatness();
        uint8 bonusLuck = jewelryBonusLuck(equipment.ring);
        uint8 baggedJewelryLuck = bag.getJewelryGreatness();
        return
            equippedNecklaceLuck +
            equippedRingLuck +
            bonusLuck +
            baggedJewelryLuck;
    }

    /// @notice Sets the luck stat of the adventurer
    /// @param adventurer: Adventurer to set luck for
    /// @param bag: Bag needed for calculating luck
    function setLuck(
        Adventurer memory adventurer,
        BagLib.Bag memory bag
    ) external pure {
        adventurer.stats.luck = calculateLuck(adventurer.equipment, bag);
    }

    /// @notice Checks if the adventurer is in battle
    /// @param adventurer: Adventurer to check if in battle
    /// @return bool: True if the adventurer is in battle, false if not
    function inBattle(Adventurer memory adventurer) external pure returns (bool) {
        return adventurer.beastHealth != 0;
    }

    /// @notice Deducts a specified amount of health from the adventurer's beast
    /// @param adventurer: Adventurer to deduct beast health from
    /// @param amount: Amount of health to deduct from the beast
    function deductBeastHealth(
        Adventurer memory adventurer,
        uint16 amount
    ) external pure {
        // underflow protection
        if (amount > adventurer.beastHealth) {
            adventurer.beastHealth = 0;
        } else {
            adventurer.beastHealth -= amount;
        }
    }

    /// @notice Sets the beast's health to a specified amount
    /// @param adventurer: Adventurer to set beast health for
    /// @param amount: Amount of health to set the beast's health to
    function setBeastHealth(
        Adventurer memory adventurer,
        uint16 amount
    ) external pure {
        // check for overflow
        // we currently use 9 bits for beast health so MAX HEALTH is 2^9 - 1
        if (amount > AdventurerConstants.MAX_PACKABLE_BEAST_HEALTH) {
            adventurer.beastHealth = uint16(
                AdventurerConstants.MAX_PACKABLE_BEAST_HEALTH
            );
        } else {
            adventurer.beastHealth = amount;
        }
    }

    /// @notice Adds health to the adventurer, preventing overflow and capping at max health
    /// @param adventurer: Adventurer to add health to
    /// @param amount: Amount of health to add to the adventurer
    function increaseHealth(
        Adventurer memory adventurer,
        uint16 amount
    ) public pure {
        uint16 newHp = adventurer.health + amount;
        uint16 maxHp = getMaxHealth(adventurer.stats);

        // if new hp is greater than max
        if (newHp > maxHp) {
            adventurer.health = maxHp;
        } else {
            adventurer.health = newHp;
        }
    }

    /// @notice Decreases health of Adventurer with underflow protection
    /// @param adventurer: Adventurer to deduct health from
    /// @param amount: Amount of health to deduct from the adventurer
    function decreaseHealth(
        Adventurer memory adventurer,
        uint16 amount
    ) external pure {
        if (amount > adventurer.health) {
            adventurer.health = 0;
        } else {
            adventurer.health -= amount;
        }
    }

    /// @notice Increases the adventurer's gold by the given value
    /// @param adventurer: Adventurer to add gold to
    /// @param amount: Amount of gold to add to the adventurer
    function increaseGold(Adventurer memory adventurer, uint16 amount) external pure {
        uint16 newAmount = adventurer.gold + amount;
        if (newAmount > AdventurerConstants.MAX_GOLD) {
            adventurer.gold = AdventurerConstants.MAX_GOLD;
        } else {
            adventurer.gold = newAmount;
        }
    }


    /// @notice Increases the adventurer's experience points by the given value and returns the previous and new level
    /// @param adventurer: Adventurer to add experience points to
    /// @param amount: Amount of experience points to add to the adventurer
    /// @return A tuple containing the adventurer's level before and after the XP addition
    function increaseAdventurerXp(
        Adventurer memory adventurer,
        uint16 amount
    ) external pure returns (uint8, uint8) {
        uint8 previousLevel = getLevel(adventurer);
        uint16 newAmount = adventurer.xp + amount;

        if (newAmount > AdventurerConstants.MAX_ADVENTURER_XP) {
            adventurer.xp = AdventurerConstants.MAX_ADVENTURER_XP;
        } else {
            adventurer.xp = newAmount;
        }

        uint8 newLevel = getLevel(adventurer);
        if (newLevel > previousLevel) {
            // adventurer gains stat upgrade points each level up
            uint8 statUpgradePoints = newLevel - previousLevel;
            increaseStatUpgradesAvailable(adventurer, statUpgradePoints);
        }

        // return the previous and new levels
        return (previousLevel, newLevel);
    }

    /// @notice Grants stat upgrades to the adventurer
    /// @param adventurer: Adventurer to add stat upgrades to
    /// @param amount: Amount of stat upgrades to add to the adventurer
    function increaseStatUpgradesAvailable(
        Adventurer memory adventurer,
        uint8 amount
    ) public pure {
        uint8 newAmount = adventurer.statUpgradesAvailable + amount;
        if (newAmount > AdventurerConstants.MAX_STAT_UPGRADES_AVAILABLE) {
            adventurer.statUpgradesAvailable = AdventurerConstants
                .MAX_STAT_UPGRADES_AVAILABLE;
        } else {
            adventurer.statUpgradesAvailable = newAmount;
        }
    }

    /// @notice Determines if a level up resulted in item specials being unlocked
    /// @param previousLevel: the level of the item before the level up
    /// @param newLevel: the level of the item after the level up
    function unlockedSpecials(
        uint8 previousLevel,
        uint8 newLevel
    ) external pure returns (bool suffix, bool prefixes) {
        if (previousLevel < 15 && newLevel >= 19) {
            return (true, true);
        } else if (
            previousLevel < LootSettings.SUFFIX_UNLOCK_GREATNESS &&
            newLevel >= LootSettings.SUFFIX_UNLOCK_GREATNESS
        ) {
            return (true, false);
        } else if (previousLevel < 19 && newLevel >= 19) {
            return (false, true);
        } else {
            return (false, false);
        }
    }

    /// @notice Calculates the bonus luck provided by the jewelry
    /// @param item: Item to calculate bonus luck for
    /// @return The amount of bonus luck, or 0 if the item does not provide a luck bonus
    function jewelryBonusLuck(
        ItemLib.Item memory item
    ) internal pure returns (uint8) {
        if (item.id == ItemId.SilverRing) {
            return
                item.getGreatness() *
                AdventurerConstants.SILVER_RING_LUCK_BONUS_PER_GREATNESS;
        } else {
            return 0;
        }
    }

    /// @notice Calculates the gold bonus provided by the jewelry
    /// @param item: Item to calculate gold bonus for
    /// @param baseGoldAmount: Base gold amount before the jewelry bonus is applied
    /// @return The amount of bonus gold, or 0 if the item does not provide a gold bonus
    function jewelryGoldBonus(
        ItemLib.Item memory item,
        uint16 baseGoldAmount
    ) external pure returns (uint16) {
        if (item.id == ItemId.GoldRing) {
            return
                (baseGoldAmount *
                    AdventurerConstants.JEWELRY_BONUS_BEAST_GOLD_PERCENT *
                    item.getGreatness()) / 100;
        } else {
            return 0;
        }
    }

    /// @notice Calculates the bonus damage provided by the jewelry when the attacker's
    /// weapon name matches the beast's name
    /// @param item: Item to calculate name match bonus damage for
    /// @param baseDamage: Base damage amount before the jewelry bonus is applied
    /// @return The amount of bonus damage, or 0 if the item does not provide a name match damage bonus
    function nameMatchBonusDamage(
        ItemLib.Item memory item,
        uint16 baseDamage
    ) internal pure returns (uint16) {
        if (item.id == ItemId.PlatinumRing) {
            return
                (baseDamage *
                    AdventurerConstants
                        .JEWELRY_BONUS_NAME_MATCH_PERCENT_PER_GREATNESS *
                    item.getGreatness()) / 100;
        } else {
            return 0;
        }
    }

    /// @notice Calculates the bonus damage provided by the jewelry for critical hits
    /// @param item: Item to calculate critical hit bonus damage for
    /// @param baseDamage: Base damage amount before the jewelry bonus is applied
    /// @return The amount of bonus damage, or 0 if the item does not provide a critical hit damage bonus
    function criticalHitBonusDamage(
        ItemLib.Item memory item,
        uint16 baseDamage
    ) internal pure returns (uint16) {
        if (item.id == ItemId.TitaniumRing) {
            return
                (baseDamage *
                    AdventurerConstants
                        .JEWELRY_BONUS_CRITICAL_HIT_PERCENT_PER_GREATNESS *
                    item.getGreatness()) / 100;
        } else {
            return 0;
        }
    }

    /// @notice Gets the adventurer's equipped items
    /// @param adventurer: Adventurer to get equipped items for
    /// @return Array<Item>: the adventurer's equipped items
    function getEquippedItems(
        Adventurer memory adventurer
    ) external pure returns (ItemLib.Item[] memory) {
        ItemLib.Item[] memory equippedItems = new ItemLib.Item[](8);
        uint8 count = 0;

        if (adventurer.equipment.weapon.id != 0) {
            equippedItems[count++] = adventurer.equipment.weapon;
        }
        if (adventurer.equipment.chest.id != 0) {
            equippedItems[count++] = adventurer.equipment.chest;
        }
        if (adventurer.equipment.head.id != 0) {
            equippedItems[count++] = adventurer.equipment.head;
        }
        if (adventurer.equipment.waist.id != 0) {
            equippedItems[count++] = adventurer.equipment.waist;
        }
        if (adventurer.equipment.foot.id != 0) {
            equippedItems[count++] = adventurer.equipment.foot;
        }
        if (adventurer.equipment.hand.id != 0) {
            equippedItems[count++] = adventurer.equipment.hand;
        }
        if (adventurer.equipment.neck.id != 0) {
            equippedItems[count++] = adventurer.equipment.neck;
        }
        if (adventurer.equipment.ring.id != 0) {
            equippedItems[count++] = adventurer.equipment.ring;
        }

        ItemLib.Item[] memory resultEquippedItems = new ItemLib.Item[](count);
        for (uint8 i = 0; i < count; i++) {
            resultEquippedItems[i] = equippedItems[i];
        }

        return resultEquippedItems;
    }

    /// @notice Checks if the adventurer can explore
    /// @param adventurer: Adventurer to check if they can explore
    /// @return bool: True if the adventurer can explore, false if not
    function canExplore(
        Adventurer memory adventurer
    ) external pure returns (bool) {
        return (adventurer.health != 0 &&
            adventurer.beastHealth == 0 &&
            adventurer.statUpgradesAvailable == 0 &&
            !adventurer.awaitingItemSpecials);
    }

    /// @notice Executes an attack from an Adventurer to a Beast.
    ///
    /// @dev The function calculates the damage dealt to the Beast using a combination
    /// of the adventurer's weapon, stats, jewelry bonuses, and entropy to influence
    /// critical hits. Note: Beasts do not have strength in this version.
    ///
    /// @param adventurer The Adventurer executing the attack.
    /// @param weaponCombatSpec Combat specifications of the weapon being used.
    /// @param beast The Beast that is being attacked.
    /// @param critHitRnd A u8 random value used to determine if attack is crit hit
    ///
    /// @return Returns a CombatResult object containing the details of the attack's
    /// outcome.
    function attack(
        Adventurer memory adventurer,
        CombatSpec memory weaponCombatSpec,
        Beast memory beast,
        uint8 critHitRnd
    ) external pure returns (CombatResult memory) {
        // no strength for beasts in this version
        uint8 beastStrength = 0;

        // calculate attack damage
        CombatResult memory combatResults = CombatLib.calculateDamage(
            weaponCombatSpec,
            beast.combatSpec,
            AdventurerConstants.MINIMUM_DAMAGE_TO_BEASTS,
            adventurer.stats.strength,
            beastStrength,
            adventurer.stats.luck,
            critHitRnd
        );

        // get jewelry bonus for name match damage
        uint16 nameMatchJewelryBonus = nameMatchBonusDamage(
            adventurer.equipment.ring,
            combatResults.weaponSpecialBonus
        );

        // get jewelry bonus for critical hit damage
        uint16 criticalHitJewelryBonus = criticalHitBonusDamage(
            adventurer.equipment.ring,
            combatResults.criticalHitBonus
        );

        // add jewelry bonus damage to combat results
        combatResults.totalDamage +=
            nameMatchJewelryBonus +
            criticalHitJewelryBonus;

        // return result
        return combatResults;
    }

    /// @notice Defend against a beast attack
    /// @param adventurer: Adventurer to defend against a beast attack
    /// @param beast: Beast to defend against
    /// @param armor: Armor item the adventurer is using
    /// @param armorSpecials: Special attributes associated with the armor
    /// @param critHitRnd: A u32 random value used to determine if attack is crit hit
    /// @param isAmbush: Whether the attack is an ambush
    /// @return A tuple containing the combat result and jewelry armor bonus
    function defend(
        Adventurer memory adventurer,
        Beast memory beast,
        ItemLib.Item memory armor,
        SpecialPowers memory armorSpecials,
        uint8 critHitRnd,
        bool isAmbush
    ) external pure returns (CombatResult memory, uint16) {
        // adventurer strength isn't used for defense
        uint8 attackerStrength = 0;
        uint8 beastStrength = 0;

        // get armor details
        Loot memory armorDetails = LootLib.getItem(armor.id);

        // get combat spec for armor
        CombatSpec memory armorCombatSpec = CombatSpec({
            tier: armorDetails.tier,
            itemType: armorDetails.itemType,
            level: armor.getGreatness(),
            specials: armorSpecials
        });

        uint8 criticalHitChance = BeastLib.getCriticalHitChance(
            getLevel(adventurer),
            isAmbush
        );

        // calculate damage
        CombatResult memory combatResult = CombatLib.calculateDamage(
            beast.combatSpec,
            armorCombatSpec,
            AdventurerConstants.MINIMUM_DAMAGE_FROM_BEASTS,
            attackerStrength,
            beastStrength,
            criticalHitChance,
            critHitRnd
        );

        // get jewelry armor bonus
        uint16 jewelryArmorBonus = getJewelryArmorBonus(
            adventurer.equipment.neck,
            armorDetails.itemType,
            combatResult.baseArmor
        );

        // adjust combat result for jewelry armor bonus
        if (
            combatResult.totalDamage >
            (jewelryArmorBonus + AdventurerConstants.MINIMUM_DAMAGE_FROM_BEASTS)
        ) {
            combatResult.totalDamage -= jewelryArmorBonus;
        } else {
            combatResult.totalDamage = AdventurerConstants
                .MINIMUM_DAMAGE_FROM_BEASTS;
        }

        // return combatResult and jewelryArmorBonus
        return (combatResult, jewelryArmorBonus);
    }

    /// @notice Get a random obstacle based on adventurer's level and two seeds.
    /// @param adventurerLevel The level of the adventurer.
    /// @param idSeed A random value used to determine the obstacle id.
    /// @param levelSeed A random value used to determine the obstacle level.
    /// @return The generated obstacle.
    function getRandomObstacle(uint8 adventurerLevel, uint32 idSeed, uint16 levelSeed) external pure returns (Obstacle memory) {
        uint8 id = ObstacleLib.getRandomId(idSeed);
        uint16 level = CombatLib.getRandomLevel(adventurerLevel, levelSeed);

        // obstacles do not receive special powers in Loot Survivor
        SpecialPowers memory specials = SpecialPowers(0, 0, 0);

        CombatSpec memory combatSpec = CombatSpec({
            tier: ObstacleLib.getTier(id),
            itemType: ObstacleLib.getType(id),
            level: level,
            specials: specials
        });

        return Obstacle({
            id: id,
            combatSpec: combatSpec
        });
    }

    /// @notice Calculate damage from an obstacle on an adventurer
    /// @param self The adventurer.
    /// @param obstacle The obstacle the adventurer is encountering.
    /// @param armor The armor item the obstacle hits.
    /// @param criticalHitRnd A u8 random value used to determine if attack is a critical hit
    /// @return A tuple containing the combat result and jewelry armor bonus.
    function getObstacleDamage(
        Adventurer memory self,
        Obstacle memory obstacle,
        ItemLib.Item memory armor,
        uint8 criticalHitRnd
    ) external pure returns (CombatResult memory, uint16) {
        // adventurer strength isn't used for obstacle encounters
        uint8 attackerStrength = 0;
        uint8 beastStrength = 0;

        // get armor details
        Loot memory armorDetails = LootLib.getItem(armor.id);

        // get combat spec for armor, no need to fetch armor specials since they don't apply to obstacles
        CombatSpec memory armorCombatSpec = CombatSpec({
            tier: armorDetails.tier,
            itemType: armorDetails.itemType,
            level: uint8(armor.getGreatness()),
            specials: SpecialPowers({ special1: 0, special2: 0, special3: 0 })
        });

        uint8 criticalHitChance = getDynamicCriticalHitChance(getLevel(self));

        // calculate damage
        CombatResult memory combatResult = CombatLib.calculateDamage(
            obstacle.combatSpec,
            armorCombatSpec,
            AdventurerConstants.MINIMUM_DAMAGE_FROM_OBSTACLES,
            attackerStrength,
            beastStrength,
            criticalHitChance,
            criticalHitRnd
        );

        // get jewelry armor bonus
        uint16 jewelryArmorBonus = getJewelryArmorBonus(
            self.equipment.neck,
            armorDetails.itemType,
            combatResult.baseArmor
        );

        // adjust damage for jewelry armor bonus
        if (combatResult.totalDamage > (jewelryArmorBonus + AdventurerConstants.MINIMUM_DAMAGE_FROM_OBSTACLES)) {
            combatResult.totalDamage -= jewelryArmorBonus;
        } else {
            combatResult.totalDamage = AdventurerConstants.MINIMUM_DAMAGE_FROM_OBSTACLES;
        }

        // return combat_result and jewelry_armor_bonus
        return (combatResult, jewelryArmorBonus);
    }

    /// @notice Get the dynamic critical hit chance for an adventurer
    /// @param level: The level of the adventurer
    /// @return The dynamic critical hit chance
    function getDynamicCriticalHitChance(
        uint8 level
    ) public pure returns (uint8) {
        uint8 chance = level *
            AdventurerConstants.CRITICAL_HIT_LEVEL_MULTIPLIER;
        if (chance > 100) {
            return 100;
        } else {
            return chance;
        }
    }

    /// Jewelry Armor Bonus Calculation
    /// @notice Calculate the bonus provided by a jewelry item to a particular armor type.
    ///
    /// @dev The function uses a matching system to determine if a particular jewelry item
    /// (like an amulet, pendant, or necklace) provides a bonus to a given armor type.
    /// The bonus is computed by multiplying the base armor value with the greatness of
    /// the jewelry and a constant bonus factor.
    ///
    /// @param item The jewelry item under consideration.
    /// @param armorType The type of armor to which the jewelry may or may not provide a bonus.
    /// @param baseArmor The base armor value to which the bonus would be applied if applicable.
    ///
    /// @return The bonus armor value provided by the jewelry to the armor. Returns 0 if no bonus.
    function getJewelryArmorBonus(
        ItemLib.Item memory item,
        ItemType armorType,
        uint16 baseArmor
    ) internal pure returns (uint16) {
        // qualify no bonus outcomes and return 0
        if (
            armorType == ItemType.None ||
            armorType == ItemType.Necklace ||
            armorType == ItemType.Ring
        ) {
            return 0;
        }
        if (armorType == ItemType.Magic_or_Cloth && item.id != ItemId.Amulet) {
            return 0;
        }
        if (armorType == ItemType.Blade_or_Hide && item.id != ItemId.Pendant) {
            return 0;
        }
        if (armorType == ItemType.Bludgeon_or_Metal && item.id != ItemId.Necklace) {
            return 0;
        }

        // if execution reaches here, the necklace provides a bonus for the armor type
        return
            (baseArmor *
                item.getGreatness() *
                AdventurerConstants.NECKLACE_ARMOR_BONUS) / 100;
    }

    /// @notice Get the maximum health for an adventurer
    /// @param stats: The stats of the adventurer
    /// @return The maximum health for the adventurer
    function getMaxHealth(
        StatsLib.Stats memory stats
    ) public pure returns (uint16) {
        uint16 vitalityHealthBoost = stats.vitality *
            AdventurerConstants.HEALTH_INCREASE_PER_VITALITY;
        uint16 newMaxHealth = AdventurerConstants.STARTING_HEALTH +
            vitalityHealthBoost;

        if (newMaxHealth > AdventurerConstants.MAX_ADVENTURER_HEALTH) {
            return AdventurerConstants.MAX_ADVENTURER_HEALTH;
        } else {
            return newMaxHealth;
        }
    }

    /// @notice Apply the vitality health boost to the adventurer
    /// @param adventurer: The adventurer
    /// @param vitality: The vitality of the adventurer
    function applyVitalityHealthBoost(
        Adventurer memory adventurer,
        uint8 vitality
    ) external pure {
        increaseHealth(
            adventurer,
            AdventurerConstants.VITALITY_INSTANT_HEALTH_BONUS * vitality
        );
    }

    /// @notice Increment the battle action count
    /// @param adventurer: The adventurer
    function incrementBattleActionCount(Adventurer memory adventurer) external pure {
        if (adventurer.battleActionCount < type(uint8).max) {
            adventurer.battleActionCount += 1;
        } else {
            adventurer.battleActionCount = 0;
        }
    }

    /// getRandomExplore
    /// @notice gets random explore based on provided entropy
    /// @param seed: the seed used to generate a random explore
    /// @return ExploreResult: a random explore enum with the result
    function getRandomExplore(uint8 seed) external pure returns (ExploreResult) {
        uint8 result = seed % 3;
        if (result == 0) {
            return ExploreResult.Beast;
        } else if (result == 1) {
            return ExploreResult.Obstacle;
        } else {
            return ExploreResult.Discovery;
        }
    }

    /// getAttackLocation
    /// @notice determines a random attack location based on the provided entropy
    /// @param seed: the seed used to generate a random attack location
    /// @return Slot: a Slot type which represents the randomly determined attack location
    function getAttackLocation(uint8 seed) external pure returns (Slot) {
        uint8 slot = seed % 5;
        if (slot == 0) {
            return Slot.Chest;
        } else if (slot == 1) {
            return Slot.Head;
        } else if (slot == 2) {
            return Slot.Waist;
        } else if (slot == 3) {
            return Slot.Foot;
        } else if (slot == 4) {
            return Slot.Hand;
        } else {
            revert SlotOutOfRange();
        }
    }

    /// @notice Gets the vitality boost from an item suffix
    /// @param suffix: suffix of item
    /// @return u8: vitality boost
    function getVitalityItemBoost(uint8 suffix) internal pure returns (uint8) {
        if (suffix == ItemSuffix.of_Power) {
            return 0;
        } else if (suffix == ItemSuffix.of_Giant) {
            return 3;
        } else if (suffix == ItemSuffix.of_Titans) {
            return 0;
        } else if (suffix == ItemSuffix.of_Skill) {
            return 0;
        } else if (suffix == ItemSuffix.of_Perfection) {
            return 1;
        } else if (suffix == ItemSuffix.of_Brilliance) {
            return 0;
        } else if (suffix == ItemSuffix.of_Enlightenment) {
            return 0;
        } else if (suffix == ItemSuffix.of_Protection) {
            return 2;
        } else if (suffix == ItemSuffix.of_Anger) {
            return 0;
        } else if (suffix == ItemSuffix.of_Rage) {
            return 0;
        } else if (suffix == ItemSuffix.of_Fury) {
            return 1;
        } else if (suffix == ItemSuffix.of_Vitriol) {
            return 0;
        } else if (suffix == ItemSuffix.of_the_Fox) {
            return 0;
        } else if (suffix == ItemSuffix.of_Detection) {
            return 0;
        } else if (suffix == ItemSuffix.of_Reflection) {
            return 0;
        } else if (suffix == ItemSuffix.of_the_Twins) {
            return 0;
        } else {
            return 0;
        }
    }

    /// getBattleRandomness
    /// @notice gets randomness for adventurer for use during battles
    /// @param xp: adventurer xp
    /// @param battleActionCount: adventurer battle action count
    /// @param levelSeed: level seed
    /// @return (uint8, uint8, uint8, uint8): tuple of randomness
    function getBattleRandomness(uint16 xp, uint8 battleActionCount, uint64 levelSeed) external pure returns (uint8, uint8, uint8, uint8)
    {
        // TODO: This is not converted as it. Review later.
        bytes32 hash = keccak256(abi.encodePacked(xp, levelSeed, battleActionCount));
        uint32 rnd1Uint32 = uint256ToUint32(uint256(hash));
        return uint32ToUint8s(rnd1Uint32);
    }

    /// getRandomness
    /// @notice gets randomness for adventurer for use in other places
    /// @param adventurerXp: adventurer xp
    /// @param levelSeed: level seed
    /// @return (uint32, uint32, uint16, uint16, uint8, uint8, uint8, uint8): tuple of randomness
    function getRandomness(uint16 adventurerXp, uint64 levelSeed) external pure returns (uint32, uint32, uint16, uint16, uint8, uint8, uint8, uint8)
    {
        // TODO: This is not converted as it. Review later.
        bytes32 hash = keccak256(abi.encodePacked(adventurerXp, levelSeed));
        (uint64 rnd1Uint64, uint64 rnd2Uint64) = uint256ToTwoUint64(uint256(hash));
        (uint32 rnd1Uint32, uint32 rnd2Uint32, uint32 rnd3Uint32, uint32 rnd4Uint32) = splitTwoUint64(rnd1Uint64, rnd2Uint64);
        (uint16 rnd1Uint16, uint16 rnd2Uint16,,) = splitUint32s(rnd3Uint32, rnd4Uint32);
        (uint8 rnd1Uint8, uint8 rnd2Uint8, uint8 rnd3Uint8, uint8 rnd4Uint8) = splitUint16s(rnd1Uint16, rnd2Uint16);
        return (rnd1Uint32, rnd2Uint32, rnd1Uint16, rnd2Uint16, rnd1Uint8, rnd2Uint8, rnd3Uint8, rnd4Uint8);
    }

    /// @notice Converts a uint256 to two u64s
    /// @param value: The uint256 value to convert
    /// @return (uint64, uint64): The two uint64s
    function uint256ToTwoUint64(uint256 value) internal pure returns (uint64, uint64) {
        uint128 low = uint128(value);
        return (uint64(low / AdventurerConstants.TWO_POW_64_NZ), uint64(low % AdventurerConstants.TWO_POW_64_NZ));
    }

    /// @notice Converts a uint256 to a uint32
    /// @param value: The uint256 value to convert
    /// @return uint32: The uint32 value
    function uint256ToUint32(uint256 value) internal pure returns (uint32) {
        return uint32(value % AdventurerConstants.TWO_POW_32_NZ);
    }

    /// @notice Splits a uint64 into two uint32s
    /// @param value1: The first uint64 value
    /// @param value2: The second uint64 value
    /// @return (uint32, uint32, uint32, uint32): The four uint32 values
    function splitTwoUint64(uint64 value1, uint64 value2) internal pure returns (uint32, uint32, uint32, uint32) {
        return (
            uint32(value1 / AdventurerConstants.TWO_POW_32_NZ),
            uint32(value1 % AdventurerConstants.TWO_POW_32_NZ),
            uint32(value2 / AdventurerConstants.TWO_POW_32_NZ),
            uint32(value2 % AdventurerConstants.TWO_POW_32_NZ)
        );
    }

    /// @notice Converts a uint32 to four uint8s
    /// @param value: The uint32 value to convert
    /// @return (uint8, uint8, uint8, uint8): The four uint8 values
    function uint32ToUint8s(uint32 value) internal pure returns (uint8, uint8, uint8, uint8) {
        uint16 rnd1Uint16 = uint16(value / AdventurerConstants.TWO_POW_16_NZ);
        uint16 rnd2Uint16 = uint16(value % AdventurerConstants.TWO_POW_16_NZ);
        return (
            uint8(rnd1Uint16 / AdventurerConstants.TWO_POW_8_NZ_U16),
            uint8(rnd1Uint16 % AdventurerConstants.TWO_POW_8_NZ_U16),
            uint8(rnd2Uint16 / AdventurerConstants.TWO_POW_8_NZ_U16),
            uint8(rnd2Uint16 % AdventurerConstants.TWO_POW_8_NZ_U16)
        );
    }

    /// @notice Splits a uint32 into four u16s
    /// @param value1: The first uint32 value
    /// @param value2: The second uint32 value
    /// @return (uint16, uint16, uint16, uint16): The four uint16 values
    function splitUint32s(uint32 value1, uint32 value2) internal pure returns (uint16, uint16, uint16, uint16) {
        return (
            uint16(value1 / AdventurerConstants.TWO_POW_16_NZ),
            uint16(value1 % AdventurerConstants.TWO_POW_16_NZ),
            uint16(value2 / AdventurerConstants.TWO_POW_16_NZ),
            uint16(value2 % AdventurerConstants.TWO_POW_16_NZ)
        );
    }

    /// @notice Splits a uint16 into four u8s
    /// @param value1: The first uint16 value
    /// @param value2: The second uint16 value
    /// @return (uint8, uint8, uint8, uint8): The four uint8 values
    function splitUint16s(uint16 value1, uint16 value2) internal pure returns (uint8, uint8, uint8, uint8) {
        return (
            uint8(value1 / AdventurerConstants.TWO_POW_8_NZ_U16),
            uint8(value1 % AdventurerConstants.TWO_POW_8_NZ_U16),
            uint8(value2 / AdventurerConstants.TWO_POW_8_NZ_U16),
            uint8(value2 % AdventurerConstants.TWO_POW_8_NZ_U16)
        );
    }

    /// @notice Gets simple entropy for adventurer
    /// @param adventurerXp: adventurer xp
    /// @param adventurerId: adventurer id
    /// @return uint256: poseidon hash based on xp and adventurer id
    function getSimpleEntropy(uint16 adventurerXp, uint256 adventurerId) public pure returns (uint256) {
        return uint256(keccak256(abi.encodePacked(adventurerXp, adventurerId)));
    }

    function applyHealthBoostFromVitalityUnlock(Adventurer memory adventurer, SpecialPowers memory itemSpecials) external {
        // get the vitality boost for the special
        uint8 vitBoost = getVitalityItemBoost(itemSpecials.special1);

        // if the special provides a vitality boost
        if (vitBoost != 0) {
            // adventurer gains health
            uint16 healthAmount = vitBoost * AdventurerConstants.VITALITY_INSTANT_HEALTH_BONUS;
            increaseHealth(adventurer, healthAmount);
        }
    }
}