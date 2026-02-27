// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;
import "./MultiSigWallet.sol";

contract MultiSigFactory {
    
    mapping(address => address[]) public ownerToWallets;

    event MultiSigCreated(address indexed wallet, address indexed creator, uint required);
    
    function createWallet(address[] memory _owners, uint required) external returns (address){
        MultiSigWallet wallet = new MultiSigWallet(_owners, required);

        ownerToWallets[msg.sender].push(address(wallet));

        emit MultiSigCreated(address(wallet), msg.sender, required);

        return address(wallet);
    }
}