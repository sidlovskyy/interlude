// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/console.sol";

import {Diamond} from  "../../contracts/vendor/Diamond.sol";
import {IDiamondCut} from  "../../contracts/vendor/interfaces/IDiamondCut.sol";
import {DiamondCutFacet} from  "../../contracts/vendor/facets/DiamondCutFacet.sol";
import {DiamondLoupeFacet} from "../../contracts/vendor/facets/DiamondLoupeFacet.sol";

import {Types} from  "../../contracts/libraries/Types.sol";
import {DiamondInit} from  "../../contracts/libraries/DiamondInit.sol";

import {BeastSettings} from  "../../contracts/libraries/beasts/BeastConstants.sol";
import {ItemId} from  "../../contracts/libraries/loot/LootConstants.sol";

import {IGameErrors} from "../../contracts/libraries/game/IGameErrors.sol";
import {GameERC721} from  "../../contracts/libraries/game/GameERC721.sol";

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

import {IGame} from "../../contracts/facets/interfaces/IGame.sol";

import {DiamondTest} from"../utils/DiamondTest.sol";

contract GameTest is DiamondTest {
    uint256 private ADVENTURER_ID = 1;

    address private _deployer;
    DiamondCutFacet private _diamondCutFacet;
    IGame private _game;

    GameERC721 private _erc721;

    function setUp() public {
        _deployer = address(this);

        _erc721 = new GameERC721();

        _diamondCutFacet = new DiamondCutFacet();

        Diamond diamond = new Diamond(_deployer, address(_diamondCutFacet));
        _game = IGame(address(diamond));

        DiamondInit diamondInit = new DiamondInit();

        IDiamondCut.FacetCut[] memory cuts = new IDiamondCut.FacetCut[](11);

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

        DiamondInit.InitArgs memory initArgs = DiamondInit.InitArgs({
            lords: address(0),
            ethAddress: address(0),
            dao: address(0),
            pgAddress: address(0),
            collectibleBeasts: address(0),
            terminalTimestamp: 0,
            randomnessContractAddress: address(0),
            randomnessRotationInterval: 1,
            oracleAddress: address(0),
            renderContract: address(0),
            erc721Address: address(_erc721)
        });

        bytes memory diamondInitCallData = abi.encodeWithSelector(
            DiamondInit.init.selector,
            initArgs
        );

        IDiamondCut(address(_game)).diamondCut(cuts, address(diamondInit), diamondInitCallData);

        _erc721.transferOwnership(address(_game));
    }

    function newAdventurer(
        uint256 startingBlock,
        uint256 startingTime
    ) internal returns (IGame game) {
        uint8 startingWeapon = ItemId.Wand;
        string memory name = "abcdefghijklmno";

        // Start new game
        _game.newGame(
            _deployer,
            startingWeapon,
            keccak256(abi.encodePacked(name)),
            false
        );

        // Get adventurer state
        Types.Adventurer memory adventurer = _game.getAdventurer(ADVENTURER_ID);
        bytes32 adventurerName = _game.getAdventurerName(ADVENTURER_ID);
        Types.AdventurerMetadata memory adventurerMetaData = _game.getAdventurerMeta(ADVENTURER_ID);

        // Verify starting weapon
        assertEq(adventurer.equipment.weapon.id, startingWeapon, "wrong starting weapon");
        assertEq(adventurerName, keccak256(abi.encodePacked(name)), "wrong player name");
        assertEq(adventurer.xp, 0, "should start with 0 xp");
        assertEq(adventurer.beastHealth, BeastSettings.STARTER_BEAST_HEALTH, "wrong starter beast health");

        return _game;
    }

    function test_start() public {
        IGame game = newAdventurer(1000, 1696201757);
        _game.getAdventurer(ADVENTURER_ID);
        _game.getAdventurerMeta(ADVENTURER_ID);
    }

    function test_no_explore_during_battle() public {
        IGame game = newAdventurer(1000, 1696201757);

        // try to explore before defeating start beast
        // should result in a panic 'In battle cannot explore' which
        // is annotated in the test
        vm.expectRevert(abi.encodeWithSelector(IGameErrors.ActionNotAllowedDuringBattleError.selector));
        game.explore(ADVENTURER_ID, true);
    }
}
