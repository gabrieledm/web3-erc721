// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {Script} from "forge-std/Script.sol";
import {BasicNft} from "../src/BasicNft.sol";

contract DeployBasicNft is Script {
    BasicNft private nft;

    function run() external returns (BasicNft) {
        vm.startBroadcast();
        nft = new BasicNft();
        vm.stopBroadcast();

        return nft;
    }
}
