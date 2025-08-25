// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {Test} from "forge-std/Test.sol";
import {DeployBasicNft} from "../../script/DeployBasicNft.s.sol";
import {BasicNft} from "../../src/BasicNft.sol";

contract BasicNftTest is Test {
    string private constant NFT_NAME = "BasicNFT";
    string private constant NFT_SYMBOL = "BNFT";
    address private USER = makeAddr("USER");
    /**
     * @dev Cheaper - Less decentralized
     */
    string private constant TOKEN_URI =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

    DeployBasicNft private deployer;
    BasicNft private nft;

    function setUp() public {
        deployer = new DeployBasicNft();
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

        nft.mintNFT(TOKEN_URI);

        assertEq(1, nft.balanceOf(USER));
        assertEq(keccak256(abi.encodePacked(TOKEN_URI)), keccak256(abi.encodePacked(nft.tokenURI(0))));
    }
}
