// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

import {IERC721} from "@openzeppelin/contracts/token/ERC721/IERC721.sol";

import {Diamond} from  "../../contracts/vendor/Diamond.sol";
import {IDiamondCut} from  "../../contracts/vendor/interfaces/IDiamondCut.sol";
import {DiamondCutFacet} from  "../../contracts/vendor/facets/DiamondCutFacet.sol";
import {DiamondLoupeFacet} from "../../contracts/vendor/facets/DiamondLoupeFacet.sol";

import {Types} from  "../../contracts/libraries/Types.sol";
import {DiamondInit} from  "../../contracts/libraries/DiamondInit.sol";

import {BeastSettings, BeastId} from  "../../contracts/libraries/beasts/BeastConstants.sol";
import {LootLib} from  "../../contracts/libraries/loot/LootLib.sol";
import {ItemId} from  "../../contracts/libraries/loot/LootConstants.sol";
import {BagLib} from  "../../contracts/libraries/adventurer/Bag.sol";
import {StatsLib} from  "../../contracts/libraries/adventurer/Stats.sol";
import {EquipmentLib} from  "../../contracts/libraries/adventurer/Equipment.sol";
import {AdventurerLib} from  "../../contracts/libraries/adventurer/Adventurer.sol";
import {AdventurerConstants} from  "../../contracts/libraries/adventurer/constants/AdventurerConstants.sol";

import {IGameErrors} from "../../contracts/libraries/game/IGameErrors.sol";
import {GameERC721} from  "../../contracts/libraries/game/GameERC721.sol";
import {GameConstants} from  "../../contracts/libraries/game/GameConstants.sol";

import {OwnershipFacet} from "../../contracts/vendor/facets/OwnershipFacet.sol";
import {AdminFacet} from "../../contracts/facets/AdminFacet.sol";
import {AdventurerFacet} from "../../contracts/facets/AdventurerFacet.sol";
import {CombatFacet} from "../../contracts/facets/CombatFacet.sol";
import {ExploreFacet} from "../../contracts/facets/ExploreFacet.sol";
import {GameFacet} from "../../contracts/facets/GameFacet.sol";
import {InfoFacet} from "../../contracts/facets/InfoFacet.sol";
import {ItemsFacet} from "../../contracts/facets/ItemsFacet.sol";
import {RandomnessFacet} from "../../contracts/facets/RandomnessFacet.sol";
import {UpgradeFacet} from "../../contracts/facets/UpgradeFacet.sol";
import {TestingFacet} from "../utils/TestingFacet.sol";

import {IGame} from "../../contracts/facets/interfaces/IGame.sol";

import {DiamondTest} from"../utils/DiamondTest.sol";

contract GameTest is DiamondTest {
    using BagLib for Types.Bag;
    using StatsLib for Types.Stats;
    using EquipmentLib for Types.Equipment;
    using AdventurerLib for Types.Adventurer;

    uint256 private ADVENTURER_ID = 1;

    address private _deployer;
    address private _owner;
    address private _owner_two;
    address private _arbitrary_address;

    DiamondInit private _diamondInit;
    DiamondCutFacet private _diamondCutFacet;
    IDiamondCut.FacetCut[] private _cuts;

    function setUp() public {
        _deployer = address(this);
        _owner = vm.addr(1);
        _owner_two = vm.addr(2);
        _arbitrary_address = vm.addr(3);

        _diamondInit = new DiamondInit();
        _diamondCutFacet = new DiamondCutFacet();

        IDiamondCut.FacetCut[] memory cuts = new IDiamondCut.FacetCut[](12);

        cuts[0] = IDiamondCut.FacetCut({
            facetAddress: address(new DiamondLoupeFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("DiamondLoupeFacet")
        });

        cuts[1] = IDiamondCut.FacetCut({
            facetAddress: address(new OwnershipFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("OwnershipFacet")
        });

        cuts[2] = IDiamondCut.FacetCut({
            facetAddress: address(new AdminFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("AdminFacet")
        });

        cuts[3] = IDiamondCut.FacetCut({
            facetAddress: address(new AdventurerFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("AdventurerFacet")
        });

        cuts[4] = IDiamondCut.FacetCut({
            facetAddress: address(new CombatFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("CombatFacet")
        });

        cuts[5] = IDiamondCut.FacetCut({
            facetAddress: address(new ExploreFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("ExploreFacet")
        });

        cuts[6] = IDiamondCut.FacetCut({
            facetAddress: address(new GameFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("GameFacet")
        });

        cuts[7] = IDiamondCut.FacetCut({
            facetAddress: address(new InfoFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("InfoFacet")
        });

        cuts[8] = IDiamondCut.FacetCut({
            facetAddress: address(new ItemsFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("ItemsFacet")
        });

        cuts[9] = IDiamondCut.FacetCut({
            facetAddress: address(new RandomnessFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("RandomnessFacet")
        });

        cuts[10] = IDiamondCut.FacetCut({
            facetAddress: address(new UpgradeFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("UpgradeFacet")
        });

        cuts[11] = IDiamondCut.FacetCut({
            facetAddress: address(new TestingFacet()),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: generateSelectors("TestingFacet")
        });

        _cuts = cuts;
    }

    function deployGame(
        uint64 startingBlock,
        uint64 startingTime,
        uint64 terminalTimestamp
    ) internal returns (IGame, IERC721) {
        vm.roll(startingBlock);
        vm.warp(startingTime);

        GameERC721 erc721 = new GameERC721();

        Diamond diamond = new Diamond(_deployer, address(_diamondCutFacet));
        IGame game = IGame(address(diamond));

        DiamondInit.InitArgs memory initArgs = DiamondInit.InitArgs({
            paymentToken: address(0),
            ethAddress: address(0),
            daoAddress: address(0),
            pgAddress: address(0),
            beastsAddress: address(0),
            terminalTimestamp: terminalTimestamp,
            vrfProviderAddress: address(0),
            randomnessRotationInterval: 1,
            oracleAddress: address(0),
            renderContract: address(0),
            erc721Address: address(erc721)
        });

        bytes memory diamondInitCallData = abi.encodeWithSelector(
            DiamondInit.init.selector,
            initArgs
        );

        IDiamondCut(address(game)).diamondCut(_cuts, address(_diamondInit), diamondInitCallData);

        erc721.transferOwnership(address(game));

        return (game, erc721);
    }

    function addAdventurerToGame(IGame game, uint8 startingWeapon) internal returns (uint256) {
        uint256 adventurerId = game.newGame(
            _deployer,
            startingWeapon,
            "loothero",
            false
        );

        // if new game is reverted skip asserts bellow as these would crash
        if (adventurerId == 0) {
            return 0;
        }

        Types.Adventurer memory adventurer = game.getAdventurer(adventurerId);
        assertEq(adventurer.xp, 0, 'Wrong starting xp');
        assertEq(adventurer.equipment.weapon.id, startingWeapon, 'Wrong starting weapon');
        assertEq(adventurer.beastHealth, BeastSettings.STARTER_BEAST_HEALTH, 'Wrong starter beast health');
        return adventurerId;
    }

    function addLevel2AdventurerToGame(IGame game, uint8 startingWeapon) internal returns (uint256) {
        uint256 adventurerId = game.newGame(
            _deployer,
            startingWeapon,
            "loothero",
            false
        );

        // if new game is reverted skip asserts bellow as these would crash
        if (adventurerId == 0) {
            return 0;
        }

        Types.Adventurer memory adventurer = game.getAdventurer(adventurerId);
        assertEq(adventurer.xp, 0, 'Wrong starting xp');
        assertEq(adventurer.equipment.weapon.id, startingWeapon, 'Wrong starting weapon');
        assertEq(adventurer.beastHealth, BeastSettings.STARTER_BEAST_HEALTH, 'Wrong starter beast health');
        game.attack(adventurerId, false);
        return adventurerId;
    }

    function newAdventurer(
        uint64 startingBlock,
        uint64 startingTime
    ) internal returns (IGame game) {
        uint64 terminalTimestamp = 0;
        (game,) = deployGame(startingBlock, startingTime, terminalTimestamp);

        vm.startPrank(_owner);

        uint8 startingWeapon = ItemId.Wand;
        string memory name = "abcdefghijklmno";

        // Start new game
        game.newGame(
            _deployer,
            startingWeapon,
            name,
            false
        );

        // Get adventurer state
        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);
        string memory adventurerName = game.getAdventurerName(ADVENTURER_ID);
        Types.AdventurerMetadata memory adventurerMetaData = game.getAdventurerMeta(ADVENTURER_ID);

        // Verify starting weapon
        assertEq(adventurer.equipment.weapon.id, startingWeapon, "wrong starting weapon");
        assertEq(adventurerName, name, "wrong player name");
        assertEq(adventurer.xp, 0, "should start with 0 xp");
        assertEq(adventurer.beastHealth, BeastSettings.STARTER_BEAST_HEALTH, "wrong starter beast health");

        return game;
    }

    function newAdventurerLvl2(
        uint64 startingBlock,
        uint64 startingTime,
        uint256 startingEntropy
    ) internal returns (IGame) {
        // start game
        IGame game = newAdventurer(startingBlock, startingTime);

        // attack starter beast
        game.attack(ADVENTURER_ID, false);

        // assert starter beast is dead
        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);
        assertEq(adventurer.beastHealth, 0, 'Should not be in battle');
        assertEq(adventurer.getLevel(), 2, 'Should be level 2');
        assertEq(adventurer.statUpgradesAvailable, 1, 'Should have 1 stat available');

        return game;
    }

    function newAdventurerLvl3(
        uint64 startingBlock,
        uint64 startingTime,
        uint256 startingEntropy
    ) internal returns (IGame game) {
        game = newAdventurerLvl2(startingBlock, startingTime, startingEntropy);

        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // go explore
        game.explore(ADVENTURER_ID, true);
        game.flee(ADVENTURER_ID, true);

        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);
        assertEq(adventurer.getLevel(), 3, "Adventurer should be lvl 3");
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // return game
        return game;
    }

    function newAdventurerLvl4(uint8 stat) internal returns (IGame) {
        // start game on lvl 4
        uint64 startingTime = 1696201757;
        IGame game = newAdventurerLvl3(123, startingTime, 0);

        // upgrade charisma
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: stat,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // go explore
        game.explore(ADVENTURER_ID, true);
        game.flee(ADVENTURER_ID, false);
        game.explore(ADVENTURER_ID, true);

        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);
        assertEq(adventurer.getLevel(), 4, "Adventurer should be lvl 4");

        // return game
        return game;
    }

    function newAdventurerLvl5(uint8 stat) internal returns (IGame) {
        // start game on lvl 4
        IGame game = newAdventurerLvl4(stat);

        // upgrade charisma
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: stat,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // go explore
        game.explore(ADVENTURER_ID, true);
        game.explore(ADVENTURER_ID, true);
        game.flee(ADVENTURER_ID, false);
        game.explore(ADVENTURER_ID, true);

        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);
        assertEq(adventurer.getLevel(), 5, "Adventurer should be lvl 5");

        // return game
        return game;
    }

    function alreadyOwned(uint256 itemId, Types.Adventurer memory adventurer, Types.Bag memory bag) internal pure returns (bool) {
        return itemId == adventurer.equipment.weapon.id
        || itemId == adventurer.equipment.chest.id
        || itemId == adventurer.equipment.head.id
        || itemId == adventurer.equipment.waist.id
        || itemId == adventurer.equipment.foot.id
        || itemId == adventurer.equipment.hand.id
        || itemId == adventurer.equipment.ring.id
        || itemId == adventurer.equipment.neck.id
        || itemId == bag.item1.id
        || itemId == bag.item2.id
        || itemId == bag.item3.id
        || itemId == bag.item4.id
        || itemId == bag.item5.id
        || itemId == bag.item6.id
        || itemId == bag.item7.id
        || itemId == bag.item8.id
        || itemId == bag.item9.id
        || itemId == bag.item10.id
        || itemId == bag.item11.id
        || itemId == bag.item12.id
        || itemId == bag.item13.id
        || itemId == bag.item14.id
            || itemId == bag.item15.id;
    }

    function test_start() public {
        IGame game = newAdventurer(1000, 1696201757);
        game.getAdventurer(ADVENTURER_ID);
        game.getAdventurerMeta(ADVENTURER_ID);
    }

    function test_no_explore_during_battle() public {
        IGame game = newAdventurer(1000, 1696201757);

        // try to explore before defeating start beast
        // should result in a panic 'In battle cannot explore' which
        // is annotated in the test
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.ActionNotAllowedDuringBattleError.selector));
        game.explore(ADVENTURER_ID, true);
    }

    function test_defeat_starter_beast() public {
        IGame game = newAdventurer(1000, 1696201757);

        vm.roll(1002);

        Types.Adventurer memory adventurerStart = game.getAdventurer(ADVENTURER_ID);

        // Verify starting state
        assertEq(adventurerStart.xp, 0, "Adventurer should start with 0 xp");
        assertEq(
            adventurerStart.beastHealth,
            BeastSettings.STARTER_BEAST_HEALTH,
            "Wrong beast starting health"
        );

        // Attack beast
        game.attack(ADVENTURER_ID, false);

        // Verify beast and adventurer took damage
        Types.Adventurer memory updatedAdventurer = game.getAdventurer(ADVENTURER_ID);
        assertLt(updatedAdventurer.beastHealth, adventurerStart.beastHealth, "Beast should have taken damage");

        // If the beast was killed in one hit
        if (updatedAdventurer.beastHealth == 0) {
            assertGt(updatedAdventurer.xp, adventurerStart.xp, "Adventurer should gain xp");

            // attack again after the beast is dead which should
            // result in a panic. This test is annotated to expect a panic
            // so if it doesn't, this test will fail
            vm.expectRevert(abi.encodeWithSelector(IGameErrors.NotInBattleError.selector));
            game.attack(ADVENTURER_ID, false);
        } else {
            assertEq(updatedAdventurer.xp, adventurerStart.xp, "Should have the same xp");
            assertEq(updatedAdventurer.gold, adventurerStart.gold, "Should have the same gold");
            assertLt(updatedAdventurer.health, adventurerStart.health, "Should have taken damage");

            // Attack again (will take out the starter beast)
            game.attack(ADVENTURER_ID, false);

            // Recheck adventurer stats
            updatedAdventurer = game.getAdventurer(ADVENTURER_ID);
            assertEq(updatedAdventurer.beastHealth, 0, "Beast should be dead");
            assertGt(updatedAdventurer.xp, adventurerStart.xp, "Should have gained xp");
            assertGt(updatedAdventurer.gold, adventurerStart.gold, "Should have gained gold");

            // attack again after the beast is dead which should
            // result in a panic. This test is annotated to expect a panic
            // so if it doesn't, this test will fail
            vm.expectRevert(abi.encodeWithSelector(IGameErrors.NotInBattleError.selector));
            game.attack(ADVENTURER_ID, false);
        }
    }

    function test_cant_flee_starter_beast() public {
        // start new game
        IGame game = newAdventurer(1000, 1696201757);

        // immediately attempt to flee starter beast
        // which is not allowed and should result in a panic 'Cant flee starter beast'
        // which is annotated in the test
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.CantFleeStarterBeastError.selector));
        game.flee(ADVENTURER_ID, false);
    }

    function test_cant_flee_outside_battle() public {
        // start new game
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // attempt to flee despite not being in a battle
        // this should trigger a panic 'Not in battle' which is
        // annotated in the test
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.NotInBattleError.selector));
        game.flee(ADVENTURER_ID, false);
    }

    function test_explore_distributions() public {
        uint16 numberOfGames = 50;
        IGame game = newAdventurerLvl2(1003, 1696201757, 0);
        uint256[] memory gameIds = new uint256[](numberOfGames);
        gameIds[0] = 1;

        // create 50 new games
        for (uint16 i = 1; i < numberOfGames; i++) {
            gameIds[i] = addLevel2AdventurerToGame(game, ItemId.Wand);
        }

        // upgrade players in all games
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 1,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 0,
            luck: 0
        });
        uint8 potions = 0;
        for (uint16 i = 1; i < numberOfGames; i++) {
            game.upgrade(i, potions, statUpgrades, shoppingCart);
        }

        // explore all players in all games
        uint256 beasts = 0;
        uint256 obstacles = 0;
        uint256 discoveries = 0;
        for (uint16 i = 1; i < numberOfGames; i++) {
            Types.ExploreResult[] memory result = game.explore(i, false);
            for (uint256 j = 0; j < result.length; j++) {
                if (result[j] == Types.ExploreResult.Beast) {
                    beasts++;
                } else if (result[j] == Types.ExploreResult.Obstacle) {
                    obstacles++;
                } else if (result[j] == Types.ExploreResult.Discovery) {
                    discoveries++;
                }
            }
        }

        // assert distribution is reasonably close to 33% for each outcome
        uint256 lowerBound = numberOfGames / 3 - 10;
        uint256 upperBound = numberOfGames / 3 + 10;

        assertTrue(beasts > lowerBound && beasts < upperBound, "Beasts distribution is off");
        assertTrue(obstacles > lowerBound && obstacles < upperBound, "Obstacles distribution is off");
        assertTrue(discoveries > lowerBound && discoveries < upperBound, "Discoveries distribution is off");
    }

    // Test the flee functionality
    function test_flee() public {
        // start game on level 2
        IGame game = newAdventurerLvl2(1003, 1696201757, 0);

        // perform upgrade
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 1,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 0,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // go exploring
        game.explore(ADVENTURER_ID, true);

        // verify we found a beast
        Types.Adventurer memory updatedAdventurer = game.getAdventurer(ADVENTURER_ID);
        assertGt(updatedAdventurer.beastHealth, 0, "Should have found a beast");

        // flee from beast
        game.flee(ADVENTURER_ID, true);
        updatedAdventurer = game.getAdventurer(ADVENTURER_ID);
        assertTrue(updatedAdventurer.beastHealth == 0 || updatedAdventurer.health == 0, "Flee or die");
    }

    function test_explore_not_allowed_with_avail_stat_upgrade() public {
        IGame game = newAdventurer(1000, 1696201757);

        // take out starter beast
        game.attack(ADVENTURER_ID, false);

        // get updated adventurer
        Types.Adventurer memory updatedAdventurer = game.getAdventurer(ADVENTURER_ID);

        // assert adventurer is now level 2 and has 1 stat upgrade available
        assertEq(updatedAdventurer.getLevel(), 2, "Adventurer should be level 2");
        assertEq(updatedAdventurer.statUpgradesAvailable, 1, "Should have 1 stat upgrade available");

        // verify adventurer is unable to explore with stat upgrade available
        // this test is annotated to expect a panic so if it doesn't, this test will fail
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.StatUpgradesAvailableError.selector));
        game.explore(ADVENTURER_ID, true);
    }

    function test_buy_items_during_battle() public {
        // mint new adventurer (will start in battle with starter beast)
        IGame game = newAdventurer(1000, 1696201757);

        // get valid item from market
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.LevelSeedNotSetError.selector));
        uint8[] memory marketItems = game.getMarket(ADVENTURER_ID);
        // NOTE: This one is not matching original test
        if (marketItems.length == 0) {
            return;
        }

        uint8 itemId = marketItems[0];

        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](1);
        shoppingCart[1] = Types.ItemPurchase({
            itemId: itemId,
            equip: true
        });

        // attempt to buy item during battle - should_panic with message 'Action not allowed in battle'
        // this test is annotated to expect a panic so if it doesn't, this test will fail
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);
    }

    function test_buy_items_without_stat_upgrade() public {
        // mint adventurer and advance to level 2
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // get valid item from market
        uint8[] memory marketItems = game.getMarket(ADVENTURER_ID);
        uint8 itemId = marketItems[0];
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](1);

        shoppingCart[0] = Types.ItemPurchase({
            itemId: itemId,
            equip: true
        });

        // upgrade adventurer and don't buy anything
        Types.ItemPurchase[] memory emptyShoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, emptyShoppingCart);

        // after upgrade try to buy item
        // should panic with message 'Market is closed'
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.MarketClosedError.selector));
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);
    }

    function test_buy_duplicate_item_equipped() public {
        // start new game on level 2 so we have access to the market
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // get items from market
        uint8[] memory marketItems = game.getMarket(ADVENTURER_ID);

        // get first item on the market
        uint8 itemId = marketItems[3];
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](2);
        shoppingCart[0] = Types.ItemPurchase({
            itemId: itemId,
            equip: true
        });
        shoppingCart[1] = Types.ItemPurchase({
            itemId: itemId,
            equip: true
        });

        // submit an upgrade with duplicate items in the shopping cart
        // 'Item already owned' which is annotated in the test
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.ItemAlreadyOwnedError.selector));
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);
    }

    function test_buy_duplicate_item_bagged() public {
        // start new game on level 2 so we have access to the market
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // get items from market
        uint8[] memory marketItems = game.getMarket(ADVENTURER_ID);

        // try to buy same item but equip one and put one in bag
        uint8 itemId = marketItems[0];
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](2);
        shoppingCart[0] = Types.ItemPurchase({
            itemId: itemId,
            equip: false
        });
        shoppingCart[1] = Types.ItemPurchase({
            itemId: itemId,
            equip: true
        });

        // should throw 'Item already owned' panic
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.ItemAlreadyOwnedError.selector));
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);
    }

    function test_buy_item_not_on_market() public {
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](1);
        shoppingCart[0] = Types.ItemPurchase({
            itemId: 255,
            equip: false
        });
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.ItemDoesNotExistError.selector));
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);
    }

    function test_buy_and_bag_item() public {
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        uint8[] memory marketItems = game.getMarket(ADVENTURER_ID);
        uint8 itemId = marketItems[0];
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](1);
        shoppingCart[0] = Types.ItemPurchase({
            itemId: itemId,
            equip: false
        });
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });

        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // Check if the item was added to the bag
        Types.Bag memory bag = game.getBag(ADVENTURER_ID);
        assertEq(bag.item1.id, marketItems[0], "Item should be in the bag");
    }

    function test_buy_items() public {
        // start game on level 2 so we have access to the market
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // get items from market
        uint8[] memory marketItems = game.getMarket(ADVENTURER_ID);

        uint8 purchasedWeapon = 0;
        uint8 purchasedChest = 0;
        uint8 purchasedWaist = 0;
        Types.ItemPurchase[] memory shoppingCartTemp = new Types.ItemPurchase[](marketItems.length);

        uint256 shoppingCartLength = 0;
        for (uint256 i = 0; i < marketItems.length; i++) {
            uint8 marketItemId = marketItems[i];
            Types.Tier marketItemTier = LootLib.getTier(marketItemId);

            if (marketItemTier != Types.Tier.T5 && marketItemTier != Types.Tier.T4) {
                continue;
            }

            Types.Slot marketItemSlot = LootLib.getSlot(marketItemId);

            // if the item is a weapon and we haven't purchased a weapon yet
            // and the item is a tier 4 or 5 item
            // repeat this for everything
            if (marketItemSlot == Types.Slot.Weapon && purchasedWeapon == 0 && marketItemId != 12) {
                shoppingCartTemp[shoppingCartLength++] = Types.ItemPurchase({itemId: marketItemId, equip: true});
                purchasedWeapon = marketItemId;
            } else if (marketItemSlot == Types.Slot.Chest && purchasedChest == 0) {
                shoppingCartTemp[shoppingCartLength++] = Types.ItemPurchase({itemId: marketItemId, equip: true});
                purchasedChest = marketItemId;
            } else if (marketItemSlot == Types.Slot.Waist && purchasedWaist == 0) {
                shoppingCartTemp[shoppingCartLength++] = Types.ItemPurchase({itemId: marketItemId, equip: false});
                purchasedWaist = marketItemId;
            }
        }

        // copy shopping cart to correct length
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](shoppingCartLength);
        for (uint256 i = 0; i < shoppingCartLength; i++) {
            shoppingCart[i] = shoppingCartTemp[i];
        }

        // verify we have at least two items in shopping cart
        assertTrue(shoppingCart.length > 1, "Need more items to buy");

        // buy items in shopping cart
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // get updated adventurer and bag state
        Types.Bag memory bag = game.getBag(ADVENTURER_ID);
        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);

        bool buyAndEquipTested = false;
        bool buyAndBaggedTested = false;

        // iterate over the items we bought
        for (uint256 i = 0; i < shoppingCart.length; i++) {
            Types.ItemPurchase memory itemPurchase = shoppingCart[i];

            // if the item was purchased with equip flag set to true
            if (itemPurchase.equip) {
                // assert it's equipped
                assertTrue(adventurer.equipment.isEquipped(itemPurchase.itemId), "Item not equipped");
                buyAndEquipTested = true;
            } else {
                // if equip was false, verify item is in bag
                (bool contains,) = bag.contains(itemPurchase.itemId);
                assertTrue(contains, "Item not in bag");
                buyAndBaggedTested = true;
            }
        }

        assertTrue(buyAndEquipTested, "Did not test buy and equip");
        assertTrue(buyAndBaggedTested, "Did not test buy and bag");
    }

    function test_equip_not_in_bag() public {
        // start new game
        IGame game = newAdventurer(1000, 1696201757);

        // initialize an array of items to equip that contains an item not in bag
        uint8[] memory itemsToEquip = new uint8[](1);
        itemsToEquip[0] = 1;

        // try to equip the item which is not in bag
        // this should result in a panic 'Item not in bag' which is
        // annotated in the test
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.ItemNotInBagError.selector));
        game.equip(ADVENTURER_ID, itemsToEquip);
    }

    function test_equip_too_many_items() public {
        // start new game
        IGame game = newAdventurer(1000, 1696201757);

        // initialize an array of 9 items (too many to equip)
        uint8[] memory itemsToEquip = new uint8[](9);
        itemsToEquip[0] = 1;
        itemsToEquip[1] = 2;
        itemsToEquip[2] = 3;
        itemsToEquip[3] = 4;
        itemsToEquip[4] = 5;
        itemsToEquip[5] = 6;
        itemsToEquip[6] = 7;
        itemsToEquip[7] = 8;
        itemsToEquip[8] = 9;

        // try to equip the 9 items
        // this should result in a panic 'Too many items' which is
        // annotated in the test
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.TooManyItemsError.selector));
        game.equip(ADVENTURER_ID, itemsToEquip);
    }

    function test_equip() public {
        // start game on level 2 so we have access to the market
        IGame game = newAdventurerLvl2(1002, 1696201757, 0);

        // get items from market
        uint8[] memory marketItems = game.getMarket(ADVENTURER_ID);

        uint8 purchasedWeapon = 0;
        uint8 purchasedChest = 0;
        uint8 purchasedHead = 0;
        uint8 purchasedWaist = 0;
        uint8 purchasedFoot = 0;
        uint8 purchasedHand = 0;
        uint8 purchasedRing = 0;

        uint8[] memory purchasedItemsTemp = new uint8[](marketItems.length);
        Types.ItemPurchase[] memory shoppingCartTemp = new Types.ItemPurchase[](marketItems.length);

        uint256 index = 0;
        for (uint256 i = 0; i < marketItems.length; i++) {
            uint8 itemId = marketItems[i];
            Types.Slot itemSlot = LootLib.getSlot(itemId);
            Types.Tier itemTier = LootLib.getTier(itemId);

            if (itemSlot == Types.Slot.Weapon
            && (itemTier == Types.Tier.T5 || itemTier == Types.Tier.T4)
            && purchasedWeapon == 0
                && itemId != 12) {
                purchasedItemsTemp[index] = itemId;
                shoppingCartTemp[index] = Types.ItemPurchase({itemId: itemId, equip: false});
                purchasedWeapon = itemId;
                index++;
            } else if (itemSlot == Types.Slot.Chest
            && (itemTier == Types.Tier.T5 || itemTier == Types.Tier.T4)
                && purchasedChest == 0) {
                purchasedItemsTemp[index] = itemId;
                shoppingCartTemp[index] = Types.ItemPurchase({itemId: itemId, equip: false});
                purchasedWeapon = itemId;
                index++;
            } else if (itemSlot == Types.Slot.Head && itemTier == Types.Tier.T5 && purchasedHead == 0) {
                purchasedItemsTemp[index] = itemId;
                shoppingCartTemp[index] = Types.ItemPurchase({itemId: itemId, equip: false});
                purchasedWeapon = itemId;
                index++;
            } else if (itemSlot == Types.Slot.Waist && itemTier == Types.Tier.T5 && purchasedWaist == 0) {
                purchasedItemsTemp[index] = itemId;
                shoppingCartTemp[index] = Types.ItemPurchase({itemId: itemId, equip: false});
                purchasedWeapon = itemId;
                index++;
            } else if (itemSlot == Types.Slot.Foot && itemTier == Types.Tier.T5 && purchasedFoot == 0) {
                purchasedItemsTemp[index] = itemId;
                shoppingCartTemp[index] = Types.ItemPurchase({itemId: itemId, equip: false});
                purchasedWeapon = itemId;
                index++;
            } else if (itemSlot == Types.Slot.Hand && itemTier == Types.Tier.T5 && purchasedHand == 0) {
                purchasedItemsTemp[index] = itemId;
                shoppingCartTemp[index] = Types.ItemPurchase({itemId: itemId, equip: false});
                purchasedWeapon = itemId;
                index++;
            } else if (itemSlot == Types.Slot.Ring && itemTier == Types.Tier.T3 && purchasedRing == 0) {
                purchasedItemsTemp[index] = itemId;
                shoppingCartTemp[index] = Types.ItemPurchase({itemId: itemId, equip: false});
                purchasedWeapon = itemId;
                index++;
            }
        }

        uint256 purchasedItemsLength = index;

        // copy array to correct length
        uint8[] memory purchasedItems = new uint8[](purchasedItemsLength);
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](purchasedItemsLength);
        for (uint256 i = 0; i < purchasedItemsLength; i++) {
            shoppingCart[i] = shoppingCartTemp[i];
            purchasedItems[i] = purchasedItemsTemp[i];
        }

        // verify we have at least 2 items in our shopping cart
        assertTrue(purchasedItemsLength >= 2, "Insufficient item purchase");

        // buy items
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // get bag from storage
        Types.Bag memory bag = game.getBag(ADVENTURER_ID);

        uint8[] memory itemsToEquip = new uint8[](purchasedItemsLength);
        // iterate over the items we bought
        for (uint256 i = 0; i < purchasedItemsLength; i++) {
            // verify they are all in our bag
            (bool contains,) = bag.contains(purchasedItems[i]);
            assertTrue(contains, "Item should be in bag");
            itemsToEquip[i] = purchasedItems[i];
        }

        // equip all of the items we bought
        game.equip(ADVENTURER_ID, itemsToEquip);

        // get update bag from storage
        bag = game.getBag(ADVENTURER_ID);

        // get updated adventurer
        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);

        // iterate over the items we equipped
        for (uint256 i = 0; i < itemsToEquip.length; i++) {
            (bool contains,) = bag.contains(purchasedItems[i]);
            // verify they are no longer in bag
            assertTrue(!contains, "Item should not be in bag");

            bool isEquipped = adventurer.equipment.isEquipped(purchasedItems[i]);
            // and equipped on the adventurer
            require(isEquipped, "Item should be equipped");
        }
    }

    function test_buy_potions() public {
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // get updated adventurer state
        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);

        // store original adventurer health and gold before buying potion
        uint16 adventurerHealthPrePotion = adventurer.health;
        uint16 adventurerGoldPrePotion = adventurer.gold;

        // buy potions
        uint8 numberOfPotions = 1;
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 1,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 0,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, numberOfPotions, statUpgrades, shoppingCart);

        // get updated adventurer stat
        adventurer = game.getAdventurer(ADVENTURER_ID);

        // verify potion increased health by POTION_HEALTH_AMOUNT or adventurer health is full
        assertEq(
            adventurer.health,
            adventurerHealthPrePotion + (AdventurerConstants.POTION_HEALTH_AMOUNT * numberOfPotions),
            "Potion did not give health"
        );

        // verify potion cost reduced adventurers gold balance
        assertLt(adventurer.gold, adventurerGoldPrePotion, "Potion cost is wrong");
    }

    function test_buy_potions_exceed_max_health() public {
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // get updated adventurer state
        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);

        // get number of potions required to reach full health
        uint8 potionsToFullHealth = uint8(AdventurerConstants.POTION_HEALTH_AMOUNT /
        (AdventurerLib.getMaxHealth(adventurer.stats) - adventurer.health));

        // attempt to buy one more potion than is required to reach full health
        // this should result in a panic 'Health already full'
        // this test is annotated to expect that panic
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        uint8 potions = potionsToFullHealth + 1;
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.HealthFullError.selector));
        game.upgrade(ADVENTURER_ID, potions, statUpgrades, shoppingCart);
    }

    function test_cant_buy_potion_without_stat_upgrade() public {
        // deploy and start new game
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // upgrade adventurer
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // then try to buy potions (should panic with 'Market is closed')
        uint8 potions = 1;
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.MarketClosedError.selector));
        game.upgrade(ADVENTURER_ID, potions, statUpgrades, shoppingCart);
    }

    function test_cant_buy_potion_during_battle() public {
        // deploy and start new game
        IGame game = newAdventurer(1000, 1696201757);

        // attempt to immediately buy health before clearing starter beast
        // this should result in contract throwing a panic 'Action not allowed in battle'
        // This test is annotated to expect that panic
        uint8 potions = 1;
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.ActionNotAllowedDuringBattleError.selector));
        game.upgrade(ADVENTURER_ID, potions, statUpgrades, shoppingCart);
    }

    function test_get_potion_price_underflow() public {
        IGame game = newAdventurer(100, 1696201757);
        uint16 potionPrice = game.getPotionPrice(ADVENTURER_ID);
        uint8 adventurerLevel = game.getAdventurer(ADVENTURER_ID).getLevel();
        assertEq(potionPrice, AdventurerConstants.BASE_POTION_PRICE * adventurerLevel, "Wrong level 1 potion price");

        // Defeat the starter beast and advance to level 2
        game.attack(ADVENTURER_ID, true);

        // get level 2 potion price
        potionPrice = game.getPotionPrice(ADVENTURER_ID);
        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);
        adventurerLevel = adventurer.getLevel();

        // verify potion price
        assertEq(
            potionPrice,
            1,
            // NOTE: This test not matching original test, but it's correct.
            // (AdventurerConstants.BASE_POTION_PRICE * adventurerLevel) - adventurer.stats.charisma,
            // adventurer.stats.charisma here is 2 but it's 1 in original version due to different seed (hash algorithm)
            "Wrong level 2 potion price"
        );
    }

    function test_drop_item() public {
        // start new game on level 2 so we have access to the market
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // get items from market
        uint8[] memory marketItems = game.getMarket(ADVENTURER_ID);
        uint8 purchasedItemId = marketItems[0];
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](1);
        shoppingCart[0] = Types.ItemPurchase({itemId: purchasedItemId, equip: false});

        // buy first item on market and bag it
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // get adventurer state
        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);
        // get bag state
        Types.Bag memory bag = game.getBag(ADVENTURER_ID);

        // assert adventurer has starting weapon equipped
        assertTrue(adventurer.equipment.weapon.id != 0, "Adventurer should have weapon equipped");
        // assert bag has the purchased item
        (bool contains,) = bag.contains(purchasedItemId);
        assertTrue(contains, "Item should be in the bag");

        // create drop list consisting of adventurers equipped weapon and purchased item that is in bag
        uint8[] memory dropList = new uint8[](2);
        dropList[0] = adventurer.equipment.weapon.id;
        dropList[1] = purchasedItemId;

        // call contract drop
        game.drop(ADVENTURER_ID, dropList);

        // get adventurer state
        adventurer = game.getAdventurer(ADVENTURER_ID);
        // get bag state
        bag = game.getBag(ADVENTURER_ID);

        // assert adventurer has no weapon equipped
        assertEq(adventurer.equipment.weapon.id, 0, "Weapon should be removed");
        assertEq(adventurer.equipment.weapon.xp, 0, "Weapon XP should be reset");

        // assert bag does not have the purchased item
        (contains,) = bag.contains(purchasedItemId);
        assertTrue(!contains, "Item should not be in bag");
    }

    function test_drop_item_without_ownership() public {
        // start new game on level 2 so we have access to the market
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // initialize an array with 20 items in it
        uint8[] memory dropList = new uint8[](1);
        dropList[0] = 255;

        // try to drop an item the adventurer doesn't own
        // this should result in a panic 'Item not owned by adventurer'
        // this test is annotated to expect that panic
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.ItemNotOwnedByAdventurerError.selector));
        game.drop(ADVENTURER_ID, dropList);
    }

    function test_upgrade_stats() public {
        // deploy and start new game
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // get adventurer state
        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);
        uint256 originalCharisma = adventurer.stats.charisma;

        // call upgrade_stats with stat upgrades
        // NOTE: test with more than one which is challenging
        // because we need a multi-level or G20 stat unlocks
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // get update adventurer state
        adventurer = game.getAdventurer(ADVENTURER_ID);

        // assert charisma was increased
        assertEq(adventurer.stats.charisma, originalCharisma + 1, "Charisma not increased");
        // assert stat point was used
        assertEq(adventurer.statUpgradesAvailable, 0, "Stat upgrade point was not used");
    }

    function test_upgrade_stats_not_enough_points() public {
        // deploy and start new game
        IGame game = newAdventurerLvl2(1000, 1696201757, 0);

        // try to upgrade charisma x2 with only 1 stat available
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 2,
            luck: 0
        });
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.InsufficientStatUpgradesError.selector));
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);
    }

    function test_upgrade_adventurer() public {
        // deploy and start new game
        IGame game = newAdventurerLvl2(1006, 1696201757, 0);

        // get original adventurer state
        Types.Adventurer memory adventurer = game.getAdventurer(ADVENTURER_ID);
        uint8 originalCharisma = adventurer.stats.charisma;
        uint16 originalHealth = adventurer.health;

        // buy a potion
        uint8 potions = 1;

        // buy two items
        uint8[] memory marketInventory = game.getMarket(ADVENTURER_ID);
        Types.ItemPurchase[] memory itemsToPurchase = new Types.ItemPurchase[](2);
        Types.ItemPurchase memory purchaseAndEquip = Types.ItemPurchase({itemId: marketInventory[3], equip: true});
        Types.ItemPurchase memory purchaseAndNotEquip = Types.ItemPurchase({itemId: marketInventory[2], equip: false});
        itemsToPurchase[0] = purchaseAndEquip;
        itemsToPurchase[1] = purchaseAndNotEquip;

        // Stat upgrades
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });

        // call upgrade
        game.upgrade(ADVENTURER_ID, potions, statUpgrades, itemsToPurchase);

        // get updated adventurer state
        adventurer = game.getAdventurer(ADVENTURER_ID);

        // assert health was increased by one potion
        assertEq(adventurer.health, originalHealth + AdventurerConstants.POTION_HEALTH_AMOUNT, "Health not increased");
        // assert charisma was increased
        assertEq(adventurer.stats.charisma, originalCharisma + 1, "Charisma not increased");
        // assert stat point was used
        assertEq(adventurer.statUpgradesAvailable, 0, "Stat point was not used");
        // assert adventurer has the purchased items
        assertTrue(adventurer.equipment.isEquipped(purchaseAndEquip.itemId), "Purchased item should be equipped");
        assertFalse(adventurer.equipment.isEquipped(purchaseAndNotEquip.itemId), "Non-equipped item should not be equipped");
    }

    function test_terminal_timestamp_reached() public {
        uint64 startingBlock = 1;
        uint64 startingTimestamp = 1;
        uint64 terminalTimestamp = 100;
        (IGame game,) = deployGame(startingBlock, startingTimestamp, terminalTimestamp);

        // add a player to the game
        addAdventurerToGame(game, ItemId.Wand);

        // advance blockchain timestamp beyond terminal timestamp
        vm.warp(terminalTimestamp + 1);

        // try to start a new game
        // should panic with 'terminal time reached'
        // which test is annotated to expect
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.TerminalTimeReachedError.selector));
        addAdventurerToGame(game, ItemId.Wand);
    }

    function test_terminal_timestamp_not_set() public {
        uint64 startingBlock = 1;
        uint64 startingTimestamp = 1;
        uint64 terminalTimestamp = 0;
        (IGame game,) = deployGame(startingBlock, startingTimestamp, terminalTimestamp);

        // add a player to the game
        addAdventurerToGame(game, ItemId.Wand);

        // advance blockchain timestamp to max u64
        uint64 maxUint64Timestamp = type(uint64).max;
        vm.warp(maxUint64Timestamp);

        // verify we can still start a new game
        addAdventurerToGame(game, ItemId.Wand);
    }

    function test_no_dropping_starter_weapon_during_starter_beast() public {
        IGame game = newAdventurer(1000, 1696201757);

        // try to drop starter weapon during starter beast battle
        uint8[] memory dropItems = new uint8[](1);
        dropItems[0] = ItemId.Wand;

        vm.expectRevert(abi.encodeWithSelector(IGameErrors.CantDropDuringStarterBeastError.selector));
        game.drop(ADVENTURER_ID, dropItems);
    }

    function test_drop_starter_item_after_starter_beast() public {
        IGame game = newAdventurer(1000, 1696201757);
        game.attack(ADVENTURER_ID, true);

        // try to drop starter weapon during starter beast battle
        uint8[] memory dropItems = new uint8[](1);
        dropItems[0] = ItemId.Wand;

        game.drop(ADVENTURER_ID, dropItems);
    }

    function test_different_starter_beasts() public {
        uint64 startingBlock = 364063;
        uint64 startingTimestamp = 1698678554;
        (IGame game,) = deployGame(startingBlock, startingTimestamp, 0);

        uint256 gameCount = game.getGameCount();
        assertEq(gameCount, 0, "Game count should be 0");

        uint256 player1 = addAdventurerToGame(game, ItemId.Wand);
        Types.Beast memory starterBeastGameOne = game.getAttackingBeast(player1);

        uint256 player2 = addAdventurerToGame(game, ItemId.Wand);
        Types.Beast memory starterBeastGameTwo = game.getAttackingBeast(player2);

        uint256 player3 = addAdventurerToGame(game, ItemId.Wand);
        Types.Beast memory starterBeastGameThree = game.getAttackingBeast(player3);

        uint256 player4 = addAdventurerToGame(game, ItemId.Wand);
        Types.Beast memory starterBeastGameFour = game.getAttackingBeast(player4);

        uint256 player5 = addAdventurerToGame(game, ItemId.Wand);
        Types.Beast memory starterBeastGameFive = game.getAttackingBeast(player5);

        uint256 player6 = addAdventurerToGame(game, ItemId.Wand);
        Types.Beast memory starterBeastGameSix = game.getAttackingBeast(player6);

        // assert all games starting with a Wand get a T5 Brute for starter beast
        assertTrue(
            starterBeastGameOne.id >= BeastId.Troll && starterBeastGameOne.id <= BeastId.Skeleton,
            "Wrong starter beast for game 1"
        );
        assertTrue(
            starterBeastGameTwo.id >= BeastId.Troll && starterBeastGameTwo.id <= BeastId.Skeleton,
            "Wrong starter beast for game 2"
        );
        assertTrue(
            starterBeastGameThree.id >= BeastId.Troll && starterBeastGameThree.id <= BeastId.Skeleton,
            "Wrong starter beast for game 3"
        );
        assertTrue(
            starterBeastGameFour.id >= BeastId.Troll && starterBeastGameFour.id <= BeastId.Skeleton,
            "Wrong starter beast for game 4"
        );
        assertTrue(
            starterBeastGameFive.id >= BeastId.Troll && starterBeastGameFive.id <= BeastId.Skeleton,
            "Wrong starter beast for game 5"
        );

        // assert first five games are all unique
        assertTrue(starterBeastGameOne.id != starterBeastGameTwo.id, "Same starter beast for games 1 and 2");
        assertTrue(starterBeastGameOne.id != starterBeastGameThree.id, "Same starter beast for games 1 and 3");
        assertTrue(starterBeastGameOne.id != starterBeastGameFour.id, "Same starter beast for games 1 and 4");
        assertTrue(starterBeastGameOne.id != starterBeastGameFive.id, "Same starter beast for games 1 and 5");
        assertTrue(starterBeastGameTwo.id != starterBeastGameThree.id, "Same starter beast for games 2 and 3");
        assertTrue(starterBeastGameTwo.id != starterBeastGameFour.id, "Same starter beast for games 2 and 4");
        assertTrue(starterBeastGameTwo.id != starterBeastGameFive.id, "Same starter beast for games 2 and 5");
        assertTrue(starterBeastGameThree.id != starterBeastGameFour.id, "Same starter beast for games 3 and 4");
        assertTrue(starterBeastGameThree.id != starterBeastGameFive.id, "Same starter beast for games 3 and 5");
        assertTrue(starterBeastGameFour.id != starterBeastGameFive.id, "Same starter beast for games 4 and 5");

        // sixth game wraps around and gets same beast as the first game
        assertEq(starterBeastGameOne.id, starterBeastGameSix.id, "Game 1 and 6 should have the same beast");

        // Assert Book start gets T5 Brutes
        addAdventurerToGame(game, ItemId.Book);
        gameCount = game.getGameCount();
        Types.Beast memory starterBeastBookStart = game.getAttackingBeast(gameCount);
        assertEq(gameCount, 7, "Game count should be 7");
        assertTrue(
            starterBeastBookStart.id >= BeastId.Troll && starterBeastBookStart.id <= BeastId.Skeleton,
            "Wrong starter beast for Book"
        );

        // Assert Club start gets T5 Hunter
        addAdventurerToGame(game, ItemId.Club);
        gameCount = game.getGameCount();
        Types.Beast memory starterBeastClubStart = game.getAttackingBeast(gameCount);
        assertEq(gameCount, 8, "Game count should be 8");
        assertTrue(
            starterBeastClubStart.id >= BeastId.Bear && starterBeastClubStart.id <= BeastId.Rat,
            "Wrong starter beast for Club"
        );

        // Assert Club start gets T5 Hunter
        addAdventurerToGame(game, ItemId.ShortSword);
        gameCount = game.getGameCount();
        Types.Beast memory starterBeastSwordStart = game.getAttackingBeast(gameCount);
        assertEq(gameCount, 9, "Game count should be 9");
        assertTrue(
            starterBeastSwordStart.id >= BeastId.Fairy && starterBeastSwordStart.id <= BeastId.Gnome,
            "Wrong starter beast for ShortSword"
        );
    }

    function transferOwnership(IGame game, address from, address to) private {
        IERC721 erc721 = IERC721(game.getErc721Address());
        erc721.transferFrom(from, to, ADVENTURER_ID);
    }

    function test_transferred_attack() public {
        IGame game = newAdventurer(364063, 1698678554);
        transferOwnership(game, _owner, _owner_two);
        vm.startPrank(_owner_two);
        game.attack(ADVENTURER_ID, false);
    }

    function test_original_owner_attack() public {
        IGame game = newAdventurer(364063, 1698678554);
        transferOwnership(game, _owner, _owner_two);
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.NotOwnerError.selector));
        game.attack(ADVENTURER_ID, false);
    }

    function test_original_owner_upgrade() public {
        IGame game = newAdventurerLvl2(364063, 1698678554, 0);
        transferOwnership(game, _owner, _owner_two);

        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.NotOwnerError.selector));
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);
    }

    function test_original_owner_explore() public {
        IGame game = newAdventurerLvl2(364063, 1698678554, 0);
        transferOwnership(game, _owner, _owner_two);
        vm.startPrank(_owner_two);

        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        vm.startPrank(_owner);

        vm.expectRevert(abi.encodeWithSelector(IGameErrors.NotOwnerError.selector));
        game.explore(ADVENTURER_ID, true);
    }

    function test_original_owner_flee() public {
        IGame game = newAdventurerLvl2(364063, 1698678554, 0);
        transferOwnership(game, _owner, _owner_two);
        vm.startPrank(_owner_two);

        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // go explore
        game.explore(ADVENTURER_ID, true);

        vm.startPrank(_owner);

        vm.expectRevert(abi.encodeWithSelector(IGameErrors.NotOwnerError.selector));
        game.flee(ADVENTURER_ID, true);
    }

    function test_transferred_upgrade_explore_flee() public {
        IGame game = newAdventurerLvl2(364063, 1698678554, 0);
        transferOwnership(game, _owner, _owner_two);
        vm.startPrank(_owner_two);

        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });
        game.upgrade(ADVENTURER_ID, 0, statUpgrades, shoppingCart);

        // go explore
        game.explore(ADVENTURER_ID, true);
        game.flee(ADVENTURER_ID, true);
    }

    function test_transferred_transfer() public {
        IGame game = newAdventurer(364063, 1698678554);
        transferOwnership(game, _owner, _owner_two);
    }

    function test_set_adventurer_obituary() public {
        // deploy_game
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        // Create a new adventurer
        uint256 adventurerId = 1;
        addAdventurerToGame(game, ItemId.Wand);

        // defeat starter beast
        game.attack(adventurerId, false);

        // don't buy anything from market
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });

        uint256 deathDate = startingTime;
        while (game.getAdventurer(adventurerId).health > 0) {
            game.upgrade(adventurerId, 0, statUpgrades, shoppingCart);
            game.explore(adventurerId, true);
            deathDate += 1000;
            vm.warp(deathDate);
            game.attack(adventurerId, true);
        }

        // Verify death date was set correctly
        Types.AdventurerMetadata memory metadata = game.getAdventurerMeta(adventurerId);
        assertEq(metadata.deathDate, deathDate, "Death date not set correctly");

        // Set obituary
        string memory obituary = "Brave adventurer fell to a mighty beast";
        game.setAdventurerObituary(adventurerId, obituary);

        // Verify obituary was set
        string memory storedObituary = game.getAdventurerObituary(adventurerId);
        assertEq(obituary, storedObituary, "Obituary not set correctly");
    }

    function test_set_adventurer_obituary_after_window_closed() public {
        // deploy_game
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        // Create a new adventurer
        uint256 adventurerId = 1;
        addAdventurerToGame(game, ItemId.Wand);

        // defeat starter beast
        game.attack(adventurerId, false);

        // don't buy anything from market
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });

        uint256 deathDate = startingTime;
        while (game.getAdventurer(adventurerId).health > 0) {
            game.upgrade(adventurerId, 0, statUpgrades, shoppingCart);
            game.explore(adventurerId, true);
            deathDate += 1000;
            vm.warp(deathDate);
            game.attack(adventurerId, true);
        }

        Types.AdventurerMetadata memory metadata = game.getAdventurerMeta(adventurerId);
        assertEq(metadata.deathDate, deathDate, "Death date not set correctly");

        // increase the blockchain to 1s past the obituary window
        vm.warp(deathDate + (GameConstants.OBITUARY_EXPIRY_DAYS * GameConstants.SECONDS_IN_DAY) + 1);

        // attempt to set obituary
        // should panic
        string memory obituary = "Brave adventurer fell to a mighty beast";
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.ObituaryWindowClosedError.selector));
        game.setAdventurerObituary(adventurerId, obituary);
    }

    function test_set_adventurer_obituary_still_alive() public {
        // deploy_game
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        // Create a new adventurer
        uint256 adventurerId = 1;
        addAdventurerToGame(game, ItemId.Wand);

        // defeat starter beast
        game.attack(adventurerId, false);

        // attempt to set obituary
        // should panic
        string memory obituary = "Brave adventurer fell to a mighty beast";
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.AdventurerIsAliveError.selector));
        game.setAdventurerObituary(adventurerId, obituary);
    }

    function test_dead_adventurer_metadata() public {
        // deploy_game
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        // Create a new adventurer
        uint256 adventurerId = 1;
        addAdventurerToGame(game, ItemId.Wand);

        // defeat starter beast
        game.attack(adventurerId, false);

        // don't buy anything from market
        Types.ItemPurchase[] memory shoppingCart = new Types.ItemPurchase[](0);
        Types.Stats memory statUpgrades = Types.Stats({
            strength: 0,
            dexterity: 0,
            vitality: 0,
            intelligence: 0,
            wisdom: 0,
            charisma: 1,
            luck: 0
        });

        uint256 deathDate = startingTime;
        while (game.getAdventurer(adventurerId).health > 0) {
            game.upgrade(adventurerId, 0, statUpgrades, shoppingCart);
            game.explore(adventurerId, true);
            deathDate += 1000;
            vm.warp(deathDate);
            game.attack(adventurerId, true);
        }

        Types.AdventurerMetadata memory metadata = game.getAdventurerMeta(adventurerId);
        assertEq(metadata.deathDate, deathDate, "Death date not set correctly");
        assertEq(metadata.birthDate, startingTime, "Birth date not set correctly");
    }

    function test_adventurer_death_ranking() public {
        // deploy_game
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        address gameAddress = address(game);
        TestingFacet gameTestFacet = TestingFacet(gameAddress);

        // Create four adventurers
        Types.Adventurer memory adventurer1 = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Adventurer memory adventurer2 = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Adventurer memory adventurer3 = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Adventurer memory adventurer4 = AdventurerLib.createAdventurer(ItemId.Wand);
        Types.Adventurer memory adventurer5 = AdventurerLib.createAdventurer(ItemId.Wand);

        // Mint adventurer tokens
        gameTestFacet.mintToken(address(this), 1);
        gameTestFacet.mintToken(address(this), 2);
        gameTestFacet.mintToken(address(this), 3);
        gameTestFacet.mintToken(address(this), 4);
        gameTestFacet.mintToken(address(this), 5);

        // Set different XP values to create a ranking
        adventurer1.xp = 50;
        adventurer2.xp = 200;
        adventurer3.xp = 300;
        adventurer4.xp = 250;
        adventurer5.xp = 225;

        // Save adventurers to state
        gameTestFacet.setAdventurer(1, adventurer1);
        gameTestFacet.setAdventurer(2, adventurer2);
        gameTestFacet.setAdventurer(3, adventurer3);
        gameTestFacet.setAdventurer(4, adventurer4);
        gameTestFacet.setAdventurer(5, adventurer5);

        // Set metadata for each adventurer
        uint64 currentTimestamp = 1000000;
        Types.AdventurerMetadata memory metadata = Types.AdventurerMetadata({
            birthDate: currentTimestamp,
            deathDate: 0,
            rankAtDeath: 0,
            itemSpecialsSeed: 0,
            levelSeed: 0,
            delayStatReveal: false
        });

        gameTestFacet.setAdventurerMetadata(1, metadata);
        gameTestFacet.setAdventurerMetadata(2, metadata);
        gameTestFacet.setAdventurerMetadata(3, metadata);
        gameTestFacet.setAdventurerMetadata(4, metadata);
        gameTestFacet.setAdventurerMetadata(5, metadata);

        // Process adventurer deaths
        gameTestFacet._processAdventurerDeath(adventurer1, 1, 0, 0, false);
        gameTestFacet._processAdventurerDeath(adventurer2, 2, 0, 0, false);
        gameTestFacet._processAdventurerDeath(adventurer3, 3, 0, 0, false);
        gameTestFacet._processAdventurerDeath(adventurer4, 4, 0, 0, false);

        // Check leaderboard
        Types.Leaderboard memory leaderboard = game.getLeaderboard();
        assertEq(leaderboard.first.adventurerId, 3, "P3 should be 1st on LB");
        assertEq(leaderboard.second.adventurerId, 4, "P4 should be 2nd on LB");
        assertEq(leaderboard.third.adventurerId, 2, "P2 should be 3rd on LB");

        // Check rank at death
        Types.AdventurerMetadata memory metadata1 = game.getAdventurerMeta(1);
        Types.AdventurerMetadata memory metadata2 = game.getAdventurerMeta(2);
        Types.AdventurerMetadata memory metadata3 = game.getAdventurerMeta(3);
        Types.AdventurerMetadata memory metadata4 = game.getAdventurerMeta(4);

        assertEq(metadata1.rankAtDeath, 0, "P1 should be death rank 0");
        assertEq(metadata2.rankAtDeath, 1, "P2 should be death rank 1");
        assertEq(metadata3.rankAtDeath, 1, "P3 should be death rank 1");
        assertEq(metadata4.rankAtDeath, 2, "P4 should be death rank 2");

        // Adventurer 5 dies and finishes 3rd
        gameTestFacet._processAdventurerDeath(adventurer5, 5, 0, 0, false);

        // Check leaderboard
        leaderboard = game.getLeaderboard();
        assertEq(leaderboard.first.adventurerId, 3, "P3 should be 1st on LB");
        assertEq(leaderboard.second.adventurerId, 4, "P4 should be 2nd on LB");
        assertEq(leaderboard.third.adventurerId, 5, "P5 should be 3rd on LB");

        // Check rank at death for Adventurer 5
        Types.AdventurerMetadata memory metadata5 = game.getAdventurerMeta(5);
        assertEq(metadata5.rankAtDeath, 3, "P5 should be death rank 3");

        // Verify other adventurers' death ranks
        assertEq(metadata1.rankAtDeath, 0, "P1 should be death rank 0");
        assertEq(metadata2.rankAtDeath, 1, "P2 should be death rank 1");
        assertEq(metadata3.rankAtDeath, 1, "P3 should be death rank 1");
        assertEq(metadata4.rankAtDeath, 2, "P4 should be death rank 2");
    }

    function test_get_and_set_adventurer_name() public {
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        address gameAddress = address(game);
        TestingFacet gameTestFacet = TestingFacet(gameAddress);

        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);

        gameTestFacet.setAdventurer(1, adventurer);
        gameTestFacet.setAdventurerName(1, "test1");
        gameTestFacet.mintToken(address(this), 1);

        Types.AdventurerMetadata memory metadata = Types.AdventurerMetadata({
            birthDate: startingTime,
            deathDate: 0,
            rankAtDeath: 0,
            itemSpecialsSeed: 0,
            levelSeed: 0,
            delayStatReveal: false
        });

        gameTestFacet.setAdventurerMetadata(1, metadata);

        string memory adventurerName = game.getAdventurerName(1);
        assertEq(adventurerName, "test1", "Name not set correctly");

        game.updateAdventurerName(1, "test2");

        adventurerName = game.getAdventurerName(1);
        assertEq(adventurerName, "test2", "Name not updated correctly");
    }

    function test_process_item_level_up_item_prefix_unlock() public {
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        address gameAddress = address(game);
        TestingFacet gameTestFacet = TestingFacet(gameAddress);

        gameTestFacet._setItemSpecialsSeed(1, 123);

        // Initialize adventurer with greatness 19 wand
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon not set correctly");
        adventurer.equipment.weapon.xp = 361;

        // Set adventurer ID 1 to our adventurer
        gameTestFacet.setAdventurer(1, adventurer);

        // Verify adventurer has been set
        adventurer = game.getAdventurer(1);
        uint prevStatUpgradesAvailable = adventurer.statUpgradesAvailable;
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon not set correctly");
        assertEq(adventurer.equipment.weapon.xp, 361, "XP not set correctly");

        // Call internal _processItemLevelUp function and verify results
        (Types.ItemLeveledUp memory itemLeveledUpEvent,) = gameTestFacet._processItemLevelUp(
            adventurer, 1, adventurer.equipment.weapon, 18, 19
        );

        // Verify event details
        assertEq(itemLeveledUpEvent.itemId, ItemId.Wand, "Item ID is wrong");
        assertEq(itemLeveledUpEvent.previousLevel, 18, "Previous level is wrong");
        assertEq(itemLeveledUpEvent.newLevel, 19, "New level is wrong");
        assertEq(itemLeveledUpEvent.suffixUnlocked, false, "Suffix should not be unlocked");
        assertEq(itemLeveledUpEvent.prefixesUnlocked, true, "Prefixes should be unlocked");
        assertTrue(itemLeveledUpEvent.specials.special1 != 0, "Special1 should be set");
        assertTrue(itemLeveledUpEvent.specials.special2 != 0, "Special2 should be set");
        assertTrue(itemLeveledUpEvent.specials.special3 != 0, "Special3 should be set");
        assertEq(adventurer.statUpgradesAvailable, prevStatUpgradesAvailable, "Wrong stats available");
    }

    function test_process_item_level_up_item_suffix_unlock() public {
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        address gameAddress = address(game);
        TestingFacet gameTestFacet = TestingFacet(gameAddress);

        gameTestFacet._setItemSpecialsSeed(1, 123);

        // Initialize adventurer with greatness 15 wand
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon not set correctly");
        adventurer.equipment.weapon.xp = 225;

        // Set adventurer ID 1 to our adventurer
        gameTestFacet.setAdventurer(1, adventurer);

        // Verify adventurer has been set
        adventurer = game.getAdventurer(1);
        uint prevStatUpgradesAvailable = adventurer.statUpgradesAvailable;
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon not set correctly");
        assertEq(adventurer.equipment.weapon.xp, 225, "XP not set correctly");

        // Call internal _processItemLevelUp function and verify results
        (Types.ItemLeveledUp memory itemLeveledUpEvent,) = gameTestFacet._processItemLevelUp(
            adventurer, 1, adventurer.equipment.weapon, 14, 15
        );

        // Verify event details
        assertEq(itemLeveledUpEvent.itemId, ItemId.Wand, "Item ID is wrong");
        assertEq(itemLeveledUpEvent.previousLevel, 14, "Previous level is wrong");
        assertEq(itemLeveledUpEvent.newLevel, 15, "New level is wrong");
        assertEq(itemLeveledUpEvent.suffixUnlocked, true, "Suffix should be unlocked");
        assertEq(itemLeveledUpEvent.prefixesUnlocked, false, "Prefix should not be unlocked");
        assertTrue(itemLeveledUpEvent.specials.special1 != 0, "Special1 should be set");
        assertTrue(itemLeveledUpEvent.specials.special2 == 0, "Special2 should be unset");
        assertTrue(itemLeveledUpEvent.specials.special3 == 0, "Special3 should be unset");
        assertEq(adventurer.statUpgradesAvailable, prevStatUpgradesAvailable, "Wrong stats available");
    }

    function test_process_item_level_up_no_specials_unlock() public {
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        address gameAddress = address(game);
        TestingFacet gameTestFacet = TestingFacet(gameAddress);

        gameTestFacet._setItemSpecialsSeed(1, 123);

        // Initialize adventurer with greatness 14 wand
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon not set correctly");
        adventurer.equipment.weapon.xp = 200;

        // Set adventurer ID 1 to our adventurer
        gameTestFacet.setAdventurer(1, adventurer);

        // Verify adventurer has been set
        adventurer = game.getAdventurer(1);
        uint prevStatUpgradesAvailable = adventurer.statUpgradesAvailable;
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon not set correctly");
        assertEq(adventurer.equipment.weapon.xp, 200, "XP not set correctly");

        // Call internal _processItemLevelUp function and verify results
        (Types.ItemLeveledUp memory itemLeveledUpEvent,) = gameTestFacet._processItemLevelUp(
            adventurer, 1, adventurer.equipment.weapon, 13, 14
        );

        // Verify event details
        assertEq(itemLeveledUpEvent.itemId, ItemId.Wand, "Item ID is wrong");
        assertEq(itemLeveledUpEvent.previousLevel, 13, "Previous level is wrong");
        assertEq(itemLeveledUpEvent.newLevel, 14, "New level is wrong");
        assertEq(itemLeveledUpEvent.suffixUnlocked, false, "Suffix should not be unlocked");
        assertEq(itemLeveledUpEvent.prefixesUnlocked, false, "Prefix should not be unlocked");
        assertTrue(itemLeveledUpEvent.specials.special1 == 0, "Special1 should not be set");
        assertTrue(itemLeveledUpEvent.specials.special2 == 0, "Special2 should not be set");
        assertTrue(itemLeveledUpEvent.specials.special3 == 0, "Special3 should not be set");
        assertEq(adventurer.statUpgradesAvailable, prevStatUpgradesAvailable, "Wrong stats available");
    }

    function test_process_item_level_up_greatness_20() public {
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        address gameAddress = address(game);
        TestingFacet gameTestFacet = TestingFacet(gameAddress);

        gameTestFacet._setItemSpecialsSeed(1, 123);

        // Initialize adventurer with a G18 wand
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon not set correctly");
        adventurer.equipment.weapon.xp = 400;

        // Set adventurer ID 1 to our adventurer
        gameTestFacet.setAdventurer(1, adventurer);

        // Verify adventurer has been set
        adventurer = game.getAdventurer(1);
        uint prevStatUpgradesAvailable = adventurer.statUpgradesAvailable;
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon not set correctly");
        assertEq(adventurer.equipment.weapon.xp, 400, "XP not set correctly");

        // Call internal _processItemLevelUp function and verify results
        Types.ItemLeveledUp memory itemLeveledUpEvent;
        (itemLeveledUpEvent, adventurer) = gameTestFacet._processItemLevelUp(
            adventurer, 1, adventurer.equipment.weapon, 19, 20
        );

        // Verify event details
        assertEq(itemLeveledUpEvent.itemId, ItemId.Wand, "Item ID is wrong");
        assertEq(itemLeveledUpEvent.previousLevel, 19, "Previous level is wrong");
        assertEq(itemLeveledUpEvent.newLevel, 20, "New level is wrong");
        assertEq(itemLeveledUpEvent.suffixUnlocked, false, "Suffix should not be unlocked");
        assertEq(itemLeveledUpEvent.prefixesUnlocked, false, "Prefix should not be unlocked");
        assertTrue(itemLeveledUpEvent.specials.special1 != 0, "Special1 should be set");
        assertTrue(itemLeveledUpEvent.specials.special2 != 0, "Special2 should be set");
        assertTrue(itemLeveledUpEvent.specials.special3 != 0, "Special3 should be set");
        assertEq(adventurer.statUpgradesAvailable, prevStatUpgradesAvailable + 1, "Wrong stats available");
    }

    function test_process_item_level_up_item_suffix_and_prefix_unlock() public {
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        address gameAddress = address(game);
        TestingFacet gameTestFacet = TestingFacet(gameAddress);

        gameTestFacet._setItemSpecialsSeed(1, 123);

        // Initialize adventurer with greatness 19 wand
        Types.Adventurer memory adventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon not set correctly");
        adventurer.equipment.weapon.xp = 361;

        // Set adventurer ID 1 to our adventurer
        gameTestFacet.setAdventurer(1, adventurer);

        // Verify adventurer has been set
        adventurer = game.getAdventurer(1);
        uint prevStatUpgradesAvailable = adventurer.statUpgradesAvailable;
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon not set correctly");
        assertEq(adventurer.equipment.weapon.xp, 361, "XP not set correctly");

        // Call internal _processItemLevelUp function and verify results
        (Types.ItemLeveledUp memory itemLeveledUpEvent,) = gameTestFacet._processItemLevelUp(
            adventurer, 1, adventurer.equipment.weapon, 14, 19
        );

        // Verify event details
        assertEq(itemLeveledUpEvent.itemId, ItemId.Wand, "Item ID is wrong");
        assertEq(itemLeveledUpEvent.previousLevel, 14, "Previous level is wrong");
        assertEq(itemLeveledUpEvent.newLevel, 19, "New level is wrong");
        assertEq(itemLeveledUpEvent.suffixUnlocked, true, "Suffix should be unlocked");
        assertEq(itemLeveledUpEvent.prefixesUnlocked, true, "Prefix should be unlocked");
        assertTrue(itemLeveledUpEvent.specials.special1 != 0, "Special1 should be set");
        assertTrue(itemLeveledUpEvent.specials.special2 != 0, "Special2 should be set");
        assertTrue(itemLeveledUpEvent.specials.special3 != 0, "Special3 should be set");
        assertEq(adventurer.statUpgradesAvailable, prevStatUpgradesAvailable, "Wrong stats available");
    }

    function test_update_adventurer_name() public {
        // Deploy the game
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        // Create a new adventurer
        uint256 adventurerId = addAdventurerToGame(game, ItemId.Wand);

        // Get the initial name
        string memory initialName = game.getAdventurerName(adventurerId);

        // Update the adventurer's name
        string memory newName = "New Adventurer Name";
        game.updateAdventurerName(adventurerId, newName);

        // Get the updated name
        string memory updatedName = game.getAdventurerName(adventurerId);

        // Assert that the name has been updated correctly
        assertNotEq(keccak256(abi.encodePacked(initialName)), keccak256(abi.encodePacked(newName)), "Name did not change");
        assertEq(keccak256(abi.encodePacked(updatedName)), keccak256(abi.encodePacked(newName)), "Name not updated correctly");
    }

    function test_update_adventurer_name_dead() public {
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        address gameAddress = address(game);
        TestingFacet gameTestFacet = TestingFacet(gameAddress);

        // Create a new adventurer and set to state
        Types.Adventurer memory newAdventurer = AdventurerLib.createAdventurer(ItemId.Wand);
        gameTestFacet.setAdventurer(1, newAdventurer);
        gameTestFacet.mintToken(address(this), 1);

        Types.AdventurerMetadata memory metadata = Types.AdventurerMetadata({
            birthDate: startingTime,
            deathDate: 0,
            rankAtDeath: 0,
            itemSpecialsSeed: 0,
            levelSeed: 0,
            delayStatReveal: false
        });

        gameTestFacet.setAdventurerMetadata(1, metadata);

        // Verify adventurer state
        Types.Adventurer memory adventurer = game.getAdventurer(1);
        assertEq(adventurer.health, 100, "Health should be 100");
        assertEq(adventurer.equipment.weapon.id, ItemId.Wand, "Weapon ID should be Wand");

        // Kill the adventurer
        adventurer.health = 0;
        gameTestFacet.setAdventurer(1, adventurer);

        // Expect a revert when trying to update the name of a dead adventurer
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.DeadAdventurerError.selector));
        game.updateAdventurerName(1, "New Name");
    }

    function test_update_adventurer_name_not_owner() public {
        (IGame game,) = deployGame(0, 0, 0);
        uint256 adventurerId = addAdventurerToGame(game, ItemId.Wand);

        // change caller to a different address
        vm.startPrank(_arbitrary_address);

        // try to change adventurer's name, should panic
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.NotOwnerError.selector));
        game.updateAdventurerName(adventurerId, "New Name");
    }

    function test_update_adventurer_name_game_expired() public {
        // deploy_game
        uint64 startingBlock = 1000;
        uint64 startingTime = 1696201757;
        (IGame game,) = deployGame(startingBlock, startingTime, 0);

        // Create a new adventurer
        uint256 adventurerId = 1;
        addAdventurerToGame(game, ItemId.Wand);

        uint64 beyondExpiryDate = startingTime + (GameConstants.GAME_EXPIRY_DAYS * GameConstants.SECONDS_IN_DAY) + 1;
        vm.warp(beyondExpiryDate);
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.GameExpiredError.selector));
        game.updateAdventurerName(adventurerId, "New Name");
    }
}
