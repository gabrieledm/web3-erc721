// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract MoodNft is ERC721 {
    error MoodNft__CantFlipMoodIfNotOwner();
    error MoodNft__TokenNotExists();

    enum Mood {
        HAPPY,
        SAD
    }

    uint256 private s_tokenCounter;
    string private s_happySVGImageUri;
    string private s_sadSVGImageUri;
    mapping(uint256 => Mood) private s_tokenIdToMood;
    mapping(uint256 => bool) private s_tokenExists;

    /**
     * @param happySVGImageUri - An SVG encoded in Base64 using this format: __data:image/svg+xml;base64,[svg-base64]__
     * @param sadSVGImageUri - An SVG encoded in Base64 using this format: __data:image/svg+xml;base64,[svg-base64]__
     * @dev ERC721 Metadata JSON Schema defined in ERC721 specs at https://eips.ethereum.org/EIPS/eip-721
     */
    constructor(string memory happySVGImageUri, string memory sadSVGImageUri) ERC721("Mood NFT", "MNFT") {
        s_tokenCounter = 0;
        s_happySVGImageUri = happySVGImageUri;
        s_sadSVGImageUri = sadSVGImageUri;
    }

    modifier tokenShouldExists(uint256 tokenId) {
        if (!s_tokenExists[tokenId]) {
            revert MoodNft__TokenNotExists();
        }
        _;
    }

    function burnNFT(uint256 tokenId) public {
        _burn(tokenId);

        s_tokenExists[s_tokenCounter] = false;
        s_tokenCounter--;
    }

    function mintNFT() public {
        _safeMint(msg.sender, s_tokenCounter);

        s_tokenIdToMood[s_tokenCounter] = Mood.HAPPY;
        s_tokenExists[s_tokenCounter] = true;
        s_tokenCounter++;
    }

    /**
     * @dev In this way the browsers are able to directly decode the content of the JSON Metadata
     * @return The prefix for a Base64 JSON object that contains the NFT Metadata
     */
    function _baseURI() internal pure override returns (string memory) {
        return "data:application/json;base64,";
    }

    /**
     * @dev In this way the browsers are able to directly decode the content of the tokenURI (a JSON Metadata containing the SVG stored as Base64)
     * @dev The tokenURI is a JSON Metadata encoded in Base64 which contains the SVG representing the NFT stored again in Base64
     * @dev With this approach the tokenURI is stored directly on chain: More decentralized but also more expensive
     * @return The JSON Metadata of the NFT encoded in Base64
     * @dev The JSON Metadata contains also the Base64 of the SVG in the form of __data:image/svg+xml;base64,[svg-base64]__
     */
    function tokenURI(uint256 tokenId) public view override tokenShouldExists(tokenId) returns (string memory) {
        string memory imageURI;
        if (s_tokenIdToMood[tokenId] == Mood.HAPPY) {
            imageURI = s_happySVGImageUri;
        } else {
            imageURI = s_sadSVGImageUri;
        }

        return string(
            abi.encodePacked(
                _baseURI(),
                Base64.encode(
                    bytes(
                        abi.encodePacked(
                            '{"name": "',
                            name(),
                            '", "description": "An NFT that reflects" the owners mood.", "attributes": [{"trait_type": "moodiness", "value": 100}], "image": "',
                            imageURI,
                            '"}'
                        )
                    )
                )
            )
        );
    }

    function flipMood(uint256 tokenId) public tokenShouldExists(tokenId) {
        _checkAuthorized(_msgSender(), _msgSender(), tokenId);

        if (s_tokenIdToMood[tokenId] == Mood.HAPPY) {
            s_tokenIdToMood[tokenId] = Mood.SAD;
        } else {
            s_tokenIdToMood[tokenId] = Mood.HAPPY;
        }
    }
}
