// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {LibStorage, WithStorage} from  "../libraries/LibStorage.sol";

import {Types} from "../libraries/Types.sol";

import {IInfoFacet} from "./interfaces/IInfoFacet.sol";

contract InfoFacet is WithStorage, IInfoFacet {
    function getDaoAddress() external override view returns (address) {
        return gs().daoAddress;
    }

    function getLordsAddress() external override view returns (address) {
        return gs().paymentToken;
    }

    function getPgAddress() external override view returns (address) {
        return gs().pgAddress;
    }

    function getLeaderboard() external override view returns (Types.Leaderboard memory) {
        return gs().leaderboard;
    }

    function getGameCount() external override view returns (uint256) {
        return gs().gameCount;
    }

    function getCostToPlay() external override view returns (uint128) {
        return _getCostToPlay();
    }

    function _getCostToPlay() internal view returns (uint128) {
        return gs().costToPlay;
    }

    function getErc721Address() external override view returns (address) {
        return address(gs().erc721);
    }
}