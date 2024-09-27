// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {LootSettings, ItemId, ItemNameSuffix, ItemSlotLength} from  "../../../contracts/libraries/loot/LootConstants.sol";
import {LootLib} from  "../../../contracts/libraries/loot/LootLib.sol";
import {NameUtils} from  "../../../contracts/libraries/loot/utils/NameUtils.sol";
import {ItemUtils} from  "../../../contracts/libraries/loot/utils/ItemUtils.sol";

contract LootLibTest is Test {
    function test_suffix_assignments() public pure {
        for (uint16 i = 0; i < LootLib.ItemSuffixLength; i++) {
            // Verify Warhammers are part of set1
            uint8 warhammerSuffix = LootLib.getSuffix(ItemId.Warhammer, i);
            assertTrue(NameUtils.isSpecial1Set1(warhammerSuffix), "invalid warhammer suffix");

            // Verify Quarterstaffs are part of set2
            uint8 quarterstaffSuffix = LootLib.getSuffix(ItemId.Quarterstaff, i);
            assertTrue(NameUtils.isSpecial1Set2(quarterstaffSuffix), "invalid quarterstaff suffix");

            // Verify Mauls are part of set1
            uint8 maulSuffix = LootLib.getSuffix(ItemId.Maul, i);
            assertTrue(NameUtils.isSpecial1Set1(maulSuffix), "invalid maul suffix");

            // Verify Maces are part of set2
            uint8 maceSuffix = LootLib.getSuffix(ItemId.Mace, i);
            assertTrue(NameUtils.isSpecial1Set2(maceSuffix), "invalid mace suffix");

            // Verify Clubs are part of set1
            uint8 clubSuffix = LootLib.getSuffix(ItemId.Club, i);
            assertTrue(NameUtils.isSpecial1Set1(clubSuffix), "invalid club suffix");

            // Verify Katanas are part of set2
            uint8 katanaSuffix = LootLib.getSuffix(ItemId.Katana, i);
            assertTrue(NameUtils.isSpecial1Set2(katanaSuffix), "invalid katana suffix");

            // Verify Falchions are part of set1
            uint8 falchionSuffix = LootLib.getSuffix(ItemId.Falchion, i);
            assertTrue(NameUtils.isSpecial1Set1(falchionSuffix), "invalid falchion suffix");

            // Verify Scimitars are part of set2
            uint8 scimitarSuffix = LootLib.getSuffix(ItemId.Scimitar, i);
            assertTrue(NameUtils.isSpecial1Set2(scimitarSuffix), "invalid scimitar suffix");

            // Verify Long Swords are part of set1
            uint8 longSwordSuffix = LootLib.getSuffix(ItemId.LongSword, i);
            assertTrue(NameUtils.isSpecial1Set1(longSwordSuffix), "invalid long sword suffix");

            // Verify Short Swords are part of set2
            uint8 shortSwordSuffix = LootLib.getSuffix(ItemId.ShortSword, i);
            assertTrue(NameUtils.isSpecial1Set2(shortSwordSuffix), "invalid short sword suffix");

            // Verify Ghost Wands are part of set1
            uint8 ghostWandSuffix = LootLib.getSuffix(ItemId.GhostWand, i);
            assertTrue(NameUtils.isSpecial1Set1(ghostWandSuffix), "invalid ghost wand suffix");

            // Verify Grave Wands are part of set2
            uint8 graveWandSuffix = LootLib.getSuffix(ItemId.GraveWand, i);
            assertTrue(NameUtils.isSpecial1Set2(graveWandSuffix), "invalid grave wand suffix");

            // Verify Bone Wands are part of set1
            uint8 boneWandSuffix = LootLib.getSuffix(ItemId.BoneWand, i);
            assertTrue(NameUtils.isSpecial1Set1(boneWandSuffix), "invalid bone wand suffix");

            // Verify Wands are part of set2
            uint8 wandSuffix = LootLib.getSuffix(ItemId.Wand, i);
            assertTrue(NameUtils.isSpecial1Set2(wandSuffix), "invalid wand suffix");

            // Verify Grimoires are part of set1
            uint8 grimoireSuffix = LootLib.getSuffix(ItemId.Grimoire, i);
            assertTrue(NameUtils.isSpecial1Set1(grimoireSuffix), "invalid grimoire suffix");

            // Verify Chronicles are part of set2
            uint8 chronicleSuffix = LootLib.getSuffix(ItemId.Chronicle, i);
            assertTrue(NameUtils.isSpecial1Set2(chronicleSuffix), "invalid chronicle suffix");

            // Verify Tomes are part of set1
            uint8 tomeSuffix = LootLib.getSuffix(ItemId.Tome, i);
            assertTrue(NameUtils.isSpecial1Set1(tomeSuffix), "invalid tome suffix");

            // Verify Books are part of set2
            uint8 bookSuffix = LootLib.getSuffix(ItemId.Book, i);
            assertTrue(NameUtils.isSpecial1Set2(bookSuffix), "invalid book suffix");
        }
    }

    function test_prefix2_assignments() public pure {
        for (uint16 i = 0; i < LootLib.ItemSuffixLength; i++) {
            //
            // Weapons
            //

            // Warhammers are always 'X Bane'
            assertEq(
                LootLib.getPrefix2(ItemId.Warhammer, i),
                ItemNameSuffix.Bane,
                "warhammer should be bane"
            );

            // Quarterstaffs are always 'X Root'
            assertEq(
                LootLib.getPrefix2(ItemId.Quarterstaff, i),
                ItemNameSuffix.Root,
                "quarterstaff should be root"
            );

            // Mauls are always 'X Bite'
            assertEq(
                LootLib.getPrefix2(ItemId.Maul, i),
                ItemNameSuffix.Bite,
                "maul should be bite"
            );

            // Maces are always 'X Song'
            assertEq(
                LootLib.getPrefix2(ItemId.Mace, i),
                ItemNameSuffix.Song,
                "mace should be song"
            );

            // Clubs are always 'X Roar'
            assertEq(
                LootLib.getPrefix2(ItemId.Club, i),
                ItemNameSuffix.Roar,
                "club should be roar"
            );

            // Katanas are always 'X Grasp'
            assertEq(
                LootLib.getPrefix2(ItemId.Katana, i),
                ItemNameSuffix.Grasp,
                "katana should be grasp"
            );

            // Falchions are always 'X Instrument'
            assertEq(
                LootLib.getPrefix2(ItemId.Falchion, i),
                ItemNameSuffix.Instrument,
                "falchion should be instrument"
            );

            // Scimitars are always 'X Glow'
            assertEq(
                LootLib.getPrefix2(ItemId.Scimitar, i),
                ItemNameSuffix.Glow,
                "scimitar should be glow"
            );

            // Long Swords are always 'X Bender'
            assertEq(
                LootLib.getPrefix2(ItemId.LongSword, i),
                ItemNameSuffix.Bender,
                "long sword should be bender"
            );

            // Short Swords are always 'X Shadow'
            assertEq(
                LootLib.getPrefix2(ItemId.ShortSword, i),
                ItemNameSuffix.Shadow,
                "short sword should be shadow"
            );

            // Ghost Wands are always 'X Whisper'
            assertEq(
                LootLib.getPrefix2(ItemId.GhostWand, i),
                ItemNameSuffix.Whisper,
                "ghost wand should be whisper"
            );

            // Grave Wands are always 'X Shout'
            assertEq(
                LootLib.getPrefix2(ItemId.GraveWand, i),
                ItemNameSuffix.Shout,
                "grave wand should be shout"
            );

            // Bone Wands are always 'X Growl'
            assertEq(
                LootLib.getPrefix2(ItemId.BoneWand, i),
                ItemNameSuffix.Growl,
                "bone wand should be growl"
            );

            // Wands are always 'X Tear'
            assertEq(
                LootLib.getPrefix2(ItemId.Wand, i),
                ItemNameSuffix.Tear,
                "wand should be tear"
            );

            // Grimoires are always 'X Peak'
            assertEq(
                LootLib.getPrefix2(ItemId.Grimoire, i),
                ItemNameSuffix.Peak,
                "grimoire should be peak"
            );

            // Chronicles are always 'X Form'
            assertEq(
                LootLib.getPrefix2(ItemId.Chronicle, i),
                ItemNameSuffix.Form,
                "chronicle should be form"
            );

            // Tomes are always 'X Sun'
            assertEq(
                LootLib.getPrefix2(ItemId.Tome, i),
                ItemNameSuffix.Sun,
                "tome should be sun"
            );

            // Books are always 'X Moon'
            assertEq(
                LootLib.getPrefix2(ItemId.Book, i),
                ItemNameSuffix.Moon,
                "book should be moon"
            );

            //
            // Chest Armor
            //
            // Divine Robes are always {X Bane, X Song, X Instrument, X Shadow, X Growl, X Form}
            // (set 1)
            assertTrue(
                NameUtils.isSpecial3Set1(LootLib.getPrefix2(ItemId.DivineRobe, i)),
                "invalid divine robe name suffix"
            );

            // Chain Mail is always {X Root, X Roar, X Glow, X Whisper, X Tear, X Sun} (set 2)
            assertTrue(
                NameUtils.isSpecial3Set2(LootLib.getPrefix2(ItemId.ChainMail, i)),
                "invalid chain mail name suffix"
            );

            // Demon Husks are always {X Bite, X Grasp, X Bender, X Shout, X Peak, X Moon} (set 3)
            assertTrue(
                NameUtils.isSpecial3Set3(LootLib.getPrefix2(ItemId.DemonHusk, i)),
                "invalid demon husk name suffix"
            );

            //
            // Head Armor
            //
            // Ancient Helms use name suffix set 1
            assertTrue(
                NameUtils.isSpecial3Set1(LootLib.getPrefix2(ItemId.AncientHelm, i)),
                "invalid ancient helm name suffix"
            );

            // Crown uses name suffix set 2
            assertTrue(
                NameUtils.isSpecial3Set2(LootLib.getPrefix2(ItemId.Crown, i)),
                "invalid crown name suffix"
            );

            // Divine Hood uses name suffix set 3
            assertTrue(
                NameUtils.isSpecial3Set3(LootLib.getPrefix2(ItemId.DivineHood, i)),
                "invalid divine hood name suffix"
            );

            //
            // Waist Armor
            //
            // Ornate Belt uses name suffix set 1
            assertTrue(
                NameUtils.isSpecial3Set1(LootLib.getPrefix2(ItemId.OrnateBelt, i)),
                "invalid ornate belt suffix"
            );

            // Brightsilk Sash uses name suffix set 2
            assertTrue(
                NameUtils.isSpecial3Set2(LootLib.getPrefix2(ItemId.BrightsilkSash, i)),
                "invalid brightsilk sash suffix"
            );

            // Hard Leather Belt uses name set 3
            assertTrue(
                NameUtils.isSpecial3Set3(LootLib.getPrefix2(ItemId.HardLeatherBelt, i)),
                "wrong hard leather belt suffix"
            );

            //
            // Foot Armor
            //
            // Holy Greaves uses name suffix set 1
            assertTrue(
                NameUtils.isSpecial3Set1(LootLib.getPrefix2(ItemId.HolyGreaves, i)),
                "invalid holy greaves suffix"
            );

            // Heavy Boots use name suffix set 2
            assertTrue(
                NameUtils.isSpecial3Set2(LootLib.getPrefix2(ItemId.HeavyBoots, i)),
                "invalid heavy boots suffix"
            );

            // Silk Slippers use name suffix set 3
            assertTrue(
                NameUtils.isSpecial3Set3(LootLib.getPrefix2(ItemId.SilkSlippers, i)),
                "invalid silk slippers suffix"
            );

            //
            // Hand Armor
            //
            // Holy Gauntlets use name suffix set 1
            assertTrue(
                NameUtils.isSpecial3Set1(LootLib.getPrefix2(ItemId.HolyGauntlets, i)),
                "invalid holy gauntlets suffix"
            );

            // Linen Gloves use name suffix set 2
            assertTrue(
                NameUtils.isSpecial3Set2(LootLib.getPrefix2(ItemId.LinenGloves, i)),
                "invalid linen gloves suffix"
            );

            // Hard Leather Gloves use name suffix set 3
            assertTrue(
                NameUtils.isSpecial3Set3(LootLib.getPrefix2(ItemId.HardLeatherGloves, i)),
                "invalid hard leather gloves suffix"
            );

            //
            // Necklaces
            //
            // Necklace uses name suffix set 1
            assertTrue(
                NameUtils.isSpecial3Set1(LootLib.getPrefix2(ItemId.Necklace, i)),
                "invalid Necklace name suffix"
            );

            // Amulets use name suffix set 2
            assertTrue(
                NameUtils.isSpecial3Set2(LootLib.getPrefix2(ItemId.Amulet, i)),
                "invalid amulet name suffix"
            );

            // Pendants use name suffix set 3
            assertTrue(
                NameUtils.isSpecial3Set3(LootLib.getPrefix2(ItemId.Pendant, i)),
                "invalid pendant name suffix"
            );

            //
            // Rings
            //
            // Can have any name so no need to test. Note while the contract doesn't generate any
            // Rings with name prefix set 1  such as "X Bane" Gold Ring of Power, this is because
            // those ring variants haven't yet reached G19 to receive their name. This is simlar to
            // us knowing that all Warhammers will eventually be "X Bane" even though none have
            // reached G19 in the present day. The contract is deterministic with the item naming
            // and the name assignment does not depend on the items greatness.
        }
    }

    function test_prefix1_assignment() public pure {
        for (uint16 i = 0; i < LootLib.ItemSuffixLength; i++) {
            // Verify Warhammer uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.Warhammer, i)),
                "invalid warhammer prefix"
            );

            // Verify Quarterstaff uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.Quarterstaff, i)),
                "invalid quarterstaff prefix"
            );

            // Verify Maul uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.Maul, i)),
                "invalid maul prefix"
            );

            // Verify Mace uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.Mace, i)),
                "invalid mace prefix"
            );

            // Verify Club uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.Club, i)),
                "invalid club prefix"
            );

            // Verify Katana uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.Katana, i)),
                "invalid katana prefix"
            );

            // Verify Falchion uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.Falchion, i)),
                "invalid falchion prefix"
            );

            // Verify Scimitar uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.Scimitar, i)),
                "invalid scimitar prefix"
            );

            // Verify Long Sword uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.LongSword, i)),
                "invalid long sword prefix"
            );

            // Verify Short Sword uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.ShortSword, i)),
                "invalid short sword prefix"
            );

            // Verify Ghost Wand uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.GhostWand, i)),
                "invalid ghost wand prefix"
            );

            // Verify Grave Wand uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.GraveWand, i)),
                "invalid grave wand prefix"
            );

            // Verify Bone Wand uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.BoneWand, i)),
                "invalid bone wand prefix"
            );

            // Verify Wand uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.Wand, i)),
                "invalid wand prefix"
            );

            // Verify Grimoire uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.Grimoire, i)),
                "invalid grimoire prefix"
            );

            // Verify Chronicle uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.Chronicle, i)),
                "invalid chronicle prefix"
            );

            // Verify Tome uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.Tome, i)),
                "invalid tome prefix"
            );

            // Verify Book uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.Book, i)),
                "invalid book prefix"
            );

            // Verify Divine Robe uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.DivineRobe, i)),
                "invalid divine robe prefix"
            );

            // Verify Silk Robe uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.SilkRobe, i)),
                "invalid silk robe prefix"
            );

            // Verify Linen Robe uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.LinenRobe, i)),
                "invalid linen robe prefix"
            );

            // Verify Robe uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.Robe, i)),
                "invalid robe prefix"
            );

            // Verify Shirt uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.Shirt, i)),
                "invalid shirt prefix"
            );

            // Verify Demon Husk uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.DemonHusk, i)),
                "invalid demon husk prefix"
            );

            // Verify Dragonskin Armor uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.DragonskinArmor, i)),
                "invalid dragonskin armor prefix"
            );

            // Verify Studded Leather Armor uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.StuddedLeatherArmor, i)),
                "invalid studded leather prefix"
            );

            // Verify Hard Leather Armor uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.HardLeatherArmor, i)),
                "invalid hard leather prefix"
            );

            // Verify Leather Armor uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.LeatherArmor, i)),
                "invalid leather armor prefix"
            );

            // Verify Holy Chestplate uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.HolyChestplate, i)),
                "invalid holy chestplate prefix"
            );

            // Verify Ornate Chestplate uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.OrnateChestplate, i)),
                "invalid ornate chestplate prefix"
            );

            // Verify Plate Mail uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.PlateMail, i)),
                "invalid plate mail prefix"
            );

            // Verify Chain Mail uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.ChainMail, i)),
                "invalid chain mail prefix"
            );

            // Verify Ring Mail uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.RingMail, i)),
                "invalid ring mail prefix"
            );

            // Verify Ancient Helm uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.AncientHelm, i)),
                "invalid ancient helm prefix"
            );

            // Verify Ornate Helm uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.OrnateHelm, i)),
                "invalid ornate helm prefix"
            );

            // Verify Great Helm uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.GreatHelm, i)),
                "invalid great helm prefix"
            );

            // Verify Full Helm uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.FullHelm, i)),
                "invalid full helm prefix"
            );

            // Verify Helm uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.Helm, i)),
                "invalid helm prefix"
            );

            // Verify Demon Crown uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.DemonCrown, i)),
                "invalid demon crown prefix"
            );

            // Verify Dragons Crown uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.DragonsCrown, i)),
                "invalid dragons crown prefix"
            );

            // Verify War Cap uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.WarCap, i)),
                "invalid war cap prefix"
            );

            // Verify Leather Cap uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.LeatherCap, i)),
                "invalid leather cap prefix"
            );

            // Verify Cap uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.Cap, i)),
                "invalid cap prefix"
            );

            // Verify Crown uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.Crown, i)),
                "invalid crown prefix"
            );

            // Verify Divine Hood uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.DivineHood, i)),
                "invalid divine hood prefix"
            );

            // Verify Silk Hood uses set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.SilkHood, i)),
                "invalid silk hood prefix"
            );

            // Verify Linen Hood uses set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.LinenHood, i)),
                "invalid linen hood prefix"
            );

            // Verify Hood uses set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.Hood, i)),
                "invalid hood prefix"
            );

            // Verify Ornate Belt is set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.OrnateBelt, i)),
                "invalid ornate belt prefix"
            );

            // Verify War Belt is set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.WarBelt, i)),
                "invalid war belt prefix"
            );

            // Verify Plated Belt is set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.PlatedBelt, i)),
                "invalid plated belt prefix"
            );

            // Verify Mesh Belt is set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.MeshBelt, i)),
                "invalid mesh belt prefix"
            );

            // Verify Heavy Belt is set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.HeavyBelt, i)),
                "invalid heavy belt prefix"
            );

            // Verify Demonhide Belt is set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.DemonhideBelt, i)),
                "invalid demonhide belt prefix"
            );

            // Verify Dragonskin Belt is set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.DragonskinBelt, i)),
                "invalid dragonskin belt prefix"
            );

            // Verify Studded Leather Belt is set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.StuddedLeatherBelt, i)),
                "invalid studded leather belt prefix"
            );

            // Verify Hard Leather Belt is set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.HardLeatherBelt, i)),
                "invalid hard leather belt prefix"
            );

            // Verify Leather Belt is set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.LeatherBelt, i)),
                "invalid leather belt prefix"
            );

            // Verify Brightsilk Sash is set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.BrightsilkSash, i)),
                "invalid brightsilk sash prefix"
            );

            // Verify Silk Sash is set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.SilkSash, i)),
                "invalid silk sash prefix"
            );

            // Verify Wool Sash is set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.WoolSash, i)),
                "invalid wool sash prefix"
            );

            // Verify Linen Sash is set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.LinenSash, i)),
                "invalid linen sash prefix"
            );

            // Verify Sash is set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.Sash, i)),
                "invalid sash prefix"
            );

            // Verify Holy Greaves is set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.HolyGreaves, i)),
                "invalid holy greaves prefix"
            );

            // Verify Ornate Greaves is set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.OrnateGreaves, i)),
                "invalid ornate greaves prefix"
            );

            // Verify Greaves is set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.Greaves, i)),
                "invalid greaves prefix"
            );

            // Verify Chain Boots is set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.ChainBoots, i)),
                "invalid chain boots prefix"
            );

            // Verify Heavy Boots is set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.HeavyBoots, i)),
                "invalid heavy boots prefix"
            );

            // Verify Demonhide Boots is set3
            assertTrue(
                NameUtils.isSpecial2Set3(LootLib.getPrefix1(ItemId.DemonhideBoots, i)),
                "invalid demonhide boots prefix"
            );

            // Verify Dragonskin Boots is set1
            assertTrue(
                NameUtils.isSpecial2Set1(LootLib.getPrefix1(ItemId.DragonskinBoots, i)),
                "invalid dragonskin boots prefix"
            );

            // Verify Studded Leather Boots is set2
            assertTrue(
                NameUtils.isSpecial2Set2(LootLib.getPrefix1(ItemId.StuddedLeatherBoots, i)),
                "invalid studded leather boots prefix"
            );

            // Can't do any more tests on current version of scarb or we get a
            // #27302->#27303: Got 'Offset overflow' error while moving [5]
        }
    }

    function test_get_item_part1() public pure {
        // Katana
        uint8 katanaId = ItemId.Katana;
        Types.Loot memory katanaItem = LootLib.getItem(katanaId);
        assertTrue(katanaItem.tier == Types.Tier.T1, "katana is T1");
        assertTrue(katanaItem.itemType == Types.ItemType.Blade_or_Hide, "katana is blade");
        assertTrue(katanaItem.slot == Types.Slot.Weapon, "katana is weapon");

        // Pendant
        uint8 pendantId = ItemId.Pendant;
        Types.Loot memory pendantItem = LootLib.getItem(pendantId);
        assertTrue(pendantItem.tier == Types.Tier.T1, "pendant is T1");
        assertTrue(pendantItem.itemType == Types.ItemType.Necklace, "pendant is necklace");
        assertTrue(pendantItem.slot == Types.Slot.Neck, "pendant is neck slot");

        // Necklace
        uint8 necklaceId = ItemId.Necklace;
        Types.Loot memory necklaceItem = LootLib.getItem(necklaceId);
        assertTrue(necklaceItem.tier == Types.Tier.T1, "necklace is T1");
        assertTrue(necklaceItem.itemType == Types.ItemType.Necklace, "necklace is necklace");
        assertTrue(necklaceItem.slot == Types.Slot.Neck, "necklace is neck slot");

        // Amulet
        uint8 amuletId = ItemId.Amulet;
        Types.Loot memory amuletItem = LootLib.getItem(amuletId);
        assertTrue(amuletItem.tier == Types.Tier.T1, "amulet is T1");
        assertTrue(amuletItem.itemType == Types.ItemType.Necklace, "amulet is necklace");
        assertTrue(amuletItem.slot == Types.Slot.Neck, "amulet is neck slot");

        // Silver Ring
        uint8 silverRingId = ItemId.SilverRing;
        Types.Loot memory silverRingItem = LootLib.getItem(silverRingId);
        assertTrue(silverRingItem.tier == Types.Tier.T2, "silver ring is T2");
        assertTrue(silverRingItem.itemType == Types.ItemType.Ring, "silver ring is a ring");
        assertTrue(silverRingItem.slot == Types.Slot.Ring, "silver ring is ring slot");

        // Bronze Ring
        uint8 bronzeRingId = ItemId.BronzeRing;
        Types.Loot memory bronzeRingItem = LootLib.getItem(bronzeRingId);
        assertTrue(bronzeRingItem.tier == Types.Tier.T3, "bronze ring is T3");
        assertTrue(bronzeRingItem.itemType == Types.ItemType.Ring, "bronze ring is ring");
        assertTrue(bronzeRingItem.slot == Types.Slot.Ring, "bronze ring is ring slot");

        // Platinum Ring
        uint8 platinumRingId = ItemId.PlatinumRing;
        Types.Loot memory platinumRingItem = LootLib.getItem(platinumRingId);
        assertTrue(platinumRingItem.tier == Types.Tier.T1, "platinum ring is T1");
        assertTrue(platinumRingItem.itemType == Types.ItemType.Ring, "platinum ring is ring");
        assertTrue(platinumRingItem.slot == Types.Slot.Ring, "platinum ring is ring slot");

        // Titanium Ring
        uint8 titaniumRingId = ItemId.TitaniumRing;
        Types.Loot memory titaniumRingItem = LootLib.getItem(titaniumRingId);
        assertTrue(titaniumRingItem.tier == Types.Tier.T1, "titanium ring is T1");
        assertTrue(titaniumRingItem.itemType == Types.ItemType.Ring, "titanium ring is ring");
        assertTrue(titaniumRingItem.slot == Types.Slot.Ring, "titanium ring is ring slot");

        // Gold Ring
        uint8 goldRingId = ItemId.GoldRing;
        Types.Loot memory goldRingItem = LootLib.getItem(goldRingId);
        assertTrue(goldRingItem.tier == Types.Tier.T1, "gold ring is T1");
        assertTrue(goldRingItem.itemType == Types.ItemType.Ring, "gold ring is ring");
        assertTrue(goldRingItem.slot == Types.Slot.Ring, "gold ring is ring slot");

        // Ghost Wand
        uint8 ghostWandId = ItemId.GhostWand;
        Types.Loot memory ghostWandItem = LootLib.getItem(ghostWandId);
        assertTrue(ghostWandItem.tier == Types.Tier.T1, "ghost wand is T1");
        assertTrue(ghostWandItem.itemType == Types.ItemType.Magic_or_Cloth, "ghost wand is magical");
        assertTrue(ghostWandItem.slot == Types.Slot.Weapon, "ghost wand is weapon");

        // Grave Wand
        uint8 graveWandId = ItemId.GraveWand;
        Types.Loot memory graveWandItem = LootLib.getItem(graveWandId);
        assertTrue(graveWandItem.tier == Types.Tier.T2, "grave wand is T2");
        assertTrue(graveWandItem.itemType == Types.ItemType.Magic_or_Cloth, "grave wand is magical");
        assertTrue(graveWandItem.slot == Types.Slot.Weapon, "grave wand is weapon");

        // Bone Wand
        uint8 boneWandId = ItemId.BoneWand;
        Types.Loot memory boneWandItem = LootLib.getItem(boneWandId);
        assertTrue(boneWandItem.tier == Types.Tier.T3, "bone wand is T3");
        assertTrue(boneWandItem.itemType == Types.ItemType.Magic_or_Cloth, "bone wand is magical");
        assertTrue(boneWandItem.slot == Types.Slot.Weapon, "bone wand is weapon");

        // Wand
        uint8 wandId = ItemId.Wand;
        Types.Loot memory wandItem = LootLib.getItem(wandId);
        assertTrue(wandItem.tier == Types.Tier.T5, "wand is T5");
        assertTrue(wandItem.itemType == Types.ItemType.Magic_or_Cloth, "wand is magical");
        assertTrue(wandItem.slot == Types.Slot.Weapon, "wand is weapon");

        // Grimoire
        uint8 grimoireId = ItemId.Grimoire;
        Types.Loot memory grimoireItem = LootLib.getItem(grimoireId);
        assertTrue(grimoireItem.tier == Types.Tier.T1, "grimoire is T1");
        assertTrue(grimoireItem.itemType == Types.ItemType.Magic_or_Cloth, "grimoire is magical");
        assertTrue(grimoireItem.slot == Types.Slot.Weapon, "grimoire is weapon");

        // Chronicle
        uint8 chronicleId = ItemId.Chronicle;
        Types.Loot memory chronicleItem = LootLib.getItem(chronicleId);
        assertTrue(chronicleItem.tier == Types.Tier.T2, "chronicle is T2");
        assertTrue(chronicleItem.itemType == Types.ItemType.Magic_or_Cloth, "chronicle is magical");
        assertTrue(chronicleItem.slot == Types.Slot.Weapon, "chronicle is weapon");

        // Tome
        uint8 tomeId = ItemId.Tome;
        Types.Loot memory tomeItem = LootLib.getItem(tomeId);
        assertTrue(tomeItem.tier == Types.Tier.T3, "tome is T3");
        assertTrue(tomeItem.itemType == Types.ItemType.Magic_or_Cloth, "tome is magical");
        assertTrue(tomeItem.slot == Types.Slot.Weapon, "tome is weapon");

        // Book
        uint8 bookId = ItemId.Book;
        Types.Loot memory bookItem = LootLib.getItem(bookId);
        assertTrue(bookItem.tier == Types.Tier.T5, "book is T5");
        assertTrue(bookItem.itemType == Types.ItemType.Magic_or_Cloth, "book is magical");
        assertTrue(bookItem.slot == Types.Slot.Weapon, "book is weapon");

        // Divine Robe
        uint8 divineRobeId = ItemId.DivineRobe;
        Types.Loot memory divineRobeItem = LootLib.getItem(divineRobeId);
        assertTrue(divineRobeItem.tier == Types.Tier.T1, "divine robe is T1");
        assertTrue(divineRobeItem.itemType == Types.ItemType.Magic_or_Cloth, "divine robe is cloth");
        assertTrue(divineRobeItem.slot == Types.Slot.Chest, "divine robe is chest armor");

        // Silk Robe
        uint8 silkRobeId = ItemId.SilkRobe;
        Types.Loot memory silkRobeItem = LootLib.getItem(silkRobeId);
        assertTrue(silkRobeItem.tier == Types.Tier.T2, "silk robe is T2");
        assertTrue(silkRobeItem.itemType == Types.ItemType.Magic_or_Cloth, "silk robe is cloth");
        assertTrue(silkRobeItem.slot == Types.Slot.Chest, "silk robe is chest armor");

        // Linen Robe
        uint8 linenRobeId = ItemId.LinenRobe;
        Types.Loot memory linenRobeItem = LootLib.getItem(linenRobeId);
        assertTrue(linenRobeItem.tier == Types.Tier.T3, "linen robe is T3");
        assertTrue(linenRobeItem.itemType == Types.ItemType.Magic_or_Cloth, "linen robe is cloth");
        assertTrue(linenRobeItem.slot == Types.Slot.Chest, "linen robe is chest armor");

        // Robe
        uint8 robeId = ItemId.Robe;
        Types.Loot memory robeItem = LootLib.getItem(robeId);
        assertTrue(robeItem.tier == Types.Tier.T4, "robe is T4");
        assertTrue(robeItem.itemType == Types.ItemType.Magic_or_Cloth, "robe is cloth");
        assertTrue(robeItem.slot == Types.Slot.Chest, "robe is chest armor");

        // Shirt
        uint8 shirtId = ItemId.Shirt;
        Types.Loot memory shirtItem = LootLib.getItem(shirtId);
        assertTrue(shirtItem.tier == Types.Tier.T5, "shirt is T5");
        assertTrue(shirtItem.itemType == Types.ItemType.Magic_or_Cloth, "shirt is cloth");
        assertTrue(shirtItem.slot == Types.Slot.Chest, "shirt is chest armor");

        // Crown
        uint8 crownId = ItemId.Crown;
        Types.Loot memory crownItem = LootLib.getItem(crownId);
        assertTrue(crownItem.tier == Types.Tier.T1, "crown is T1");
        assertTrue(crownItem.itemType == Types.ItemType.Magic_or_Cloth, "crown is cloth");
        assertTrue(crownItem.slot == Types.Slot.Head, "crown is head armor");

        // Divine Hood
        uint8 divineHoodId = ItemId.DivineHood;
        Types.Loot memory divineHoodItem = LootLib.getItem(divineHoodId);
        assertTrue(divineHoodItem.tier == Types.Tier.T2, "divine hood is T2");
        assertTrue(divineHoodItem.itemType == Types.ItemType.Magic_or_Cloth, "divine hood is cloth");
        assertTrue(divineHoodItem.slot == Types.Slot.Head, "divine hood is head armor");
    }

    function test_get_item_part2() public pure {
        // Silk Hood
        uint8 silkHoodId = ItemId.SilkHood;
        Types.Loot memory silkHoodItem = LootLib.getItem(silkHoodId);
        assertTrue(silkHoodItem.tier == Types.Tier.T3, "silk hood is T3");
        assertTrue(silkHoodItem.itemType == Types.ItemType.Magic_or_Cloth, "silk hood is cloth");
        assertTrue(silkHoodItem.slot == Types.Slot.Head, "silk hood is head armor");

        // Linen Hood
        uint8 linenHoodId = ItemId.LinenHood;
        Types.Loot memory linenHoodItem = LootLib.getItem(linenHoodId);
        assertTrue(linenHoodItem.tier == Types.Tier.T4, "linen hood is T4");
        assertTrue(linenHoodItem.itemType == Types.ItemType.Magic_or_Cloth, "linen hood is cloth");
        assertTrue(linenHoodItem.slot == Types.Slot.Head, "linen hood is head armor");

        // Hood
        uint8 hoodId = ItemId.Hood;
        Types.Loot memory hoodItem = LootLib.getItem(hoodId);
        assertTrue(hoodItem.tier == Types.Tier.T5, "hood is T5");
        assertTrue(hoodItem.itemType == Types.ItemType.Magic_or_Cloth, "hood is cloth");
        assertTrue(hoodItem.slot == Types.Slot.Head, "hood is head armor");

        // Brightsilk Sash
        uint8 brightsilkSashId = ItemId.BrightsilkSash;
        Types.Loot memory brightsilkSashItem = LootLib.getItem(brightsilkSashId);
        assertTrue(brightsilkSashItem.tier == Types.Tier.T1, "brightsilk sash is T1");
        assertTrue(brightsilkSashItem.itemType == Types.ItemType.Magic_or_Cloth, "brightsilk sash is cloth");
        assertTrue(brightsilkSashItem.slot == Types.Slot.Waist, "brightsilk sash is waist armor");

        // Silk Sash
        uint8 silkSashId = ItemId.SilkSash;
        Types.Loot memory silkSashItem = LootLib.getItem(silkSashId);
        assertTrue(silkSashItem.tier == Types.Tier.T2, "silk sash is T2");
        assertTrue(silkSashItem.itemType == Types.ItemType.Magic_or_Cloth, "silk sash is cloth");
        assertTrue(silkSashItem.slot == Types.Slot.Waist, "silk sash is waist armor");

        // Wool Sash
        uint8 woolSashId = ItemId.WoolSash;
        Types.Loot memory woolSashItem = LootLib.getItem(woolSashId);
        assertTrue(woolSashItem.tier == Types.Tier.T3, "wool sash is T3");
        assertTrue(woolSashItem.itemType == Types.ItemType.Magic_or_Cloth, "wool sash is cloth");
        assertTrue(woolSashItem.slot == Types.Slot.Waist, "wool sash is waist armor");

        // Linen Sash
        uint8 linenSashId = ItemId.LinenSash;
        Types.Loot memory linenSashItem = LootLib.getItem(linenSashId);
        assertTrue(linenSashItem.tier == Types.Tier.T4, "linen sash is T4");
        assertTrue(linenSashItem.itemType == Types.ItemType.Magic_or_Cloth, "linen sash is cloth");
        assertTrue(linenSashItem.slot == Types.Slot.Waist, "linen sash is waist armor");

        // Sash
        uint8 sashId = ItemId.Sash;
        Types.Loot memory sashItem = LootLib.getItem(sashId);
        assertTrue(sashItem.tier == Types.Tier.T5, "sash is T5");
        assertTrue(sashItem.itemType == Types.ItemType.Magic_or_Cloth, "sash is cloth");
        assertTrue(sashItem.slot == Types.Slot.Waist, "sash is waist armor");

        // Divine Slippers
        uint8 divineSlippersId = ItemId.DivineSlippers;
        Types.Loot memory divineSlippersItem = LootLib.getItem(divineSlippersId);
        assertTrue(divineSlippersItem.tier == Types.Tier.T1, "divine slippers are T1");
        assertTrue(divineSlippersItem.itemType == Types.ItemType.Magic_or_Cloth, "divine slippers are cloth");
        assertTrue(divineSlippersItem.slot == Types.Slot.Foot, "divine slippers are foot armor");

        // Silk Slippers
        uint8 silkSlippersId = ItemId.SilkSlippers;
        Types.Loot memory silkSlippersItem = LootLib.getItem(silkSlippersId);
        assertTrue(silkSlippersItem.tier == Types.Tier.T2, "silk slippers are T2");
        assertTrue(silkSlippersItem.itemType == Types.ItemType.Magic_or_Cloth, "silk slippers are cloth");
        assertTrue(silkSlippersItem.slot == Types.Slot.Foot, "silk slippers are foot armor");

        // Wool Shoes
        uint8 woolShoesId = ItemId.WoolShoes;
        Types.Loot memory woolShoesItem = LootLib.getItem(woolShoesId);
        assertTrue(woolShoesItem.tier == Types.Tier.T3, "wool shoes are T3");
        assertTrue(woolShoesItem.itemType == Types.ItemType.Magic_or_Cloth, "wool shoes are cloth");
        assertTrue(woolShoesItem.slot == Types.Slot.Foot, "wool shoes are foot armor");

        // Linen Shoes
        uint8 linenShoesId = ItemId.LinenShoes;
        Types.Loot memory linenShoesItem = LootLib.getItem(linenShoesId);
        assertTrue(linenShoesItem.tier == Types.Tier.T4, "linen shoes are T4");
        assertTrue(linenShoesItem.itemType == Types.ItemType.Magic_or_Cloth, "linen shoes are cloth");
        assertTrue(linenShoesItem.slot == Types.Slot.Foot, "linen shoes are foot armor");

        // Shoes
        uint8 shoesId = ItemId.Shoes;
        Types.Loot memory shoesItem = LootLib.getItem(shoesId);
        assertTrue(shoesItem.tier == Types.Tier.T5, "shoes are T5");
        assertTrue(shoesItem.itemType == Types.ItemType.Magic_or_Cloth, "shoes are cloth");
        assertTrue(shoesItem.slot == Types.Slot.Foot, "shoes are foot armor");

        // Divine Gloves
        uint8 divineGlovesId = ItemId.DivineGloves;
        Types.Loot memory divineGlovesItem = LootLib.getItem(divineGlovesId);
        assertTrue(divineGlovesItem.tier == Types.Tier.T1, "divine gloves are T1");
        assertTrue(divineGlovesItem.itemType == Types.ItemType.Magic_or_Cloth, "divine gloves are cloth");
        assertTrue(divineGlovesItem.slot == Types.Slot.Hand, "divine gloves are hand armor");

        // Silk Gloves
        uint8 silkGlovesId = ItemId.SilkGloves;
        Types.Loot memory silkGlovesItem = LootLib.getItem(silkGlovesId);
        assertTrue(silkGlovesItem.tier == Types.Tier.T2, "silk gloves are T2");
        assertTrue(silkGlovesItem.itemType == Types.ItemType.Magic_or_Cloth, "silk gloves are cloth");
        assertTrue(silkGlovesItem.slot == Types.Slot.Hand, "silk gloves are hand armor");

        // Wool Gloves
        uint8 woolGlovesId = ItemId.WoolGloves;
        Types.Loot memory woolGlovesItem = LootLib.getItem(woolGlovesId);
        assertTrue(woolGlovesItem.tier == Types.Tier.T3, "wool gloves are T3");
        assertTrue(woolGlovesItem.itemType == Types.ItemType.Magic_or_Cloth, "wool gloves are cloth");
        assertTrue(woolGlovesItem.slot == Types.Slot.Hand, "wool gloves are hand armor");

        // Linen Gloves
        uint8 linenGlovesId = ItemId.LinenGloves;
        Types.Loot memory linenGlovesItem = LootLib.getItem(linenGlovesId);
        assertTrue(linenGlovesItem.tier == Types.Tier.T4, "linen gloves are T4");
        assertTrue(linenGlovesItem.itemType == Types.ItemType.Magic_or_Cloth, "linen gloves are cloth");
        assertTrue(linenGlovesItem.slot == Types.Slot.Hand, "linen gloves are hand armor");

        // Gloves
        uint8 glovesId = ItemId.Gloves;
        Types.Loot memory glovesItem = LootLib.getItem(glovesId);
        assertTrue(glovesItem.tier == Types.Tier.T5, "gloves are T5");
        assertTrue(glovesItem.itemType == Types.ItemType.Magic_or_Cloth, "gloves are cloth");
        assertTrue(glovesItem.slot == Types.Slot.Hand, "gloves are hand armor");

        // Katana
        uint8 katanaId = ItemId.Katana;
        Types.Loot memory katanaItem = LootLib.getItem(katanaId);
        assertTrue(katanaItem.tier == Types.Tier.T1, "katana is T1");
        assertTrue(katanaItem.itemType == Types.ItemType.Blade_or_Hide, "katana is blade");
        assertTrue(katanaItem.slot == Types.Slot.Weapon, "katana is weapon");

        // Falchion
        uint8 falchionId = ItemId.Falchion;
        Types.Loot memory falchionItem = LootLib.getItem(falchionId);
        assertTrue(falchionItem.tier == Types.Tier.T2, "falchion is T2");
        assertTrue(falchionItem.itemType == Types.ItemType.Blade_or_Hide, "falchion is blade");
        assertTrue(falchionItem.slot == Types.Slot.Weapon, "falchion is weapon");

        // Scimitar
        uint8 scimitarId = ItemId.Scimitar;
        Types.Loot memory scimitarItem = LootLib.getItem(scimitarId);
        assertTrue(scimitarItem.tier == Types.Tier.T3, "scimitar is T3");
        assertTrue(scimitarItem.itemType == Types.ItemType.Blade_or_Hide, "scimitar is blade");
        assertTrue(scimitarItem.slot == Types.Slot.Weapon, "scimitar is weapon");

        // Long Sword
        uint8 longSwordId = ItemId.LongSword;
        Types.Loot memory longSwordItem = LootLib.getItem(longSwordId);
        assertTrue(longSwordItem.tier == Types.Tier.T4, "long sword is T4");
        assertTrue(longSwordItem.itemType == Types.ItemType.Blade_or_Hide, "long sword is blade");
        assertTrue(longSwordItem.slot == Types.Slot.Weapon, "long sword is weapon");

        // Short Sword
        uint8 shortSwordId = ItemId.ShortSword;
        Types.Loot memory shortSwordItem = LootLib.getItem(shortSwordId);
        assertTrue(shortSwordItem.tier == Types.Tier.T5, "short sword is T5");
        assertTrue(shortSwordItem.itemType == Types.ItemType.Blade_or_Hide, "short sword is blade");
        assertTrue(shortSwordItem.slot == Types.Slot.Weapon, "short sword is weapon");

        // Demon Husk
        uint8 demonHuskId = ItemId.DemonHusk;
        Types.Loot memory demonHuskItem = LootLib.getItem(demonHuskId);
        assertTrue(demonHuskItem.tier == Types.Tier.T1, "demon husk is T1");
        assertTrue(demonHuskItem.itemType == Types.ItemType.Blade_or_Hide, "demon husk is hide");
        assertTrue(demonHuskItem.slot == Types.Slot.Chest, "demon husk is chest armor");

        // Dragonskin Armor
        uint8 dragonskinArmorId = ItemId.DragonskinArmor;
        Types.Loot memory dragonskinArmorItem = LootLib.getItem(dragonskinArmorId);
        assertTrue(dragonskinArmorItem.tier == Types.Tier.T2, "dragonskin armor is T2");
        assertTrue(dragonskinArmorItem.itemType == Types.ItemType.Blade_or_Hide, "dragonskin armor is hide");
        assertTrue(dragonskinArmorItem.slot == Types.Slot.Chest, "dragonskin armor is chest armor");
    }

    function test_get_item_part3() public pure {
        // Studded Leather Armor
        uint8 studdedLeatherArmorId = ItemId.StuddedLeatherArmor;
        Types.Loot memory studdedLeatherArmorItem = LootLib.getItem(studdedLeatherArmorId);
        assertTrue(studdedLeatherArmorItem.tier == Types.Tier.T3, "studded leather armor is T3");
        assertTrue(studdedLeatherArmorItem.itemType == Types.ItemType.Blade_or_Hide, "studded leather armor is hide");
        assertTrue(studdedLeatherArmorItem.slot == Types.Slot.Chest, "studded leather armor is chest");

        // Hard Leather Armor
        uint8 hardLeatherArmorId = ItemId.HardLeatherArmor;
        Types.Loot memory hardLeatherArmorItem = LootLib.getItem(hardLeatherArmorId);
        assertTrue(hardLeatherArmorItem.tier == Types.Tier.T4, "hard leather armor is T4");
        assertTrue(hardLeatherArmorItem.itemType == Types.ItemType.Blade_or_Hide, "hard leather armor is hide");
        assertTrue(hardLeatherArmorItem.slot == Types.Slot.Chest, "hard leather armor is chest");

        // Leather Armor
        uint8 leatherArmorId = ItemId.LeatherArmor;
        Types.Loot memory leatherArmorItem = LootLib.getItem(leatherArmorId);
        assertTrue(leatherArmorItem.tier == Types.Tier.T5, "leather armor is T5");
        assertTrue(leatherArmorItem.itemType == Types.ItemType.Blade_or_Hide, "leather armor is hide");
        assertTrue(leatherArmorItem.slot == Types.Slot.Chest, "leather armor is chest armor");

        // Demon Crown
        uint8 demonCrownId = ItemId.DemonCrown;
        Types.Loot memory demonCrownItem = LootLib.getItem(demonCrownId);
        assertTrue(demonCrownItem.tier == Types.Tier.T1, "demon crown is T1");
        assertTrue(demonCrownItem.itemType == Types.ItemType.Blade_or_Hide, "demon crown is hide");
        assertTrue(demonCrownItem.slot == Types.Slot.Head, "demon crown is head armor");

        // Dragons Crown
        uint8 dragonsCrownId = ItemId.DragonsCrown;
        Types.Loot memory dragonsCrownItem = LootLib.getItem(dragonsCrownId);
        assertTrue(dragonsCrownItem.tier == Types.Tier.T2, "dragons crown is T2");
        assertTrue(dragonsCrownItem.itemType == Types.ItemType.Blade_or_Hide, "dragons crown is hide");
        assertTrue(dragonsCrownItem.slot == Types.Slot.Head, "dragons crown is head armor");

        // War Cap
        uint8 warCapId = ItemId.WarCap;
        Types.Loot memory warCapItem = LootLib.getItem(warCapId);
        assertTrue(warCapItem.tier == Types.Tier.T3, "war cap is T3");
        assertTrue(warCapItem.itemType == Types.ItemType.Blade_or_Hide, "war cap is hide");
        assertTrue(warCapItem.slot == Types.Slot.Head, "war cap is head armor");

        // Leather Cap
        uint8 leatherCapId = ItemId.LeatherCap;
        Types.Loot memory leatherCapItem = LootLib.getItem(leatherCapId);
        assertTrue(leatherCapItem.tier == Types.Tier.T4, "leather cap is T4");
        assertTrue(leatherCapItem.itemType == Types.ItemType.Blade_or_Hide, "leather cap is hide");
        assertTrue(leatherCapItem.slot == Types.Slot.Head, "leather cap is head armor");

        // Cap
        uint8 capId = ItemId.Cap;
        Types.Loot memory capItem = LootLib.getItem(capId);
        assertTrue(capItem.tier == Types.Tier.T5, "cap is T5");
        assertTrue(capItem.itemType == Types.ItemType.Blade_or_Hide, "cap is hide");
        assertTrue(capItem.slot == Types.Slot.Head, "cap is head armor");

        // Demonhide Belt
        uint8 demonhideBeltId = ItemId.DemonhideBelt;
        Types.Loot memory demonhideBeltItem = LootLib.getItem(demonhideBeltId);
        assertTrue(demonhideBeltItem.tier == Types.Tier.T1, "demonhide belt is T1");
        assertTrue(demonhideBeltItem.itemType == Types.ItemType.Blade_or_Hide, "demonhide belt is hide");
        assertTrue(demonhideBeltItem.slot == Types.Slot.Waist, "demonhide belt is waist armor");

        // Dragonskin Belt
        uint8 dragonskinBeltId = ItemId.DragonskinBelt;
        Types.Loot memory dragonskinBeltItem = LootLib.getItem(dragonskinBeltId);
        assertTrue(dragonskinBeltItem.tier == Types.Tier.T2, "dragonskin belt is T2");
        assertTrue(dragonskinBeltItem.itemType == Types.ItemType.Blade_or_Hide, "dragonskin belt is hide");
        assertTrue(dragonskinBeltItem.slot == Types.Slot.Waist, "dragonskin belt is waist armor");

        // Studded Leather Belt
        uint8 studdedLeatherBeltId = ItemId.StuddedLeatherBelt;
        Types.Loot memory studdedLeatherBeltItem = LootLib.getItem(studdedLeatherBeltId);
        assertTrue(studdedLeatherBeltItem.tier == Types.Tier.T3, "studded leather belt is T3");
        assertTrue(studdedLeatherBeltItem.itemType == Types.ItemType.Blade_or_Hide, "studded leather belt is hide");
        assertTrue(studdedLeatherBeltItem.slot == Types.Slot.Waist, "studded leather belt is waist");

        // Hard Leather Belt
        uint8 hardLeatherBeltId = ItemId.HardLeatherBelt;
        Types.Loot memory hardLeatherBeltItem = LootLib.getItem(hardLeatherBeltId);
        assertTrue(hardLeatherBeltItem.tier == Types.Tier.T4, "hard leather belt is T4");
        assertTrue(hardLeatherBeltItem.itemType == Types.ItemType.Blade_or_Hide, "hard leather belt is hide");
        assertTrue(hardLeatherBeltItem.slot == Types.Slot.Waist, "hard leather belt is waist");

        // Leather Belt
        uint8 leatherBeltId = ItemId.LeatherBelt;
        Types.Loot memory leatherBeltItem = LootLib.getItem(leatherBeltId);
        assertTrue(leatherBeltItem.tier == Types.Tier.T5, "leather belt is T5");
        assertTrue(leatherBeltItem.itemType == Types.ItemType.Blade_or_Hide, "leather belt is hide");
        assertTrue(leatherBeltItem.slot == Types.Slot.Waist, "leather belt is waist armor");

        // Demonhide Boots
        uint8 demonhideBootsId = ItemId.DemonhideBoots;
        Types.Loot memory demonhideBootsItem = LootLib.getItem(demonhideBootsId);
        assertTrue(demonhideBootsItem.tier == Types.Tier.T1, "demonhide boots is T1");
        assertTrue(demonhideBootsItem.itemType == Types.ItemType.Blade_or_Hide, "demonhide boots is hide");
        assertTrue(demonhideBootsItem.slot == Types.Slot.Foot, "demonhide boots is foot armor");

        // Dragonskin Boots
        uint8 dragonskinBootsId = ItemId.DragonskinBoots;
        Types.Loot memory dragonskinBootsItem = LootLib.getItem(dragonskinBootsId);
        assertTrue(dragonskinBootsItem.tier == Types.Tier.T2, "dragonskin boots is T2");
        assertTrue(dragonskinBootsItem.itemType == Types.ItemType.Blade_or_Hide, "dragonskin boots is hide");
        assertTrue(dragonskinBootsItem.slot == Types.Slot.Foot, "dragonskin boots is foot armor");
    }

    function test_get_item_part4() public pure {
        // Studded Leather Boots
        uint8 studdedLeatherBootsId = ItemId.StuddedLeatherBoots;
        Types.Loot memory studdedLeatherBootsItem = LootLib.getItem(studdedLeatherBootsId);
        assertTrue(studdedLeatherBootsItem.tier == Types.Tier.T3, "studded leather boots is T3");
        assertTrue(studdedLeatherBootsItem.itemType == Types.ItemType.Blade_or_Hide, "studded leather boots is hide");
        assertTrue(studdedLeatherBootsItem.slot == Types.Slot.Foot, "studded leather boots is foot");

        // Hard Leather Boots
        uint8 hardLeatherBootsId = ItemId.HardLeatherBoots;
        Types.Loot memory hardLeatherBootsItem = LootLib.getItem(hardLeatherBootsId);
        assertTrue(hardLeatherBootsItem.tier == Types.Tier.T4, "hard leather boots is T4");
        assertTrue(hardLeatherBootsItem.itemType == Types.ItemType.Blade_or_Hide, "hard leather boots is hide");
        assertTrue(hardLeatherBootsItem.slot == Types.Slot.Foot, "hard leather boots is foot");

        // Leather Boots
        uint8 leatherBootsId = ItemId.LeatherBoots;
        Types.Loot memory leatherBootsItem = LootLib.getItem(leatherBootsId);
        assertTrue(leatherBootsItem.tier == Types.Tier.T5, "leather boots is T5");
        assertTrue(leatherBootsItem.itemType == Types.ItemType.Blade_or_Hide, "leather boots is hide");
        assertTrue(leatherBootsItem.slot == Types.Slot.Foot, "leather boots is foot armor");

        // Demons Hands
        uint8 demonsHandsId = ItemId.DemonsHands;
        Types.Loot memory demonsHandsItem = LootLib.getItem(demonsHandsId);
        assertTrue(demonsHandsItem.tier == Types.Tier.T1, "demons hands is T1");
        assertTrue(demonsHandsItem.itemType == Types.ItemType.Blade_or_Hide, "demons hands is hide");
        assertTrue(demonsHandsItem.slot == Types.Slot.Hand, "demons hands is hand armor");

        // Dragonskin Gloves
        uint8 dragonskinGlovesId = ItemId.DragonskinGloves;
        Types.Loot memory dragonskinGlovesItem = LootLib.getItem(dragonskinGlovesId);
        assertTrue(dragonskinGlovesItem.tier == Types.Tier.T2, "dragonskin gloves is T2");
        assertTrue(dragonskinGlovesItem.itemType == Types.ItemType.Blade_or_Hide, "dragonskin gloves is hide");
        assertTrue(dragonskinGlovesItem.slot == Types.Slot.Hand, "dragonskin gloves is hand armor");

        // Studded Leather Gloves
        uint8 studdedLeatherGlovesId = ItemId.StuddedLeatherGloves;
        Types.Loot memory studdedLeatherGlovesItem = LootLib.getItem(studdedLeatherGlovesId);
        assertTrue(studdedLeatherGlovesItem.tier == Types.Tier.T3, "studded leather gloves is T3");
        assertTrue(studdedLeatherGlovesItem.itemType == Types.ItemType.Blade_or_Hide, "studded leather gloves is hide");
        assertTrue(studdedLeatherGlovesItem.slot == Types.Slot.Hand, "studded leather gloves is hand");

        // Hard Leather Gloves
        uint8 hardLeatherGlovesId = ItemId.HardLeatherGloves;
        Types.Loot memory hardLeatherGlovesItem = LootLib.getItem(hardLeatherGlovesId);
        assertTrue(hardLeatherGlovesItem.tier == Types.Tier.T4, "hard leather gloves is T4");
        assertTrue(hardLeatherGlovesItem.itemType == Types.ItemType.Blade_or_Hide, "hard leather gloves is hide");
        assertTrue(hardLeatherGlovesItem.slot == Types.Slot.Hand, "hard leather gloves is hand");

        // Leather Gloves
        uint8 leatherGlovesId = ItemId.LeatherGloves;
        Types.Loot memory leatherGlovesItem = LootLib.getItem(leatherGlovesId);
        assertTrue(leatherGlovesItem.tier == Types.Tier.T5, "leather gloves is T5");
        assertTrue(leatherGlovesItem.itemType == Types.ItemType.Blade_or_Hide, "leather gloves is hide");
        assertTrue(leatherGlovesItem.slot == Types.Slot.Hand, "leather gloves is hand armor");

        // Warhammer
        uint8 warhammerId = ItemId.Warhammer;
        Types.Loot memory warhammerItem = LootLib.getItem(warhammerId);
        assertTrue(warhammerItem.tier == Types.Tier.T1, "warhammer is T1");
        assertTrue(warhammerItem.itemType == Types.ItemType.Bludgeon_or_Metal, "warhammer is bludgeon");
        assertTrue(warhammerItem.slot == Types.Slot.Weapon, "warhammer is weapon");

        // Quarterstaff
        uint8 quarterstaffId = ItemId.Quarterstaff;
        Types.Loot memory quarterstaffItem = LootLib.getItem(quarterstaffId);
        assertTrue(quarterstaffItem.tier == Types.Tier.T2, "quarterstaff is T2");
        assertTrue(quarterstaffItem.itemType == Types.ItemType.Bludgeon_or_Metal, "quarterstaff is bludgeon");
        assertTrue(quarterstaffItem.slot == Types.Slot.Weapon, "quarterstaff is weapon");

        // Maul
        uint8 maulId = ItemId.Maul;
        Types.Loot memory maulItem = LootLib.getItem(maulId);
        assertTrue(maulItem.tier == Types.Tier.T3, "maul is T3");
        assertTrue(maulItem.itemType == Types.ItemType.Bludgeon_or_Metal, "maul is bludgeon");
        assertTrue(maulItem.slot == Types.Slot.Weapon, "maul is weapon");

        // Mace
        uint8 maceId = ItemId.Mace;
        Types.Loot memory maceItem = LootLib.getItem(maceId);
        assertTrue(maceItem.tier == Types.Tier.T4, "mace is T4");
        assertTrue(maceItem.itemType == Types.ItemType.Bludgeon_or_Metal, "mace is bludgeon");
        assertTrue(maceItem.slot == Types.Slot.Weapon, "mace is weapon");

        // Club
        uint8 clubId = ItemId.Club;
        Types.Loot memory clubItem = LootLib.getItem(clubId);
        assertTrue(clubItem.tier == Types.Tier.T5, "club is T5");
        assertTrue(clubItem.itemType == Types.ItemType.Bludgeon_or_Metal, "club is bludgeon");
        assertTrue(clubItem.slot == Types.Slot.Weapon, "club is weapon");
    }

    function test_get_slot() public pure {
        // Weapons
        uint8 katana = ItemId.Katana;
        Types.Slot katanaSlot = LootLib.getSlot(katana);
        assertTrue(katanaSlot == Types.Slot.Weapon, "katana is weapon slot");

        uint8 warhammer = ItemId.Warhammer;
        Types.Slot warhammerSlot = LootLib.getSlot(warhammer);
        assertTrue(warhammerSlot == Types.Slot.Weapon, "warhammer is weapon slot");

        uint8 quarterstaff = ItemId.Quarterstaff;
        Types.Slot quarterstaffSlot = LootLib.getSlot(quarterstaff);
        assertTrue(quarterstaffSlot == Types.Slot.Weapon, "quarterstaff is weapon slot");

        uint8 maul = ItemId.Maul;
        Types.Slot maulSlot = LootLib.getSlot(maul);
        assertTrue(maulSlot == Types.Slot.Weapon, "maul is weapon slot");

        uint8 mace = ItemId.Mace;
        Types.Slot maceSlot = LootLib.getSlot(mace);
        assertTrue(maceSlot == Types.Slot.Weapon, "mace is weapon slot");

        uint8 club = ItemId.Club;
        Types.Slot clubSlot = LootLib.getSlot(club);
        assertTrue(clubSlot == Types.Slot.Weapon, "club is weapon slot");

        uint8 falchion = ItemId.Falchion;
        Types.Slot falchionSlot = LootLib.getSlot(falchion);
        assertTrue(falchionSlot == Types.Slot.Weapon, "falchion is weapon slot");

        uint8 scimitar = ItemId.Scimitar;
        Types.Slot scimitarSlot = LootLib.getSlot(scimitar);
        assertTrue(scimitarSlot == Types.Slot.Weapon, "scimitar is weapon slot");

        uint8 longSword = ItemId.LongSword;
        Types.Slot longSwordSlot = LootLib.getSlot(longSword);
        assertTrue(longSwordSlot == Types.Slot.Weapon, "long sword is weapon slot");

        uint8 shortSword = ItemId.ShortSword;
        Types.Slot shortSwordSlot = LootLib.getSlot(shortSword);
        assertTrue(shortSwordSlot == Types.Slot.Weapon, "short sword is weapon slot");

        uint8 ghostWand = ItemId.GhostWand;
        Types.Slot ghostWandSlot = LootLib.getSlot(ghostWand);
        assertTrue(ghostWandSlot == Types.Slot.Weapon, "ghost wand is weapon slot");

        uint8 graveWand = ItemId.GraveWand;
        Types.Slot graveWandSlot = LootLib.getSlot(graveWand);
        assertTrue(graveWandSlot == Types.Slot.Weapon, "grave wand is weapon slot");

        uint8 boneWand = ItemId.BoneWand;
        Types.Slot boneWandSlot = LootLib.getSlot(boneWand);
        assertTrue(boneWandSlot == Types.Slot.Weapon, "bone wand is weapon slot");

        uint8 wand = ItemId.Wand;
        Types.Slot wandSlot = LootLib.getSlot(wand);
        assertTrue(wandSlot == Types.Slot.Weapon, "wand is weapon slot");

        uint8 grimoire = ItemId.Grimoire;
        Types.Slot grimoireSlot = LootLib.getSlot(grimoire);
        assertTrue(grimoireSlot == Types.Slot.Weapon, "grimoire is weapon slot");

        uint8 chronicle = ItemId.Chronicle;
        Types.Slot chronicleSlot = LootLib.getSlot(chronicle);
        assertTrue(chronicleSlot == Types.Slot.Weapon, "chronicle is weapon slot");

        uint8 tome = ItemId.Tome;
        Types.Slot tomeSlot = LootLib.getSlot(tome);
        assertTrue(tomeSlot == Types.Slot.Weapon, "tome is weapon slot");

        uint8 book = ItemId.Book;
        Types.Slot bookSlot = LootLib.getSlot(book);
        assertTrue(bookSlot == Types.Slot.Weapon, "book is weapon slot");

        // Chest items
        uint8[] memory chestItems = new uint8[](15);
        chestItems[0] = ItemId.DivineRobe;
        chestItems[1] = ItemId.SilkRobe;
        chestItems[2] = ItemId.LinenRobe;
        chestItems[3] = ItemId.Robe;
        chestItems[4] = ItemId.Shirt;
        chestItems[5] = ItemId.DemonHusk;
        chestItems[6] = ItemId.DragonskinArmor;
        chestItems[7] = ItemId.StuddedLeatherArmor;
        chestItems[8] = ItemId.HardLeatherArmor;
        chestItems[9] = ItemId.LeatherArmor;
        chestItems[10] = ItemId.HolyChestplate;
        chestItems[11] = ItemId.OrnateChestplate;
        chestItems[12] = ItemId.PlateMail;
        chestItems[13] = ItemId.ChainMail;
        chestItems[14] = ItemId.RingMail;

        for (uint i = 0; i < chestItems.length; i++) {
            Types.Slot slot = LootLib.getSlot(chestItems[i]);
            assertTrue(slot == Types.Slot.Chest, "Chest item has incorrect slot");
        }

        // Head items
        uint8[] memory headItems = new uint8[](15);
        headItems[0] = ItemId.AncientHelm;
        headItems[1] = ItemId.OrnateHelm;
        headItems[2] = ItemId.GreatHelm;
        headItems[3] = ItemId.FullHelm;
        headItems[4] = ItemId.Helm;
        headItems[5] = ItemId.DemonCrown;
        headItems[6] = ItemId.DragonsCrown;
        headItems[7] = ItemId.WarCap;
        headItems[8] = ItemId.LeatherCap;
        headItems[9] = ItemId.Cap;
        headItems[10] = ItemId.Crown;
        headItems[11] = ItemId.DivineHood;
        headItems[12] = ItemId.SilkHood;
        headItems[13] = ItemId.LinenHood;
        headItems[14] = ItemId.Hood;

        for (uint i = 0; i < headItems.length; i++) {
            Types.Slot slot = LootLib.getSlot(headItems[i]);
            assertTrue(slot == Types.Slot.Head, "Head item has incorrect slot");
        }

        // Waist items
        uint8[] memory waistItems = new uint8[](15);
        waistItems[0] = ItemId.OrnateBelt;
        waistItems[1] = ItemId.WarBelt;
        waistItems[2] = ItemId.PlatedBelt;
        waistItems[3] = ItemId.MeshBelt;
        waistItems[4] = ItemId.HeavyBelt;
        waistItems[5] = ItemId.DemonhideBelt;
        waistItems[6] = ItemId.DragonskinBelt;
        waistItems[7] = ItemId.StuddedLeatherBelt;
        waistItems[8] = ItemId.HardLeatherBelt;
        waistItems[9] = ItemId.LeatherBelt;
        waistItems[10] = ItemId.BrightsilkSash;
        waistItems[11] = ItemId.SilkSash;
        waistItems[12] = ItemId.WoolSash;
        waistItems[13] = ItemId.LinenSash;
        waistItems[14] = ItemId.Sash;

        for (uint i = 0; i < waistItems.length; i++) {
            Types.Slot slot = LootLib.getSlot(waistItems[i]);
            assertTrue(slot == Types.Slot.Waist, "Waist item has incorrect slot");
        }

        // Foot items
        uint8[] memory footItems = new uint8[](15);
        footItems[0] = ItemId.HolyGreaves;
        footItems[1] = ItemId.OrnateGreaves;
        footItems[2] = ItemId.Greaves;
        footItems[3] = ItemId.ChainBoots;
        footItems[4] = ItemId.HeavyBoots;
        footItems[5] = ItemId.DemonhideBoots;
        footItems[6] = ItemId.DragonskinBoots;
        footItems[7] = ItemId.StuddedLeatherBoots;
        footItems[8] = ItemId.HardLeatherBoots;
        footItems[9] = ItemId.LeatherBoots;
        footItems[10] = ItemId.DivineSlippers;
        footItems[11] = ItemId.SilkSlippers;
        footItems[12] = ItemId.WoolShoes;
        footItems[13] = ItemId.LinenShoes;
        footItems[14] = ItemId.Shoes;

        for (uint i = 0; i < footItems.length; i++) {
            Types.Slot slot = LootLib.getSlot(footItems[i]);
            assertTrue(slot == Types.Slot.Foot, "Foot item has incorrect slot");
        }

        // Hand items
        uint8[] memory handItems = new uint8[](15);
        handItems[0] = ItemId.HolyGauntlets;
        handItems[1] = ItemId.OrnateGauntlets;
        handItems[2] = ItemId.Gauntlets;
        handItems[3] = ItemId.ChainGloves;
        handItems[4] = ItemId.HeavyGloves;
        handItems[5] = ItemId.DemonsHands;
        handItems[6] = ItemId.DragonskinGloves;
        handItems[7] = ItemId.StuddedLeatherGloves;
        handItems[8] = ItemId.HardLeatherGloves;
        handItems[9] = ItemId.LeatherGloves;
        handItems[10] = ItemId.DivineGloves;
        handItems[11] = ItemId.SilkGloves;
        handItems[12] = ItemId.WoolGloves;
        handItems[13] = ItemId.LinenGloves;
        handItems[14] = ItemId.Gloves;

        for (uint i = 0; i < handItems.length; i++) {
            Types.Slot slot = LootLib.getSlot(handItems[i]);
            assertTrue(slot == Types.Slot.Hand, "Hand item has incorrect slot");
        }

        // Neck items
        uint8[] memory neckItems = new uint8[](3);
        neckItems[0] = ItemId.Necklace;
        neckItems[1] = ItemId.Amulet;
        neckItems[2] = ItemId.Pendant;

        for (uint i = 0; i < neckItems.length; i++) {
            Types.Slot slot = LootLib.getSlot(neckItems[i]);
            assertTrue(slot == Types.Slot.Neck, "Neck item has incorrect slot");
        }

        // Ring items
        uint8[] memory ringItems = new uint8[](5);
        ringItems[0] = ItemId.GoldRing;
        ringItems[1] = ItemId.SilverRing;
        ringItems[2] = ItemId.BronzeRing;
        ringItems[3] = ItemId.PlatinumRing;
        ringItems[4] = ItemId.TitaniumRing;

        for (uint i = 0; i < ringItems.length; i++) {
            Types.Slot slot = LootLib.getSlot(ringItems[i]);
            assertTrue(slot == Types.Slot.Ring, "Ring item has incorrect slot");
        }
    }

    function test_get_tier() public pure {
        // Pendant
        uint8 pendant = ItemId.Pendant;
        Types.Tier pendantTier = LootLib.getTier(pendant);
        assertTrue(pendantTier == Types.Tier.T1, "pendant is T1");

        // Necklace
        uint8 necklace = ItemId.Necklace;
        Types.Tier necklaceTier = LootLib.getTier(necklace);
        assertTrue(necklaceTier == Types.Tier.T1, "necklace is T1");

        // Amulet
        uint8 amulet = ItemId.Amulet;
        Types.Tier amuletTier = LootLib.getTier(amulet);
        assertTrue(amuletTier == Types.Tier.T1, "amulet is T1");

        // Silver Ring
        uint8 silverRing = ItemId.SilverRing;
        Types.Tier silverRingTier = LootLib.getTier(silverRing);
        assertTrue(silverRingTier == Types.Tier.T2, "silver ring is T2");

        // Bronze Ring
        uint8 bronzeRing = ItemId.BronzeRing;
        Types.Tier bronzeRingTier = LootLib.getTier(bronzeRing);
        assertTrue(bronzeRingTier == Types.Tier.T3, "bronze ring is T3");

        // Platinum Ring
        uint8 platinumRing = ItemId.PlatinumRing;
        Types.Tier platinumRingTier = LootLib.getTier(platinumRing);
        assertTrue(platinumRingTier == Types.Tier.T1, "platinum ring is T1");

        // Titanium Ring
        uint8 titaniumRing = ItemId.TitaniumRing;
        Types.Tier titaniumRingTier = LootLib.getTier(titaniumRing);
        assertTrue(titaniumRingTier == Types.Tier.T1, "titanium ring is T1");

        // Gold Ring
        uint8 goldRing = ItemId.GoldRing;
        Types.Tier goldRingTier = LootLib.getTier(goldRing);
        assertTrue(goldRingTier == Types.Tier.T1, "gold ring is T1");

        // Ghost Wand
        uint8 ghostWand = ItemId.GhostWand;
        Types.Tier ghostWandTier = LootLib.getTier(ghostWand);
        assertTrue(ghostWandTier == Types.Tier.T1, "ghost wand is T1");

        // Grave Wand
        uint8 graveWand = ItemId.GraveWand;
        Types.Tier graveWandTier = LootLib.getTier(graveWand);
        assertTrue(graveWandTier == Types.Tier.T2, "grave wand is T2");

        // Bone Wand
        uint8 boneWand = ItemId.BoneWand;
        Types.Tier boneWandTier = LootLib.getTier(boneWand);
        assertTrue(boneWandTier == Types.Tier.T3, "bone wand is T3");

        // Wand
        uint8 wand = ItemId.Wand;
        Types.Tier wandTier = LootLib.getTier(wand);
        assertTrue(wandTier == Types.Tier.T5, "wand is T5");

        // Grimoire
        uint8 grimoire = ItemId.Grimoire;
        Types.Tier grimoireTier = LootLib.getTier(grimoire);
        assertTrue(grimoireTier == Types.Tier.T1, "grimoire is T1");

        // Chronicle
        uint8 chronicle = ItemId.Chronicle;
        Types.Tier chronicleTier = LootLib.getTier(chronicle);
        assertTrue(chronicleTier == Types.Tier.T2, "chronicle is T2");

        // Tome
        uint8 tome = ItemId.Tome;
        Types.Tier tomeTier = LootLib.getTier(tome);
        assertTrue(tomeTier == Types.Tier.T3, "tome is T3");

        // Book
        uint8 book = ItemId.Book;
        Types.Tier bookTier = LootLib.getTier(book);
        assertTrue(bookTier == Types.Tier.T5, "book is T5");

        // Divine Robe
        uint8 divineRobe = ItemId.DivineRobe;
        Types.Tier divineRobeTier = LootLib.getTier(divineRobe);
        assertTrue(divineRobeTier == Types.Tier.T1, "divine robe is T1");

        // Silk Robe
        uint8 silkRobe = ItemId.SilkRobe;
        Types.Tier silkRobeTier = LootLib.getTier(silkRobe);
        assertTrue(silkRobeTier == Types.Tier.T2, "silk robe is T2");

        // Linen Robe
        uint8 linenRobe = ItemId.LinenRobe;
        Types.Tier linenRobeTier = LootLib.getTier(linenRobe);
        assertTrue(linenRobeTier == Types.Tier.T3, "linen robe is T3");

        // Robe
        uint8 robe = ItemId.Robe;
        Types.Tier robeTier = LootLib.getTier(robe);
        assertTrue(robeTier == Types.Tier.T4, "robe is T4");

        // Shirt
        uint8 shirt = ItemId.Shirt;
        Types.Tier shirtTier = LootLib.getTier(shirt);
        assertTrue(shirtTier == Types.Tier.T5, "shirt is T5");

        // Undefined uint8 (casting 255 to ItemId)
        Types. Tier undefinedTier = LootLib.getTier(255);
        assertTrue(undefinedTier == Types.Tier.None, "undefined is None");
    }

    function test_get_type() public pure {
        // Warhammer
        uint8 warhammer = ItemId.Warhammer;
        Types.ItemType warhammerType = LootLib.getType(warhammer);
        assertTrue(warhammerType == Types.ItemType.Bludgeon_or_Metal, "warhammer is blunt");

        // Quarterstaff
        uint8 quarterstaff = ItemId.Quarterstaff;
        Types.ItemType quarterstaffType = LootLib.getType(quarterstaff);
        assertTrue(quarterstaffType == Types.ItemType.Bludgeon_or_Metal, "quarterstaff is blunt");

        // Maul
        uint8 maul = ItemId.Maul;
        Types.ItemType maulType = LootLib.getType(maul);
        assertTrue(maulType == Types.ItemType.Bludgeon_or_Metal, "maul is blunt");

        // Mace
        uint8 mace = ItemId.Mace;
        Types.ItemType maceType = LootLib.getType(mace);
        assertTrue(maceType == Types.ItemType.Bludgeon_or_Metal, "mace is blunt");

        // Club
        uint8 club = ItemId.Club;
        Types.ItemType clubType = LootLib.getType(club);
        assertTrue(clubType == Types.ItemType.Bludgeon_or_Metal, "club is blunt");

        // Katana
        uint8 katana = ItemId.Katana;
        Types.ItemType katanaType = LootLib.getType(katana);
        assertTrue(katanaType == Types.ItemType.Blade_or_Hide, "katana is blade");

        // Falchion
        uint8 falchion = ItemId.Falchion;
        Types.ItemType falchionType = LootLib.getType(falchion);
        assertTrue(falchionType == Types.ItemType.Blade_or_Hide, "falchion is blade");

        // Scimitar
        uint8 scimitar = ItemId.Scimitar;
        Types.ItemType scimitarType = LootLib.getType(scimitar);
        assertTrue(scimitarType == Types.ItemType.Blade_or_Hide, "scimitar is blade");

        // Long Sword
        uint8 longSword = ItemId.LongSword;
        Types.ItemType longSwordType = LootLib.getType(longSword);
        assertTrue(longSwordType == Types.ItemType.Blade_or_Hide, "long sword is blade");

        // Short Sword
        uint8 shortSword = ItemId.ShortSword;
        Types.ItemType shortSwordType = LootLib.getType(shortSword);
        assertTrue(shortSwordType == Types.ItemType.Blade_or_Hide, "short sword is blade");

        // Ghost Wand
        uint8 ghostWand = ItemId.GhostWand;
        Types.ItemType ghostWandType = LootLib.getType(ghostWand);
        assertTrue(ghostWandType == Types.ItemType.Magic_or_Cloth, "ghost wand is magic");

        // Grave Wand
        uint8 graveWand = ItemId.GraveWand;
        Types.ItemType graveWandType = LootLib.getType(graveWand);
        assertTrue(graveWandType == Types.ItemType.Magic_or_Cloth, "grave wand is magic");

        // Bone Wand
        uint8 boneWand = ItemId.BoneWand;
        Types.ItemType boneWandType = LootLib.getType(boneWand);
        assertTrue(boneWandType == Types.ItemType.Magic_or_Cloth, "bone wand is magic");

        // Wand
        uint8 wand = ItemId.Wand;
        Types.ItemType wandType = LootLib.getType(wand);
        assertTrue(wandType == Types.ItemType.Magic_or_Cloth, "wand is magic");

        // Grimoire
        uint8 grimoire = ItemId.Grimoire;
        Types.ItemType grimoireType = LootLib.getType(grimoire);
        assertTrue(grimoireType == Types.ItemType.Magic_or_Cloth, "grimoire is magic");

        // Chronicle
        uint8 chronicle = ItemId.Chronicle;
        Types.ItemType chronicleType = LootLib.getType(chronicle);
        assertTrue(chronicleType == Types.ItemType.Magic_or_Cloth, "chronicle is magic");

        // Tome
        uint8 tome = ItemId.Tome;
        Types.ItemType tomeType = LootLib.getType(tome);
        assertTrue(tomeType == Types.ItemType.Magic_or_Cloth, "tome is magic");

        // Book
        uint8 book = ItemId.Book;
        Types.ItemType bookType = LootLib.getType(book);
        assertTrue(bookType == Types.ItemType.Magic_or_Cloth, "book is magic");

        // Divine Robe
        uint8 divineRobe = ItemId.DivineRobe;
        Types.ItemType divineRobeType = LootLib.getType(divineRobe);
        assertTrue(divineRobeType == Types.ItemType.Magic_or_Cloth, "divine robe is cloth");

        // Silk Robe
        uint8 silkRobe = ItemId.SilkRobe;
        Types.ItemType silkRobeType = LootLib.getType(silkRobe);
        assertTrue(silkRobeType == Types.ItemType.Magic_or_Cloth, "silk robe is cloth");

        // Linen Robe
        uint8 linenRobe = ItemId.LinenRobe;
        Types.ItemType linenRobeType = LootLib.getType(linenRobe);
        assertTrue(linenRobeType == Types.ItemType.Magic_or_Cloth, "linen robe is cloth");

        // Robe
        uint8 robe = ItemId.Robe;
        Types.ItemType robeType = LootLib.getType(robe);
        assertTrue(robeType == Types.ItemType.Magic_or_Cloth, "robe is cloth");

        // Shirt
        uint8 shirt = ItemId.Shirt;
        Types.ItemType shirtType = LootLib.getType(shirt);
        assertTrue(shirtType == Types.ItemType.Magic_or_Cloth, "shirt is cloth");

        // Demon Husk
        uint8 demonHusk = ItemId.DemonHusk;
        Types.ItemType demonHuskType = LootLib.getType(demonHusk);
        assertTrue(demonHuskType == Types.ItemType.Blade_or_Hide, "demon husk is hide");

        // Dragonskin Armor
        uint8 dragonskinArmor = ItemId.DragonskinArmor;
        Types.ItemType dragonskinArmorType = LootLib.getType(dragonskinArmor);
        assertTrue(dragonskinArmorType == Types.ItemType.Blade_or_Hide, "dragonskin armor is hide");

        // Studded Leather Armor
        uint8 studdedLeatherArmor = ItemId.StuddedLeatherArmor;
        Types.ItemType studdedLeatherArmorType = LootLib.getType(studdedLeatherArmor);
        assertTrue(studdedLeatherArmorType == Types.ItemType.Blade_or_Hide, "studded leather armor is hide");

        // Hard Leather Armor
        uint8 hardLeatherArmor = ItemId.HardLeatherArmor;
        Types.ItemType hardLeatherArmorType = LootLib.getType(hardLeatherArmor);
        assertTrue(hardLeatherArmorType == Types.ItemType.Blade_or_Hide, "hard leather armor is hide");

        // Leather Armor
        uint8 leatherArmor = ItemId.LeatherArmor;
        Types.ItemType leatherArmorType = LootLib.getType(leatherArmor);
        assertTrue(leatherArmorType == Types.ItemType.Blade_or_Hide, "leather armor is hide");

        // Holy Chestplate
        uint8 holyChestplate = ItemId.HolyChestplate;
        Types.ItemType holyChestplateType = LootLib.getType(holyChestplate);
        assertTrue(holyChestplateType == Types.ItemType.Bludgeon_or_Metal, "holy chestplate is metal");

        // Ornate Chestplate
        uint8 ornateChestplate = ItemId.OrnateChestplate;
        Types.ItemType ornateChestplateType = LootLib.getType(ornateChestplate);
        assertTrue(ornateChestplateType == Types.ItemType.Bludgeon_or_Metal, "ornate chestplate is metal");

        // Plate Mail
        uint8 plateMail = ItemId.PlateMail;
        Types.ItemType plateMailType = LootLib.getType(plateMail);
        assertTrue(plateMailType == Types.ItemType.Bludgeon_or_Metal, "plate mail is metal");

        // Chain Mail
        uint8 chainMail = ItemId.ChainMail;
        Types.ItemType chainMailType = LootLib.getType(chainMail);
        assertTrue(chainMailType == Types.ItemType.Bludgeon_or_Metal, "chain mail is metal");

        // Ring Mail
        uint8 ringMail = ItemId.RingMail;
        Types.ItemType ringMailType = LootLib.getType(ringMail);
        assertTrue(ringMailType == Types.ItemType.Bludgeon_or_Metal, "ring mail is metal");

        // Ancient Helm
        uint8 ancientHelm = ItemId.AncientHelm;
        Types.ItemType ancientHelmType = LootLib.getType(ancientHelm);
        assertTrue(ancientHelmType == Types.ItemType.Bludgeon_or_Metal, "ancient helm is metal");

        // Ornate Helm
        uint8 ornateHelm = ItemId.OrnateHelm;
        Types.ItemType ornateHelmType = LootLib.getType(ornateHelm);
        assertTrue(ornateHelmType == Types.ItemType.Bludgeon_or_Metal, "ornate helm is metal");

        // Great Helm
        uint8 greatHelm = ItemId.GreatHelm;
        Types.ItemType greatHelmType = LootLib.getType(greatHelm);
        assertTrue(greatHelmType == Types.ItemType.Bludgeon_or_Metal, "great helm is metal");

        // Full Helm
        uint8 fullHelm = ItemId.FullHelm;
        Types.ItemType fullHelmType = LootLib.getType(fullHelm);
        assertTrue(fullHelmType == Types.ItemType.Bludgeon_or_Metal, "full helm is metal");

        // Helm
        uint8 helm = ItemId.Helm;
        Types.ItemType helmType = LootLib.getType(helm);
        assertTrue(helmType == Types.ItemType.Bludgeon_or_Metal, "helm is metal");

        // Demon Crown
        uint8 demonCrown = ItemId.DemonCrown;
        Types.ItemType demonCrownType = LootLib.getType(demonCrown);
        assertTrue(demonCrownType == Types.ItemType.Blade_or_Hide, "demon crown is hide");

        // Dragons Crown
        uint8 dragonsCrown = ItemId.DragonsCrown;
        Types.ItemType dragonsCrownType = LootLib.getType(dragonsCrown);
        assertTrue(dragonsCrownType == Types.ItemType.Blade_or_Hide, "dragons crown is hide");

        // War Cap
        uint8 warCap = ItemId.WarCap;
        Types.ItemType warCapType = LootLib.getType(warCap);
        assertTrue(warCapType == Types.ItemType.Blade_or_Hide, "war cap is hide");

        // Leather Cap
        uint8 leatherCap = ItemId.LeatherCap;
        Types.ItemType leatherCapType = LootLib.getType(leatherCap);
        assertTrue(leatherCapType == Types.ItemType.Blade_or_Hide, "leather cap is hide");

        // Cap
        uint8 cap = ItemId.Cap;
        Types.ItemType capType = LootLib.getType(cap);
        assertTrue(capType == Types.ItemType.Blade_or_Hide, "cap is hide");

        // Crown
        uint8 crown = ItemId.Crown;
        Types.ItemType crownType = LootLib.getType(crown);
        assertTrue(crownType == Types.ItemType.Magic_or_Cloth, "crown is cloth");

        // Divine Hood
        uint8 divineHood = ItemId.DivineHood;
        Types.ItemType divineHoodType = LootLib.getType(divineHood);
        assertTrue(divineHoodType == Types.ItemType.Magic_or_Cloth, "divine hood is cloth");

        // Silk Hood
        uint8 silkHood = ItemId.SilkHood;
        Types.ItemType silkHoodType = LootLib.getType(silkHood);
        assertTrue(silkHoodType == Types.ItemType.Magic_or_Cloth, "silk hood is cloth");

        // Linen Hood
        uint8 linenHood = ItemId.LinenHood;
        Types.ItemType linenHoodType = LootLib.getType(linenHood);
        assertTrue(linenHoodType == Types.ItemType.Magic_or_Cloth, "linen hood is cloth");

        // Hood
        uint8 hood = ItemId.Hood;
        Types.ItemType hoodType = LootLib.getType(hood);
        assertTrue(hoodType == Types.ItemType.Magic_or_Cloth, "hood is cloth");

        // Ornate Belt
        uint8 ornateBelt = ItemId.OrnateBelt;
        Types.ItemType ornateBeltType = LootLib.getType(ornateBelt);
        assertTrue(ornateBeltType == Types.ItemType.Bludgeon_or_Metal, "ornate belt is metal");

        // War Belt
        uint8 warBelt = ItemId.WarBelt;
        Types.ItemType warBeltType = LootLib.getType(warBelt);
        assertTrue(warBeltType == Types.ItemType.Bludgeon_or_Metal, "war belt is metal");

        // Plated Belt
        uint8 platedBelt = ItemId.PlatedBelt;
        Types.ItemType platedBeltType = LootLib.getType(platedBelt);
        assertTrue(platedBeltType == Types.ItemType.Bludgeon_or_Metal, "plated belt is metal");

        // Mesh Belt
        uint8 meshBelt = ItemId.MeshBelt;
        Types.ItemType meshBeltType = LootLib.getType(meshBelt);
        assertTrue(meshBeltType == Types.ItemType.Bludgeon_or_Metal, "mesh belt is metal");

        // Heavy Belt
        uint8 heavyBelt = ItemId.HeavyBelt;
        Types.ItemType heavyBeltType = LootLib.getType(heavyBelt);
        assertTrue(heavyBeltType == Types.ItemType.Bludgeon_or_Metal, "heavy belt is metal");

        // Demonhide Belt
        uint8 demonhideBelt = ItemId.DemonhideBelt;
        Types.ItemType demonhideBeltType = LootLib.getType(demonhideBelt);
        assertTrue(demonhideBeltType == Types.ItemType.Blade_or_Hide, "demonhide belt is hide");

        // Dragonskin Belt
        uint8 dragonskinBelt = ItemId.DragonskinBelt;
        Types.ItemType dragonskinBeltType = LootLib.getType(dragonskinBelt);
        assertTrue(dragonskinBeltType == Types.ItemType.Blade_or_Hide, "dragonskin belt is hide");

        // Studded Leather Belt
        uint8 studdedLeatherBelt = ItemId.StuddedLeatherBelt;
        Types.ItemType studdedLeatherBeltType = LootLib.getType(studdedLeatherBelt);
        assertTrue(studdedLeatherBeltType == Types.ItemType.Blade_or_Hide, "studded leather belt is hide");

        // Hard Leather Belt
        uint8 hardLeatherBelt = ItemId.HardLeatherBelt;
        Types.ItemType hardLeatherBeltType = LootLib.getType(hardLeatherBelt);
        assertTrue(hardLeatherBeltType == Types.ItemType.Blade_or_Hide, "hard leather belt is hide");

        // Leather Belt
        uint8 leatherBelt = ItemId.LeatherBelt;
        Types.ItemType leatherBeltType = LootLib.getType(leatherBelt);
        assertTrue(leatherBeltType == Types.ItemType.Blade_or_Hide, "leather belt is hide");

        // Brightsilk Sash
        uint8 brightsilkSash = ItemId.BrightsilkSash;
        Types.ItemType brightsilkSashType = LootLib.getType(brightsilkSash);
        assertTrue(brightsilkSashType == Types.ItemType.Magic_or_Cloth, "brightsilk sash is cloth");

        // Silk Sash
        uint8 silkSash = ItemId.SilkSash;
        Types.ItemType silkSashType = LootLib.getType(silkSash);
        assertTrue(silkSashType == Types.ItemType.Magic_or_Cloth, "silk sash is cloth");

        // Wool Sash
        uint8 woolSash = ItemId.WoolSash;
        Types.ItemType woolSashType = LootLib.getType(woolSash);
        assertTrue(woolSashType == Types.ItemType.Magic_or_Cloth, "wool sash is cloth");

        // Linen Sash
        uint8 linenSash = ItemId.LinenSash;
        Types.ItemType linenSashType = LootLib.getType(linenSash);
        assertTrue(linenSashType == Types.ItemType.Magic_or_Cloth, "linen sash is cloth");

        // Sash
        uint8 sash = ItemId.Sash;
        Types.ItemType sashType = LootLib.getType(sash);
        assertTrue(sashType == Types.ItemType.Magic_or_Cloth, "sash is cloth");

        // Holy Greaves
        uint8 holyGreaves = ItemId.HolyGreaves;
        Types.ItemType holyGreavesType = LootLib.getType(holyGreaves);
        assertTrue(holyGreavesType == Types.ItemType.Bludgeon_or_Metal, "holy greaves is metal");

        // Ornate Greaves
        uint8 ornateGreaves = ItemId.OrnateGreaves;
        Types.ItemType ornateGreavesType = LootLib.getType(ornateGreaves);
        assertTrue(ornateGreavesType == Types.ItemType.Bludgeon_or_Metal, "ornate greaves is metal");

        // Greaves
        uint8 greaves = ItemId.Greaves;
        Types.ItemType greavesType = LootLib.getType(greaves);
        assertTrue(greavesType == Types.ItemType.Bludgeon_or_Metal, "greaves is metal");

        // Chain Boots
        uint8 chainBoots = ItemId.ChainBoots;
        Types.ItemType chainBootsType = LootLib.getType(chainBoots);
        assertTrue(chainBootsType == Types.ItemType.Bludgeon_or_Metal, "chain boots is metal");

        // Heavy Boots
        uint8 heavyBoots = ItemId.HeavyBoots;
        Types.ItemType heavyBootsType = LootLib.getType(heavyBoots);
        assertTrue(heavyBootsType == Types.ItemType.Bludgeon_or_Metal, "heavy boots is metal");

        // Demonhide Boots
        uint8 demonhideBoots = ItemId.DemonhideBoots;
        Types.ItemType demonhideBootsType = LootLib.getType(demonhideBoots);
        assertTrue(demonhideBootsType == Types.ItemType.Blade_or_Hide, "demonhide boots is hide");

        // Dragonskin Boots
        uint8 dragonskinBoots = ItemId.DragonskinBoots;
        Types.ItemType dragonskinBootsType = LootLib.getType(dragonskinBoots);
        assertTrue(dragonskinBootsType == Types.ItemType.Blade_or_Hide, "dragonskin boots is hide");

        // Studded Leather Boots
        uint8 studdedLeatherBoots = ItemId.StuddedLeatherBoots;
        Types.ItemType studdedLeatherBootsType = LootLib.getType(studdedLeatherBoots);
        assertTrue(studdedLeatherBootsType == Types.ItemType.Blade_or_Hide, "studded leather boots is hide");

        // Hard Leather Boots
        uint8 hardLeatherBoots = ItemId.HardLeatherBoots;
        Types.ItemType hardLeatherBootsType = LootLib.getType(hardLeatherBoots);
        assertTrue(hardLeatherBootsType == Types.ItemType.Blade_or_Hide, "hard leather boots is hide");

        // Leather Boots
        uint8 leatherBoots = ItemId.LeatherBoots;
        Types.ItemType leatherBootsType = LootLib.getType(leatherBoots);
        assertTrue(leatherBootsType == Types.ItemType.Blade_or_Hide, "leather boots is hide");

        // Divine Slippers
        uint8 divineSlippers = ItemId.DivineSlippers;
        Types.ItemType divineSlippersType = LootLib.getType(divineSlippers);
        assertTrue(divineSlippersType == Types.ItemType.Magic_or_Cloth, "divine slippers is cloth");

        // Silk Slippers
        uint8 silkSlippers = ItemId.SilkSlippers;
        Types.ItemType silkSlippersType = LootLib.getType(silkSlippers);
        assertTrue(silkSlippersType == Types.ItemType.Magic_or_Cloth, "silk slippers is cloth");

        // Wool Shoes
        uint8 woolShoes = ItemId.WoolShoes;
        Types.ItemType woolShoesType = LootLib.getType(woolShoes);
        assertTrue(woolShoesType == Types.ItemType.Magic_or_Cloth, "wool shoes is cloth");

        // Linen Shoes
        uint8 linenShoes = ItemId.LinenShoes;
        Types.ItemType linenShoesType = LootLib.getType(linenShoes);
        assertTrue(linenShoesType == Types.ItemType.Magic_or_Cloth, "linen shoes is cloth");

        // Shoes
        uint8 shoes = ItemId.Shoes;
        Types.ItemType shoesType = LootLib.getType(shoes);
        assertTrue(shoesType == Types.ItemType.Magic_or_Cloth, "shoes is cloth");

        // Holy Gauntlets
        uint8 holyGauntlets = ItemId.HolyGauntlets;
        Types.ItemType holyGauntletsType = LootLib.getType(holyGauntlets);
        assertTrue(holyGauntletsType == Types.ItemType.Bludgeon_or_Metal, "holy gauntlets is metal");

        // Ornate Gauntlets
        uint8 ornateGauntlets = ItemId.OrnateGauntlets;
        Types.ItemType ornateGauntletsType = LootLib.getType(ornateGauntlets);
        assertTrue(ornateGauntletsType == Types.ItemType.Bludgeon_or_Metal, "ornate gauntlets is metal");

        // Gauntlets
        uint8 gauntlets = ItemId.Gauntlets;
        Types.ItemType gauntletsType = LootLib.getType(gauntlets);
        assertTrue(gauntletsType == Types.ItemType.Bludgeon_or_Metal, "gauntlets is metal");

        // Chain Gloves
        uint8 chainGloves = ItemId.ChainGloves;
        Types.ItemType chainGlovesType = LootLib.getType(chainGloves);
        assertTrue(chainGlovesType == Types.ItemType.Bludgeon_or_Metal, "chain gloves is metal");

        // Heavy Gloves
        uint8 heavyGloves = ItemId.HeavyGloves;
        Types.ItemType heavyGlovesType = LootLib.getType(heavyGloves);
        assertTrue(heavyGlovesType == Types.ItemType.Bludgeon_or_Metal, "heavy gloves is metal");

        // Demons Hands
        uint8 demonsHands = ItemId.DemonsHands;
        Types.ItemType demonsHandsType = LootLib.getType(demonsHands);
        assertTrue(demonsHandsType == Types.ItemType.Blade_or_Hide, "demons hands is hide");

        // Dragonskin Gloves
        uint8 dragonskinGloves = ItemId.DragonskinGloves;
        Types.ItemType dragonskinGlovesType = LootLib.getType(dragonskinGloves);
        assertTrue(dragonskinGlovesType == Types.ItemType.Blade_or_Hide, "dragonskin gloves is hide");

        // Studded Leather Gloves
        uint8 studdedLeatherGloves = ItemId.StuddedLeatherGloves;
        Types.ItemType studdedLeatherGlovesType = LootLib.getType(studdedLeatherGloves);
        assertTrue(studdedLeatherGlovesType == Types.ItemType.Blade_or_Hide, "studded leather gloves is hide");

        // Hard Leather Gloves
        uint8 hardLeatherGloves = ItemId.HardLeatherGloves;
        Types.ItemType hardLeatherGlovesType = LootLib.getType(hardLeatherGloves);
        assertTrue(hardLeatherGlovesType == Types.ItemType.Blade_or_Hide, "hard leather gloves is hide");

        // Leather Gloves
        uint8 leatherGloves = ItemId.LeatherGloves;
        Types.ItemType leatherGlovesType = LootLib.getType(leatherGloves);
        assertTrue(leatherGlovesType == Types.ItemType.Blade_or_Hide, "leather gloves is hide");

        // Necklace
        uint8 necklace = ItemId.Necklace;
        Types.ItemType necklaceType = LootLib.getType(necklace);
        assertTrue(necklaceType == Types.ItemType.Necklace, "necklace is necklace");

        // Amulet
        uint8 amulet = ItemId.Amulet;
        Types.ItemType amuletType = LootLib.getType(amulet);
        assertTrue(amuletType == Types.ItemType.Necklace, "amulet is necklace");

        // Pendant
        uint8 pendant = ItemId.Pendant;
        Types.ItemType pendantType = LootLib.getType(pendant);
        assertTrue(pendantType == Types.ItemType.Necklace, "pendant is necklace");

        // Gold Ring
        uint8 goldRing = ItemId.GoldRing;
        Types.ItemType goldRingType = LootLib.getType(goldRing);
        assertTrue(goldRingType == Types.ItemType.Ring, "gold ring is ring");

        // Silver Ring
        uint8 silverRing = ItemId.SilverRing;
        Types.ItemType silverRingType = LootLib.getType(silverRing);
        assertTrue(silverRingType == Types.ItemType.Ring, "silver ring is ring");

        // Bronze Ring
        uint8 bronzeRing = ItemId.BronzeRing;
        Types.ItemType bronzeRingType = LootLib.getType(bronzeRing);
        assertTrue(bronzeRingType == Types.ItemType.Ring, "bronze ring is ring");

        // Platinum Ring
        uint8 platinumRing = ItemId.PlatinumRing;
        Types.ItemType platinumRingType = LootLib.getType(platinumRing);
        assertTrue(platinumRingType == Types.ItemType.Ring, "platinum ring is ring");

        // Titanium Ring
        uint8 titaniumRing = ItemId.TitaniumRing;
        Types.ItemType titaniumRingType = LootLib.getType(titaniumRing);
        assertTrue(titaniumRingType == Types.ItemType.Ring, "titanium ring is ring");
    }

    function test_get_item_verify_tier() public pure {
        uint8[] memory t1Items = ItemUtils.getT1Items();
        for (uint256 i = 0; i < t1Items.length; i++) {
            Types.Loot memory item = LootLib.getItem(t1Items[i]);
            assertTrue(item.tier == Types.Tier.T1, "item is not tier 1");
        }

        uint8[] memory t2Items = ItemUtils.getT2Items();
        for (uint256 i = 0; i < t2Items.length; i++) {
            Types.Loot memory item = LootLib.getItem(t2Items[i]);
            assertTrue(item.tier == Types.Tier.T2, "item is not tier 2");
        }

        uint8[] memory t3Items = ItemUtils.getT3Items();
        for (uint256 i = 0; i < t3Items.length; i++) {
            Types.Loot memory item = LootLib.getItem(t3Items[i]);
            assertTrue(item.tier == Types.Tier.T3, "item is not tier 3");
        }

        uint8[] memory t4Items = ItemUtils.getT4Items();
        for (uint256 i = 0; i < t4Items.length; i++) {
            Types.Loot memory item = LootLib.getItem(t4Items[i]);
            assertTrue(item.tier == Types.Tier.T4, "item is not tier 4");
        }

        uint8[] memory t5Items = ItemUtils.getT5Items();
        for (uint256 i = 0; i < t5Items.length; i++) {
            Types.Loot memory item = LootLib.getItem(t5Items[i]);
            assertTrue(item.tier == Types.Tier.T5, "item is not tier 5");
        }
    }

    function test_get_item_verify_type() public pure {
        uint8[33] memory magic = [
                        ItemId.GhostWand,
                        ItemId.GraveWand,
                        ItemId.BoneWand,
                        ItemId.Wand,
                        ItemId.Grimoire,
                        ItemId.Chronicle,
                        ItemId.Tome,
                        ItemId.Book,
                        ItemId.DivineRobe,
                        ItemId.SilkRobe,
                        ItemId.LinenRobe,
                        ItemId.Robe,
                        ItemId.Shirt,
                        ItemId.Crown,
                        ItemId.DivineHood,
                        ItemId.SilkHood,
                        ItemId.LinenHood,
                        ItemId.Hood,
                        ItemId.BrightsilkSash,
                        ItemId.SilkSash,
                        ItemId.WoolSash,
                        ItemId.LinenSash,
                        ItemId.Sash,
                        ItemId.DivineSlippers,
                        ItemId.SilkSlippers,
                        ItemId.WoolShoes,
                        ItemId.LinenShoes,
                        ItemId.Shoes,
                        ItemId.DivineGloves,
                        ItemId.SilkGloves,
                        ItemId.WoolGloves,
                        ItemId.LinenGloves,
                        ItemId.Gloves
            ];

        for (uint256 i = 0; i < magic.length; i++) {
            Types.Loot memory item = LootLib.getItem(magic[i]);
            assertTrue(item.itemType == Types.ItemType.Magic_or_Cloth, "item is magic or cloth");
        }

        uint8[30] memory bladesAndHide = [
                        ItemId.Katana,
                        ItemId.Falchion,
                        ItemId.Scimitar,
                        ItemId.LongSword,
                        ItemId.ShortSword,
                        ItemId.DemonHusk,
                        ItemId.DragonskinArmor,
                        ItemId.StuddedLeatherArmor,
                        ItemId.HardLeatherArmor,
                        ItemId.LeatherArmor,
                        ItemId.DemonCrown,
                        ItemId.DragonsCrown,
                        ItemId.WarCap,
                        ItemId.LeatherCap,
                        ItemId.Cap,
                        ItemId.DemonhideBelt,
                        ItemId.DragonskinBelt,
                        ItemId.StuddedLeatherBelt,
                        ItemId.HardLeatherBelt,
                        ItemId.LeatherBelt,
                        ItemId.DemonhideBoots,
                        ItemId.DragonskinBoots,
                        ItemId.StuddedLeatherBoots,
                        ItemId.HardLeatherBoots,
                        ItemId.LeatherBoots,
                        ItemId.DemonsHands,
                        ItemId.DragonskinGloves,
                        ItemId.StuddedLeatherGloves,
                        ItemId.HardLeatherGloves,
                        ItemId.LeatherGloves
            ];

        for (uint256 i = 0; i < bladesAndHide.length; i++) {
            Types.Loot memory item = LootLib.getItem(bladesAndHide[i]);
            assertTrue(item.itemType == Types.ItemType.Blade_or_Hide, "item is blade or hide");
        }

        uint8[25] memory bludgeonAndMetal = [
                        ItemId.Warhammer,
                        ItemId.Quarterstaff,
                        ItemId.Maul,
                        ItemId.Mace,
                        ItemId.Club,
                        ItemId.HolyChestplate,
                        ItemId.OrnateChestplate,
                        ItemId.PlateMail,
                        ItemId.ChainMail,
                        ItemId.RingMail,
                        ItemId.AncientHelm,
                        ItemId.OrnateHelm,
                        ItemId.GreatHelm,
                        ItemId.FullHelm,
                        ItemId.Helm,
                        ItemId.HolyGreaves,
                        ItemId.OrnateGreaves,
                        ItemId.Greaves,
                        ItemId.ChainBoots,
                        ItemId.HeavyBoots,
                        ItemId.HolyGauntlets,
                        ItemId.OrnateGauntlets,
                        ItemId.Gauntlets,
                        ItemId.ChainGloves,
                        ItemId.HeavyGloves
            ];

        for (uint256 i = 0; i < bludgeonAndMetal.length; i++) {
            Types.Loot memory item = LootLib.getItem(bludgeonAndMetal[i]);
            assertTrue(item.itemType == Types.ItemType.Bludgeon_or_Metal, "item is bludgeon or metal");
        }
    }

    function test_get_item_verify_slot() public pure {
        uint8[14] memory weapons = [
                        ItemId.GhostWand,
                        ItemId.GraveWand,
                        ItemId.BoneWand,
                        ItemId.Wand,
                        ItemId.Katana,
                        ItemId.Falchion,
                        ItemId.Scimitar,
                        ItemId.LongSword,
                        ItemId.ShortSword,
                        ItemId.Warhammer,
                        ItemId.Quarterstaff,
                        ItemId.Maul,
                        ItemId.Mace,
                        ItemId.Club
            ];

        for (uint256 i = 0; i < weapons.length; i++) {
            Types.Loot memory item = LootLib.getItem(weapons[i]);
            assertTrue(item.slot == Types.Slot.Weapon, "item is a weapon");
        }

        uint8[15] memory chestArmor = [
                        ItemId.DivineRobe,
                        ItemId.SilkRobe,
                        ItemId.LinenRobe,
                        ItemId.Robe,
                        ItemId.Shirt,
                        ItemId.DemonHusk,
                        ItemId.DragonskinArmor,
                        ItemId.StuddedLeatherArmor,
                        ItemId.HardLeatherArmor,
                        ItemId.LeatherArmor,
                        ItemId.HolyChestplate,
                        ItemId.OrnateChestplate,
                        ItemId.PlateMail,
                        ItemId.ChainMail,
                        ItemId.RingMail
            ];

        for (uint256 i = 0; i < chestArmor.length; i++) {
            Types.Loot memory item = LootLib.getItem(chestArmor[i]);
            assertTrue(item.slot == Types.Slot.Chest, "item is chest armor");
        }

        uint8[15] memory headArmor = [
                        ItemId.Crown,
                        ItemId.DivineHood,
                        ItemId.SilkHood,
                        ItemId.LinenHood,
                        ItemId.Hood,
                        ItemId.DemonCrown,
                        ItemId.DragonsCrown,
                        ItemId.WarCap,
                        ItemId.LeatherCap,
                        ItemId.Cap,
                        ItemId.AncientHelm,
                        ItemId.OrnateHelm,
                        ItemId.GreatHelm,
                        ItemId.FullHelm,
                        ItemId.Helm
            ];

        for (uint256 i = 0; i < headArmor.length; i++) {
            Types.Loot memory item = LootLib.getItem(headArmor[i]);
            assertTrue(item.slot == Types.Slot.Head, "item is head armor");
        }

        uint8[15] memory waistArmor = [
                        ItemId.BrightsilkSash,
                        ItemId.SilkSash,
                        ItemId.WoolSash,
                        ItemId.LinenSash,
                        ItemId.Sash,
                        ItemId.DemonhideBelt,
                        ItemId.DragonskinBelt,
                        ItemId.StuddedLeatherBelt,
                        ItemId.HardLeatherBelt,
                        ItemId.LeatherBelt,
                        ItemId.OrnateBelt,
                        ItemId.WarBelt,
                        ItemId.PlatedBelt,
                        ItemId.MeshBelt,
                        ItemId.HeavyBelt
            ];

        for (uint256 i = 0; i < waistArmor.length; i++) {
            Types.Loot memory item = LootLib.getItem(waistArmor[i]);
            assertTrue(item.slot == Types.Slot.Waist, "item is waist armor");
        }

        uint8[15] memory handArmor = [
                        ItemId.DivineGloves,
                        ItemId.SilkGloves,
                        ItemId.WoolGloves,
                        ItemId.LinenGloves,
                        ItemId.Gloves,
                        ItemId.DemonsHands,
                        ItemId.DragonskinGloves,
                        ItemId.StuddedLeatherGloves,
                        ItemId.HardLeatherGloves,
                        ItemId.LeatherGloves,
                        ItemId.HolyGauntlets,
                        ItemId.OrnateGauntlets,
                        ItemId.Gauntlets,
                        ItemId.ChainGloves,
                        ItemId.HeavyGloves
            ];

        for (uint256 i = 0; i < handArmor.length; i++) {
            Types.Loot memory item = LootLib.getItem(handArmor[i]);
            assertTrue(item.slot == Types.Slot.Hand, "item is hand armor");
        }

        uint8[15] memory footArmor = [
                        ItemId.DivineSlippers,
                        ItemId.SilkSlippers,
                        ItemId.WoolShoes,
                        ItemId.LinenShoes,
                        ItemId.Shoes,
                        ItemId.DemonhideBoots,
                        ItemId.DragonskinBoots,
                        ItemId.StuddedLeatherBoots,
                        ItemId.HardLeatherBoots,
                        ItemId.LeatherBoots,
                        ItemId.HolyGreaves,
                        ItemId.OrnateGreaves,
                        ItemId.Greaves,
                        ItemId.ChainBoots,
                        ItemId.HeavyBoots
            ];

        for (uint256 i = 0; i < footArmor.length; i++) {
            Types.Loot memory item = LootLib.getItem(footArmor[i]);
            assertTrue(item.slot == Types.Slot.Foot, "item is foot armor");
        }
    }

    function test_get_item_range_check() public pure {
        for (uint8 itemIndex = 1; itemIndex <= 101; itemIndex++) {
            Types.Loot memory item = LootLib.getItem(itemIndex);
            assertTrue(item.id != 0, "item should exist");
        }
    }

    function test_get_item_zero() public pure {
        Types.Loot memory item = LootLib.getItem(0);
        assertTrue(item.id == 0, "item id is 0");
        assertTrue(item.tier == Types.Tier.None, "item is tier none");
        assertTrue(item.slot == Types.Slot.None, "item is slot none");
        assertTrue(item.itemType == Types.ItemType.None, "item is type none");
    }

    function test_get_item_out_of_bounds() public pure {
        Types.Loot memory item = LootLib.getItem(102);
        assertTrue(item.id == 0, "item id is 0");
        assertTrue(item.tier == Types.Tier.None, "item is tier none");
        assertTrue(item.slot == Types.Slot.None, "item is slot none");
        assertTrue(item.itemType == Types.ItemType.None, "item is type none");
    }

    function test_get_slot_length() public pure {
        assertEq(LootLib.getSlotLength(Types.Slot.None), 0, "None slot should return 0");
        assertEq(LootLib.getSlotLength(Types.Slot.Weapon), ItemSlotLength.SlotItemsLengthWeapon, "Incorrect weapon slot length");
        assertEq(LootLib.getSlotLength(Types.Slot.Chest), ItemSlotLength.SlotItemsLengthChest, "Incorrect chest slot length");
        assertEq(LootLib.getSlotLength(Types.Slot.Head), ItemSlotLength.SlotItemsLengthHead, "Incorrect head slot length");
        assertEq(LootLib.getSlotLength(Types.Slot.Waist), ItemSlotLength.SlotItemsLengthWaist, "Incorrect waist slot length");
        assertEq(LootLib.getSlotLength(Types.Slot.Foot), ItemSlotLength.SlotItemsLengthFoot, "Incorrect foot slot length");
        assertEq(LootLib.getSlotLength(Types.Slot.Hand), ItemSlotLength.SlotItemsLengthHand, "Incorrect hand slot length");
        assertEq(LootLib.getSlotLength(Types.Slot.Neck), ItemSlotLength.SlotItemsLengthNeck, "Incorrect neck slot length");
        assertEq(LootLib.getSlotLength(Types.Slot.Ring), ItemSlotLength.SlotItemsLengthRing, "Incorrect ring slot length");
    }
}