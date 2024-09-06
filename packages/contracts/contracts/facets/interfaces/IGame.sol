// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {IAdminFacet} from "./IAdminFacet.sol";
import {IAdventurerFacet} from "./IAdventurerFacet.sol";
import {ICombatFacet} from  "./ICombatFacet.sol";
import {IExploreFacet} from  "./IExploreFacet.sol";
import {IGameFacet} from  "./IGameFacet.sol";
import {IInfoFacet} from  "./IInfoFacet.sol";
import {IItemsFacet} from  "./IItemsFacet.sol";
import {IRandomnessFacet} from  "./IRandomnessFacet.sol";
import {IUpgradeFacet} from  "./IUpgradeFacet.sol";

interface IGame is
IAdminFacet,
IAdventurerFacet,
ICombatFacet,
IExploreFacet,
IGameFacet,
IInfoFacet,
IItemsFacet,
IRandomnessFacet,
IUpgradeFacet {}