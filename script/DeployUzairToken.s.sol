// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {UzairToken} from "../src/UzairToken.sol";

contract DeployUzairToken is Script {
    function run() external returns (UzairToken token) {
        vm.startBroadcast();
        token = new UzairToken();
        vm.stopBroadcast();
    }
}
