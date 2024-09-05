// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Test.sol";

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

contract GameTest is Test {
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

        IDiamondCut.FacetCut[] memory cuts = new IDiamondCut.FacetCut[](2);

        DiamondLoupeFacet diamondLoupeFacet = new DiamondLoupeFacet();
        IDiamondCut.FacetCut memory diamondLoupeFacetCut = IDiamondCut.FacetCut({
            facetAddress: address(diamondLoupeFacet),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: new bytes4[](2)
        });
        diamondLoupeFacetCut.functionSelectors[0] = DiamondLoupeFacet.facets.selector;
        diamondLoupeFacetCut.functionSelectors[1] = DiamondLoupeFacet.facetFunctionSelectors.selector;
        cuts[0] = diamondLoupeFacetCut;

        OwnershipFacet ownershipFacet = new OwnershipFacet();
        IDiamondCut.FacetCut memory ownershipLoupeFacetCut = IDiamondCut.FacetCut({
            facetAddress: address(ownershipFacet),
            action: IDiamondCut.FacetCutAction.Add,
            functionSelectors: new bytes4[](2)
        });
        ownershipLoupeFacetCut.functionSelectors[0] = OwnershipFacet.owner.selector;
        ownershipLoupeFacetCut.functionSelectors[1] = OwnershipFacet.transferOwnership.selector;
        cuts[1] = ownershipLoupeFacetCut;

        AdminFacet adminFacet = new AdminFacet();
        AdventurerFacet adventurerFacet = new AdventurerFacet();
        CombatFacet combatFacet = new CombatFacet();
        ExploreFacet exploreFacet = new ExploreFacet();
        GameFacet gameFacet = new GameFacet();
        InfoFacet infoFacet = new InfoFacet();
        ItemsFacet itemsFacet = new ItemsFacet();
        RandomnessFacet randomnessFacet = new RandomnessFacet();
        UpgradeFacet upgradeFacet = new UpgradeFacet();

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
    }

    function test_game_start() public {

    }
}
