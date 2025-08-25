// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {MoodNftConstants} from "../../src/MoodNftConstants.sol";
import {Test} from "forge-std/Test.sol";

contract MoodNftConstantsTest is Test {
    function setUp() public {}

    function test_svgToImageURI() public pure {
        string memory resultURI = MoodNftConstants.svgToImageURI(
            '<svg viewBox="0 0 200 200" width="400" height="400" xmlns="http://www.w3.org/2000/svg"><circle cx="100" cy="100" fill="yellow" r="78" stroke="black" stroke-width="3"/><g class="eyes"><circle cx="70" cy="82" r="12"/><circle cx="127" cy="82" r="12"/></g><path d="m136.81 116.53c.69 26.17-64.11 42-81.52-.73" style="fill:none; stroke: black; stroke-width: 3;"/></svg>'
        );
        assertEq(
            keccak256(abi.encodePacked(MoodNftConstants.HAPPY_SVG_IMAGE_URI)), keccak256(abi.encodePacked(resultURI))
        );
    }
}
