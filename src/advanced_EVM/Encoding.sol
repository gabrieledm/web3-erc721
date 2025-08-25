// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

contract Encoding {
    function concatStrings() public pure returns (string memory) {
        return string(abi.encodePacked("Hi mom! ", "Miss you!"));
    }

    function encodeNumber() public pure returns (bytes memory) {
        bytes memory number = abi.encode(1);
        return number;
    }

    /**
     * @return 0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000b536f6d6520537472696e67000000000000000000000000000000000000000000
     */
    function encodeString() public pure returns (bytes memory) {
        bytes memory s = abi.encode("Some String");
        return s;
    }

    /**
     * @return 0x536f6d6520537472696e67
     */
    function encodeStringPacked() public pure returns (bytes memory) {
        bytes memory s = abi.encodePacked("Some String");
        return s;
    }

    /**
     * @return 0x536f6d6520537472696e67
     */
    function encodeStringBytes() public pure returns (bytes memory) {
        bytes memory s = bytes("Some String");
        return s;
    }

    /**
     * @dev This only works when the input for `abi.decode` is obtained from `abi.encode`
     * @dev This because the `abi.encode` maintains the length for dynamic types and elements shorter than 32 bytes are added
     */
    function decodeString() public pure returns (string memory) {
        string memory decoded = abi.decode(encodeString(), (string));
        return decoded;
    }

    function multiEncode() public pure returns (bytes memory) {
        bytes memory b = abi.encode("Some String", "It's bigger");
        return b;
    }

    function multiDecode() public pure returns (string memory, string memory) {
        (string memory first, string memory second) = abi.decode(multiEncode(), (string, string));
        return (first, second);
    }

    function multiEncodePacked() public pure returns (bytes memory) {
        bytes memory b = abi.encodePacked("Some String", "It's bigger");
        return b;
    }

    /**
     * @dev This won't work because the abi.decode doesn't know how to decode bytes from `abi.encodePacked`
     * @dev The `abi.encodePacked` encode data without padding and does not encode the length of dynamic data
     */
    function multiDecodePacked() public pure returns (string memory) {
        string memory s = abi.decode(multiEncodePacked(), (string));
        return s;
    }

    function multiStringCastPacked() public pure returns (string memory) {
        string memory s = string(multiEncodePacked());
        return s;
    }

    // As of 0.8.13, you can now do `string.concat(string1, string2)`

    // This abi.encoding stuff seems a little hard just to do string concatenation... is this for anything else?
    // Why yes, yes it is.
    // Since we know that our solidity is just going to get compiled down to this binary stuff to send a transaction...

    // We could just use this superpower to send transactions to do EXACTLY what we want them to do...

    // Remeber how before I said you always need two things to call a contract:
    // 1. ABI
    // 2. Contract Address?
    // Well... That was true, but you don't need that massive ABI file. All we need to know is how to create the binary to call
    // the functions that we want to call.

    // Solidity has some more "low-level" keywords, namely "staticcall" and "call". We've used call in the past, but
    // haven't really explained what was going on. There is also "send"... but basically forget about send.

    // call: How we call functions to change the state of the blockchain.
    // staticcall: This is how (at a low level) we do our "view" or "pure" function calls, and potentially don't change the blockchain state.

    // When you call a function, you are secretly calling "call" behind the scenes, with everything compiled down to the binary stuff
    // for you. Flashback to when we withdrew ETH from our raffle:

    // Remember this?
    // - In our {} we were able to pass specific fields of a transaction, like value.
    // - In our () we were able to pass data in order to call a specific function - but there was no function we wanted to call!
    // We only sent ETH, so we didn't need to call a function!
    // If we want to call a function, or send any data, we'd do it in these parathesis!

    function withdraw(address recentWinner) public {
        (bool success,) = recentWinner.call{value: address(this).balance}("");
        require(success, "Transfer Failed");
    }
}
