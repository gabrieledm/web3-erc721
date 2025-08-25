// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

import {console} from "forge-std/Script.sol";
// Use this in Remix IDE
//import "hardhat/console.sol";

contract CallAnything {
    address public s_someAddress;
    uint256 public s_amount;

    function transfer(address someAddress, uint256 amount) public {
        s_someAddress = someAddress;
        s_amount = amount;
    }

    /**
     * @dev The function selector is obtained from the first 4 bytes of the SHA256 for the function signature
     * @dev Function signature `transfer(address,uint256)`
     * @dev Function selector `0xa9059cbb`
     */
    function getSelectorTransfer() public pure returns (bytes4 selector) {
        bytes memory functionBytes = bytes("transfer(address,uint256)");
        console.logBytes(functionBytes);
        bytes32 functionHash = keccak256(functionBytes);
        console.logBytes32(functionHash);
        selector = bytes4(functionHash);
        console.logBytes4(selector);
    }

    /**
     * @dev Calculates the complete selector to call the `transfer(address,uint256)` function
     * @dev The selector is calculated by concatenating the selector for the fucntion signature + the encoded parameters
     */
    function getDataToCallTransfer(address someAddress, uint256 amount) public pure returns (bytes memory data) {
        data = abi.encodeWithSelector(getSelectorTransfer(), someAddress, amount);
        console.logBytes(data);
    }

    /**
     * @dev Performs the call to `transfer(address,uint256)` method by using the low-level `call` function
     * @dev The input for the data of `call` function are calculacated by using `abi.encodeWithSelector`
     */
    function callTransferEncodeWithSelector(address someAddress, uint256 amount) public returns (bytes4, bool) {
        (bool success, bytes memory returnData) = address(this).call(getDataToCallTransfer(someAddress, amount));

        return (bytes4(returnData), success);
    }

    /**
     * @dev Performs the call to `transfer(address,uint256)` method by using the low-level `call` function
     * @dev The input for the data of `call` function are calculacated by using `abi.encodeWithSignature`
     */
    function callTransferEncodeWithSignature(address someAddress, uint256 amount) public returns (bytes4, bool) {
        (bool success, bytes memory returnData) =
            address(this).call(abi.encodeWithSignature("transfer(address,uint256)", someAddress, amount));

        return (bytes4(returnData), success);
    }
}
