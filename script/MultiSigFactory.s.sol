// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "../lib/forge-std/src/Script.sol";
import {MultiSigFactory} from "../src/MultiSigFactory.sol";

contract MultiSigFactoryScript is Script {
    MultiSigFactory public multiSigFactory;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        multiSigFactory = new MultiSigFactory();  

        vm.stopBroadcast();
    }
}
