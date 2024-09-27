// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import "../../../contracts/libraries/Types.sol";

import {LootSettings, ItemId, ItemNameSuffix} from  "../../../contracts/libraries/loot/LootConstants.sol";
import {LootLib} from  "../../../contracts/libraries/loot/LootLib.sol";
import {NameUtils} from  "../../../contracts/libraries/loot/utils/NameUtils.sol";

contract LootLibTest is Test {
    // Test function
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

    function test_prefix2_assignments() public {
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

    function test_prefix1_assignment() public {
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
}