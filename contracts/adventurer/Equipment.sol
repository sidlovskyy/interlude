// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../combat/CombatTypes.sol";
import "../combat/CombatLib.sol";

import "../loot/LootLib.sol";
import "../loot/LootConstants.sol";

import {ItemLib} from "./Item.sol";
import {StatsLib} from "./Stats.sol";

library EquipmentLib {
    using ItemLib for ItemLib.Item;
    using StatsLib for StatsLib.Stats;

    error ItemNotEquippedError();
    error InvalidSlotError();

    error ItemIsNotWeaponError();
    error ItemIsNotChestArmorError();
    error ItemIsNotHeadArmorError();
    error ItemIsNotWaistArmorError();
    error ItemIsNotFootArmorError();
    error ItemIsNotHandArmorError();
    error ItemIsNotNecklaceError();
    error ItemIsNotRingError();

    /// @notice The Equipment struct
    /// @dev The equipment struct is used to store the adventurer's equipment
    /// @dev The equipment struct is packed into a felt252
    struct Equipment {
        ItemLib.Item weapon;
        ItemLib.Item chest;
        ItemLib.Item head;
        ItemLib.Item waist;
        ItemLib.Item foot;
        ItemLib.Item hand;
        ItemLib.Item neck;
        ItemLib.Item ring;
    }

    struct ItemLeveledUp {
        uint8 itemId;
        uint8 previousLevel;
        uint8 newLevel;
        bool suffixUnlocked;
        bool prefixesUnlocked;
        SpecialPowers specials;
    }

    /// @notice Creates a new Equipment
    /// @return Equipment: The new Equipment
    function newEquipment() external pure returns (Equipment memory) {
        return
            Equipment({
                weapon: ItemLib.Item({id: 0, xp: 0}),
                chest: ItemLib.Item({id: 0, xp: 0}),
                head: ItemLib.Item({id: 0, xp: 0}),
                waist: ItemLib.Item({id: 0, xp: 0}),
                foot: ItemLib.Item({id: 0, xp: 0}),
                hand: ItemLib.Item({id: 0, xp: 0}),
                neck: ItemLib.Item({id: 0, xp: 0}),
                ring: ItemLib.Item({id: 0, xp: 0})
            });
    }

    /// @notice Equips an item to the adventurer
    /// @param self: The Equipment to equip the item to
    /// @param item: The item to equip
    function equip(Equipment memory self, ItemLib.Item memory item) external pure {
        Slot slot = LootLib.getSlot(item.id);
        if (slot == Slot.Weapon) {
            equipWeapon(self, item);
        } else if (slot == Slot.Chest) {
            equipChestArmor(self, item);
        } else if (slot == Slot.Head) {
            equipHeadArmor(self, item);
        } else if (slot == Slot.Waist) {
            equipWaistArmor(self, item);
        } else if (slot == Slot.Foot) {
            equipFootArmor(self, item);
        } else if (slot == Slot.Hand) {
            equipHandArmor(self, item);
        } else if (slot == Slot.Neck) {
            equipNecklace(self, item);
        } else if (slot == Slot.Ring) {
            equipRing(self, item);
        }
    }

    /// @notice Equips a weapon to the adventurer
    /// @param self: The Equipment to equip the weapon to
    /// @param item: The weapon to equip
    function equipWeapon(
        Equipment memory self,
        ItemLib.Item memory item
    ) internal pure {
        if (LootLib.getSlot(item.id) != Slot.Weapon)
            revert ItemIsNotWeaponError();
        self.weapon = item;
    }

    /// @notice Equips a chest armor to the adventurer
    /// @param self: The Equipment to equip the chest armor to
    /// @param item: The chest armor to equip
    function equipChestArmor(
        Equipment memory self,
        ItemLib.Item memory item
    ) internal pure {
        if (LootLib.getSlot(item.id) != Slot.Chest)
            revert ItemIsNotChestArmorError();
        self.chest = item;
    }

    /// @notice Equips a head armor to the adventurer
    /// @param self: The Equipment to equip the head armor to
    /// @param item: The head armor to equip
    function equipHeadArmor(
        Equipment memory self,
        ItemLib.Item memory item
    ) internal pure {
        if (LootLib.getSlot(item.id) != Slot.Head)
            revert ItemIsNotHeadArmorError();
        self.head = item;
    }

    /// @notice Equips a waist armor to the adventurer
    /// @param self: The Equipment to equip the waist armor to
    /// @param item: The waist armor to equip
    function equipWaistArmor(
        Equipment memory self,
        ItemLib.Item memory item
    ) internal pure {
        if (LootLib.getSlot(item.id) != Slot.Waist)
            revert ItemIsNotWaistArmorError();
        self.waist = item;
    }

    /// @notice Equips a foot armor to the adventurer
    /// @param self: The Equipment to equip the foot armor to
    /// @param item: The foot armor to equip
    function equipFootArmor(
        Equipment memory self,
        ItemLib.Item memory item
    ) internal pure {
        if (LootLib.getSlot(item.id) != Slot.Foot)
            revert ItemIsNotFootArmorError();
        self.foot = item;
    }

    /// @notice Equips a hand armor to the adventurer
    /// @param self: The Equipment to equip the hand armor to
    /// @param item: The hand armor to equip
    function equipHandArmor(
        Equipment memory self,
        ItemLib.Item memory item
    ) internal pure {
        if (LootLib.getSlot(item.id) != Slot.Hand)
            revert ItemIsNotHandArmorError();
        self.hand = item;
    }

    /// @notice Equips a necklace to the adventurer
    /// @param self: The Equipment to equip the necklace to
    /// @param item: The necklace to equip
    function equipNecklace(
        Equipment memory self,
        ItemLib.Item memory item
    ) internal pure {
        if (LootLib.getSlot(item.id) != Slot.Neck)
            revert ItemIsNotNecklaceError();
        self.neck = item;
    }

    /// @notice Equips a ring to the adventurer
    /// @param self: The Equipment to equip the ring to
    /// @param item: The ring to equip
    function equipRing(
        Equipment memory self,
        ItemLib.Item memory item
    ) internal pure {
        if (LootLib.getSlot(item.id) == Slot.Ring)
            revert ItemIsNotRingError();
        self.ring = item;
    }

    /// @notice Drops an item from the adventurer
    /// @param self: The Equipment to drop the item from
    /// @param itemId: The ID of the item to drop
    function drop(Equipment memory self, uint8 itemId) external pure {
        if (self.weapon.id == itemId) {
            self.weapon.id = 0;
            self.weapon.xp = 0;
        } else if (self.chest.id == itemId) {
            self.chest.id = 0;
            self.chest.xp = 0;
        } else if (self.head.id == itemId) {
            self.head.id = 0;
            self.head.xp = 0;
        } else if (self.waist.id == itemId) {
            self.waist.id = 0;
            self.waist.xp = 0;
        } else if (self.foot.id == itemId) {
            self.foot.id = 0;
            self.foot.xp = 0;
        } else if (self.hand.id == itemId) {
            self.hand.id = 0;
            self.hand.xp = 0;
        } else if (self.neck.id == itemId) {
            self.neck.id = 0;
            self.neck.xp = 0;
        } else if (self.ring.id == itemId) {
            self.ring.id = 0;
            self.ring.xp = 0;
        } else {
            revert ItemNotEquippedError();
        }
    }

    /// @notice Increases the xp of an item at a given slot
    /// @param self: The Equipment to increase the item xp for
    /// @param slot: The Slot to increase the item xp for
    /// @param amount: The amount of xp to increase the item by
    /// @return (uint8, uint8): a tuple containing the previous and new level of the item
    function increaseItemXPAtSlot(
        Equipment memory self,
        Slot slot,
        uint16 amount
    ) external pure returns (uint8, uint8) {
        ItemLib.Item memory item;
        if (slot == Slot.Weapon) {
            item = self.weapon;
        } else if (slot == Slot.Chest) {
            item = self.chest;
        } else if (slot == Slot.Head) {
            item = self.head;
        } else if (slot == Slot.Waist) {
            item = self.waist;
        } else if (slot == Slot.Foot) {
            item = self.foot;
        } else if (slot == Slot.Hand) {
            item = self.hand;
        } else if (slot == Slot.Neck) {
            item = self.neck;
        } else if (slot == Slot.Ring) {
            item = self.ring;
        } else {
            revert InvalidSlotError();
        }
        return item.increaseXp(amount);
    }

    /// @notice Checks if the adventurer has any items with special names
    /// @param self: The Equipment to check for item specials
    /// @return bool: True if equipment has item specials, false otherwise
    function hasSpecials(Equipment memory self) external pure returns (bool) {
        return (self.weapon.getGreatness() >=
            LootSettings.SUFFIX_UNLOCK_GREATNESS ||
            self.chest.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS ||
            self.head.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS ||
            self.waist.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS ||
            self.foot.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS ||
            self.hand.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS ||
            self.neck.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS ||
            self.ring.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS);
    }

    /// @notice Gets stat boosts based on item specials
    /// @param self: The Equipment to get stat boosts for
    /// @param specialsSeed: The seed to use for generating item specials
    /// @return Stats: The stat boosts for the equipment
    function getStatBoosts(
        Equipment memory self,
        uint16 specialsSeed
    ) external pure returns (StatsLib.Stats memory) {
        StatsLib.Stats memory stats = StatsLib.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            charisma: 0,
            intelligence: 0,
            wisdom: 0,
            luck: 0
        });

        if (
            self.weapon.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS
        ) {
            stats.applySuffixBoost(
                LootLib.getSuffix(self.weapon.id, specialsSeed)
            );
        }
        if (self.chest.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            stats.applySuffixBoost(
                LootLib.getSuffix(self.chest.id, specialsSeed)
            );
        }
        if (self.head.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            stats.applySuffixBoost(
                LootLib.getSuffix(self.head.id, specialsSeed)
            );
        }
        if (self.waist.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            stats.applySuffixBoost(
                LootLib.getSuffix(self.waist.id, specialsSeed)
            );
        }
        if (self.foot.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            stats.applySuffixBoost(
                LootLib.getSuffix(self.foot.id, specialsSeed)
            );
        }
        if (self.hand.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            stats.applySuffixBoost(
                LootLib.getSuffix(self.hand.id, specialsSeed)
            );
        }
        if (self.neck.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            stats.applySuffixBoost(
                LootLib.getSuffix(self.neck.id, specialsSeed)
            );
        }
        if (self.ring.getGreatness() >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            stats.applySuffixBoost(
                LootLib.getSuffix(self.ring.id, specialsSeed)
            );
        }
        return stats;
    }

    /// @notice Gets the item at a given item slot
    /// @param equipment: Equipment to check
    /// @param slot: Slot to check
    /// @return Item: Item at slot
    function getItemAtSlot(
        Equipment memory equipment,
        Slot slot
    ) external pure returns (ItemLib.Item memory) {
        if (slot == Slot.None) return ItemLib.Item({id: 0, xp: 0});
        if (slot == Slot.Weapon) return equipment.weapon;
        if (slot == Slot.Chest) return equipment.chest;
        if (slot == Slot.Head) return equipment.head;
        if (slot == Slot.Waist) return equipment.waist;
        if (slot == Slot.Foot) return equipment.foot;
        if (slot == Slot.Hand) return equipment.hand;
        if (slot == Slot.Neck) return equipment.neck;
        if (slot == Slot.Ring) return equipment.ring;
        revert InvalidSlotError();
    }

    /// @notice Gets the item at a given item slot
    /// @param equipment: Equipment to check
    /// @param itemId: ID of the item to get
    /// @return Item: Item at slot, returns an empty item if the item is not found
    function getItem(
        Equipment memory equipment,
        uint8 itemId
    ) external pure returns (ItemLib.Item memory) {
        if (itemId == equipment.weapon.id) return equipment.weapon;
        if (itemId == equipment.chest.id) return equipment.chest;
        if (itemId == equipment.head.id) return equipment.head;
        if (itemId == equipment.waist.id) return equipment.waist;
        if (itemId == equipment.foot.id) return equipment.foot;
        if (itemId == equipment.hand.id) return equipment.hand;
        if (itemId == equipment.neck.id) return equipment.neck;
        if (itemId == equipment.ring.id) return equipment.ring;
        return ItemLib.Item({id: 0, xp: 0});
    }

    /// @notice Checks if an item slot is free for an adventurer
    /// @param equipment: Equipment to check
    /// @param item: Item to check
    /// @return bool: True if slot is free, false if not
    function isSlotFree(
        Equipment memory equipment,
        ItemLib.Item memory item
    ) external pure returns (bool) {
        return isSlotFreeItemId(equipment, item.id);
    }

    /// @notice Checks if an item slot is free for an adventurer
    /// @param equipment: Equipment to check
    /// @param itemId: ID of the item to check
    /// @return bool: True if slot is free, false if not
    function isSlotFreeItemId(
        Equipment memory equipment,
        uint8 itemId
    ) public pure returns (bool) {
        Slot slot = LootLib.getSlot(itemId);
        if (slot == Slot.None) return true;
        if (slot == Slot.Weapon && equipment.weapon.id == 0) return true;
        if (slot == Slot.Chest && equipment.chest.id == 0) return true;
        if (slot == Slot.Head && equipment.head.id == 0) return true;
        if (slot == Slot.Waist && equipment.waist.id == 0) return true;
        if (slot == Slot.Foot && equipment.foot.id == 0) return true;
        if (slot == Slot.Hand && equipment.hand.id == 0) return true;
        if (slot == Slot.Neck && equipment.neck.id == 0) return true;
        if (slot == Slot.Ring && equipment.ring.id == 0) return true;
        revert InvalidSlotError();
    }

    /// @notice Checks if the adventurer has a given item equipped
    /// @param equipment: Equipment to check if item is equipped
    /// @param itemId: Id of the item to check
    /// @return bool: True if the item is equipped, false if not
    function isEquipped(
        Equipment memory equipment,
        uint8 itemId
    ) external pure returns (bool) {
        if (equipment.weapon.id == itemId) {
            return true;
        } else if (equipment.chest.id == itemId) {
            return true;
        } else if (equipment.head.id == itemId) {
            return true;
        } else if (equipment.waist.id == itemId) {
            return true;
        } else if (equipment.foot.id == itemId) {
            return true;
        } else if (equipment.hand.id == itemId) {
            return true;
        } else if (equipment.neck.id == itemId) {
            return true;
        } else if (equipment.ring.id == itemId) {
            return true;
        } else {
            return false;
        }
    }

    /// @notice Generates item leveled up events
    /// @param equipment: adventurer equipment
    /// @param seed: seed for randomness
    /// @return ItemLeveledUp[]: array of item specials
    /// @dev this function is used immediately after receiving item specials entropy from VRF to let the client know the specials of the items that triggered the specials
    function getItemsLeveledUp(EquipmentLib.Equipment memory equipment, uint16 seed) external pure returns (ItemLeveledUp[] memory) {
        ItemLeveledUp[] memory itemsLeveledUp = new ItemLeveledUp[](8);
        uint8 itemsCount = 0;

        uint8 weaponLevel = CombatLib.getLevelFromXp(equipment.weapon.xp);
        if (weaponLevel >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            itemsLeveledUp[itemsCount++] = ItemLeveledUp({
                itemId: equipment.weapon.id,
                previousLevel: weaponLevel,
                newLevel: weaponLevel,
                suffixUnlocked: true,
                prefixesUnlocked: weaponLevel > LootSettings.PREFIXES_UNLOCK_GREATNESS,
                specials: SpecialPowers({
                special1: LootLib.getSuffix(equipment.weapon.id, seed),
                special2: LootLib.getPrefix1(equipment.weapon.id, seed),
                special3: LootLib.getPrefix2(equipment.weapon.id, seed)
            })
            });
        }

        uint8 chestLevel = CombatLib.getLevelFromXp(equipment.chest.xp);
        if (chestLevel >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            itemsLeveledUp[itemsCount++] = ItemLeveledUp({
                itemId: equipment.chest.id,
                previousLevel: chestLevel,
                newLevel: chestLevel,
                suffixUnlocked: true,
                prefixesUnlocked: chestLevel > LootSettings.PREFIXES_UNLOCK_GREATNESS,
                specials: SpecialPowers({
                special1: LootLib.getSuffix(equipment.chest.id, seed),
                special2: LootLib.getPrefix1(equipment.chest.id, seed),
                special3: LootLib.getPrefix2(equipment.chest.id, seed)
            })
            });
        }

        uint8 headLevel = CombatLib.getLevelFromXp(equipment.head.xp);
        if (headLevel >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            itemsLeveledUp[itemsCount++] = ItemLeveledUp({
                itemId: equipment.head.id,
                previousLevel: headLevel,
                newLevel: headLevel,
                suffixUnlocked: true,
                prefixesUnlocked: headLevel > LootSettings.PREFIXES_UNLOCK_GREATNESS,
                specials: SpecialPowers({
                special1: LootLib.getSuffix(equipment.head.id, seed),
                special2: LootLib.getPrefix1(equipment.head.id, seed),
                special3: LootLib.getPrefix2(equipment.head.id, seed)
            })
            });
        }

        uint8 waistLevel = CombatLib.getLevelFromXp(equipment.waist.xp);
        if (waistLevel >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            itemsLeveledUp[itemsCount++] = ItemLeveledUp({
                itemId: equipment.waist.id,
                previousLevel: waistLevel,
                newLevel: waistLevel,
                suffixUnlocked: true,
                prefixesUnlocked: waistLevel > LootSettings.PREFIXES_UNLOCK_GREATNESS,
                specials: SpecialPowers({
                special1: LootLib.getSuffix(equipment.waist.id, seed),
                special2: LootLib.getPrefix1(equipment.waist.id, seed),
                special3: LootLib.getPrefix2(equipment.waist.id, seed)
            })
            });
        }

        uint8 footLevel = CombatLib.getLevelFromXp(equipment.foot.xp);
        if (footLevel >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            itemsLeveledUp[itemsCount++] = ItemLeveledUp({
                itemId: equipment.foot.id,
                previousLevel: footLevel,
                newLevel: footLevel,
                suffixUnlocked: true,
                prefixesUnlocked: footLevel > LootSettings.PREFIXES_UNLOCK_GREATNESS,
                specials: SpecialPowers({
                special1: LootLib.getSuffix(equipment.foot.id, seed),
                special2: LootLib.getPrefix1(equipment.foot.id, seed),
                special3: LootLib.getPrefix2(equipment.foot.id, seed)
            })
            });
        }

        uint8 handLevel = CombatLib.getLevelFromXp(equipment.hand.xp);
        if (handLevel >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            itemsLeveledUp[itemsCount++] = ItemLeveledUp({
                itemId: equipment.hand.id,
                previousLevel: handLevel,
                newLevel: handLevel,
                suffixUnlocked: true,
                prefixesUnlocked: handLevel > LootSettings.PREFIXES_UNLOCK_GREATNESS,
                specials: SpecialPowers({
                special1: LootLib.getSuffix(equipment.hand.id, seed),
                special2: LootLib.getPrefix1(equipment.hand.id, seed),
                special3: LootLib.getPrefix2(equipment.hand.id, seed)
            })
            });
        }

        uint8 neckLevel = CombatLib.getLevelFromXp(equipment.neck.xp);
        if (neckLevel >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            itemsLeveledUp[itemsCount++] = ItemLeveledUp({
                itemId: equipment.neck.id,
                previousLevel: neckLevel,
                newLevel: neckLevel,
                suffixUnlocked: true,
                prefixesUnlocked: neckLevel > LootSettings.PREFIXES_UNLOCK_GREATNESS,
                specials: SpecialPowers({
                special1: LootLib.getSuffix(equipment.neck.id, seed),
                special2: LootLib.getPrefix1(equipment.neck.id, seed),
                special3: LootLib.getPrefix2(equipment.neck.id, seed)
            })
            });
        }

        uint8 ringLevel = CombatLib.getLevelFromXp(equipment.ring.xp);
        if (ringLevel >= LootSettings.SUFFIX_UNLOCK_GREATNESS) {
            itemsLeveledUp[itemsCount++] = ItemLeveledUp({
                itemId: equipment.ring.id,
                previousLevel: ringLevel,
                newLevel: ringLevel,
                suffixUnlocked: true,
                prefixesUnlocked: ringLevel > LootSettings.PREFIXES_UNLOCK_GREATNESS,
                specials: SpecialPowers({
                special1: LootLib.getSuffix(equipment.ring.id, seed),
                special2: LootLib.getPrefix1(equipment.ring.id, seed),
                special3: LootLib.getPrefix2(equipment.ring.id, seed)
            })
            });
        }

        // TODO: Review this part later
        ItemLeveledUp[] memory resultItemsLeveledUp = new ItemLeveledUp[](itemsCount);
        for (uint8 index = 0; index < itemsCount; index++) {
            resultItemsLeveledUp[index] = itemsLeveledUp[index];
        }

        return resultItemsLeveledUp;
    }
}
