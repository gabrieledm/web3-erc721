// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {Test, console} from "forge-std/Test.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";
import {DeployMoodNft} from "../../script/DeployMoodNft.s.sol";
import {MoodNft} from "../../src/MoodNft.sol";
import {MoodNftConstants} from "../../src/MoodNftConstants.sol";

contract MoodNftTest is Test {
    string private constant BASE_URI = "data:application/json;base64,";
    string private constant NFT_NAME = "Mood NFT";
    string private constant NFT_SYMBOL = "MNFT";
    uint256 private constant FIRST_TOKEN_ID = 0;
    address private USER = makeAddr("USER");

    DeployMoodNft private deployer;
    MoodNft private nft;

    function setUp() public {
        deployer = new DeployMoodNft();
        nft = deployer.run();
    }

    function test_Name() public view {
        assertEq(keccak256(abi.encodePacked(NFT_NAME)), keccak256(abi.encodePacked(nft.name())));
    }

    function test_Symbol() public view {
        assertEq(keccak256(abi.encodePacked(NFT_SYMBOL)), keccak256(abi.encodePacked(nft.symbol())));
    }

    function test_mint() public {
        vm.prank(USER);

        nft.mintNFT();

        console.log(nft.tokenURI(FIRST_TOKEN_ID));

        assertEq(1, nft.balanceOf(USER));
        assertEq(
            string(
                abi.encodePacked(
                    BASE_URI,
                    Base64.encode(
                        bytes(
                            abi.encodePacked(
                                '{"name": "',
                                nft.name(),
                                '", "description": "An NFT that reflects" the owners mood.", "attributes": [{"trait_type": "moodiness", "value": 100}], "image": "',
                                MoodNftConstants.HAPPY_SVG_IMAGE_URI,
                                '"}'
                            )
                        )
                    )
                )
            ),
            nft.tokenURI(FIRST_TOKEN_ID)
        );
    }

    function test_flipTokenToSad() public {
        vm.startPrank(USER);

        nft.mintNFT();
        nft.flipMood(FIRST_TOKEN_ID);

        assertEq(
            keccak256(abi.encodePacked(nft.tokenURI(FIRST_TOKEN_ID))),
            keccak256(
                abi.encodePacked(
                    BASE_URI,
                    Base64.encode(
                        bytes(
                            abi.encodePacked(
                                '{"name": "',
                                nft.name(),
                                '", "description": "An NFT that reflects" the owners mood.", "attributes": [{"trait_type": "moodiness", "value": 100}], "image": "',
                                MoodNftConstants.SAD_SVG_IMAGE_URI,
                                '"}'
                            )
                        )
                    )
                )
            )
        );
    }
}
