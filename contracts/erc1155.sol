// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

import "./interfaces/ERCinterface.sol";

import { Events } from "./lib/events.sol";

contract NFTMarketDapp is IERC1155 {
    mapping(uint256 => mapping(address => uint256)) internal _balances;
    mapping(address => mapping(address => bool)) internal _operatorApprovals;

    mapping(bytes4 => bool) private _supportedInterfaces;

    constructor() {
        _supportedInterfaces[type(IERC165).interfaceId] = true;
        _supportedInterfaces[type(IERC1155).interfaceId] = true;
        _supportedInterfaces[type(IERC1155Receiver).interfaceId] = true;
    }



}
