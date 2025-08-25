// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {Script, console} from "forge-std/Script.sol";
import {BasicNft} from "../src/BasicNft.sol";
import {MoodNft} from "../src/MoodNft.sol";
import {DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";

contract MintBasicNft is Script {
    /**
     * @dev Cheaper - Less decentralized
     */
    string private constant TOKEN_URI =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

    function mintNftOnContract(address contractAddress) internal {
        vm.startBroadcast();

        BasicNft nft = BasicNft(contractAddress);
        nft.mintNFT(TOKEN_URI);

        vm.stopBroadcast();
    }

    function run() external {
        address mostRecentDeployed = DevOpsTools.get_most_recent_deployment("BasicNft", block.chainid);

        mintNftOnContract(mostRecentDeployed);
    }
}

contract MintMoodNft is Script {
    function mintNftOnContract(address contractAddress) internal {
        vm.startBroadcast();

        MoodNft nft = MoodNft(contractAddress);
        nft.mintNFT();

        vm.stopBroadcast();
    }

    function run() external {
        address mostRecentDeployed = DevOpsTools.get_most_recent_deployment("MoodNft", block.chainid);

        mintNftOnContract(mostRecentDeployed);
    }
}

contract FlipMoodNft is Script {
    function flipNftMood(address contractAddress, uint256 tokenId) internal {
        vm.startBroadcast();

        MoodNft nft = MoodNft(contractAddress);
        nft.flipMood(tokenId);

        vm.stopBroadcast();
    }

    function run() external {
        address mostRecentDeployed = DevOpsTools.get_most_recent_deployment("MoodNft", block.chainid);

        flipNftMood(mostRecentDeployed, vm.envUint("MOOD_NFT_TOKEN_ID"));
    }
}
