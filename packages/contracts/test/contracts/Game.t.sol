// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/console.sol";

import {Diamond} from  "../../contracts/vendor/Diamond.sol";
import {IDiamondCut} from  "../../contracts/vendor/interfaces/IDiamondCut.sol";
import {DiamondCutFacet} from  "../../contracts/vendor/facets/DiamondCutFacet.sol";
import {DiamondLoupeFacet} from "../../contracts/vendor/facets/DiamondLoupeFacet.sol";

import {DiamondInit} from  "../../contracts/libraries/DiamondInit.sol";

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

import {DiamondTest} from"../utils/DiamondTest.sol";

contract GameTest is DiamondTest {
    address private _deployer;
    DiamondCutFacet private _diamondCutFacet;
    Diamond private _diamond;

    GameERC721 private _erc721;

    function setUp() public {
        _deployer = address(this);

        _erc721 = new GameERC721();

        _diamondCutFacet = new DiamondCutFacet();
        _diamond = new Diamond(_deployer, address(_diamondCutFacet));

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

        IDiamondCut(address(_diamond)).diamondCut(cuts, address(diamondInit), diamondInitCallData);

        _erc721.transferOwnership(address(_diamond));
    }

    function test_game_start() public {
        uint256 adventurerId = GameFacet(address(_diamond)).newGame(
            _deployer,
            16,
            keccak256(abi.encodePacked('Player One')),
            true
        );
        assertGt(adventurerId, 0);
    }
}
