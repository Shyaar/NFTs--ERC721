// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

import {IERC721} from "./interfaces/ierc721";

contract ERC721 is IERC721 {

    mapping(uint256 => address) internal _nftOwner;
    mapping(address => uint) internal _balanceOf;
    mapping(uint => address) internal _approvals;
    mapping(address => mapping(address => bool)) public _isApprovedForAll

}