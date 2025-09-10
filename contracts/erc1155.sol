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
    }

    function supportsInterface(bytes4 interfaceId) public view returns (bool) {
        return _supportedInterfaces[interfaceId];
    }



    function balanceOf(address account, uint256 id) external view returns (uint256){
        require(account != address(0), "The account is an address zero:: cannot fecth balance");
        return _balances[id][account];
    }


    function balanceOfBatch(address[] calldata accounts, uint256[] calldata ids) external view returns (uint256[] memory){
        require(accounts.length == ids.length, "Account to ids mismatch, Please have an equal number of both");

        uint256[] memory batchBal = new uint256[](accounts.length);

        for(uint256 i = 0; i<accounts.length; i++ ){
            require(accounts[i] != address(0),"cannot query address zero accounts");

            batchBal[i] = _balances[ids[i]][accounts[i]];
        }

        return batchBal; 
    }


    function setApprovalForAll(address operator, bool approved) external{
        _operatorApprovals[msg.sender][operator] = approved;
    }


    function isApprovedForAll(address account, address operator) external view returns (bool){
        return _operatorApprovals[account][operator];
    }


    function safeTransferFrom(address from, address to, uint256 id, uint256 amount, bytes calldata data) external{

        require(to != address(0), "The receiving account is an address zero:: cannot transfer to this account");
        require (from == msg.sender || _operatorApprovals[from][msg.sender], "you dont have approval to make this transfer");

        _balances[id][from] -= amount;
        _balances[id][to] += amount;

        emit Events.TransferSingle(msg.sender, from, to, id, amount);
        
        if(to.code.length >0){

            require(IERC1155Receiver(to).onERC1155Received(msg.sender, from, id, amount, data) == IERC1155Receiver.onERC1155Received.selector, "Receiver rejected token transfer");

        }
    }


    function safeBatchTransferFrom(address from, address to, uint256[] calldata ids, uint256[] calldata amounts, bytes calldata data) external{

        require(to != address(0), "The receiving account is an address zero:: cannot transfer to this account");
        require(ids.length == amounts.length, "ids and amounts length mismatch");
        require (from == msg.sender || _operatorApprovals[from][msg.sender], "you dont have approval to make this transfer");

        for(uint256 i = 0; i< ids.length; i++){
            _balances[ids[i]][from] -=amounts[i];
            _balances[ids[i]][to] +=amounts[i];
        }
        emit Events.TransferBatch(msg.sender, from, to, ids, amounts);

        if(to.code.length >0){

        require(IERC1155Receiver(to).onERC1155BatchReceived(msg.sender, from, ids, amounts, data) == IERC1155Receiver.onERC1155BatchReceived.selector, "Receiver rejected token transfer");
        }
    }

}
