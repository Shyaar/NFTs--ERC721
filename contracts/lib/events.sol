// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

library Events {
    event Transfer (address indexed from, address indexed to, uint256 indexed id);
    event Approval (address indexed owner, address indexed spender, uint256 indexed id);
    event ApprovalForAll (address indexed owner, address indexed operator, bool approved);
}