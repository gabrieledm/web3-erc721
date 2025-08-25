// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {Script, console} from "forge-std/Script.sol";
import {MoodNft} from "../src/MoodNft.sol";
import {MoodNftConstants} from "../src/MoodNftConstants.sol";

contract DeployMoodNft is Script {
    MoodNft private nft;

    function run() external returns (MoodNft) {
        string memory happySVG = vm.readFile("./img/happy.svg");
        string memory sadSVG = vm.readFile("./img/sad.svg");

        string memory base64HappySVG = MoodNftConstants.svgToImageURI(happySVG);
        string memory base64SadSVG = MoodNftConstants.svgToImageURI(sadSVG);

        vm.startBroadcast();
        nft = new MoodNft(base64HappySVG, base64SadSVG);
        vm.stopBroadcast();

        return nft;
    }
}
