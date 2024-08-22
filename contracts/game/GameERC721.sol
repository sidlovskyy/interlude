// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {IERC721} from "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";

interface IGameERC721 is IERC721 {
    function mint(address to, uint256 tokenId) external;
}

contract GameERC721 is ERC721, Ownable, IGameERC721 {
    // TODO: Setting offchain uri here for later use, however it is not used in the current implementation
    constructor() ERC721("Survivor", "LSVR") Ownable(msg.sender) {
        // "https://token.lootsurvivor.io/"
    }

    function mint(address to, uint256 tokenId) external onlyOwner {
        _mint(to, tokenId);
    }
}