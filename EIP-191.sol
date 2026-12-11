
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

contract EIP191Example {

    using ECDSA for bytes32;

    function getMessageHash(
        string memory message
    ) public pure returns (bytes32) {

        return keccak256(bytes(message));
    }

    function getEthSignedMessageHash(
        string memory message
    ) public pure returns (bytes32) {

        bytes32 messageHash = getMessageHash(message);

        return keccak256(
            abi.encodePacked(
                "\x19Ethereum Signed Message:\n32",
                messageHash
            )
        );
    }

    function verify(
        string memory message,
        bytes memory signature,
        address signer
    ) public pure returns (bool) {

        bytes32 ethSignedMessageHash =
            getEthSignedMessageHash(message);

        address recoveredSigner =
            ECDSA.recover(ethSignedMessageHash, signature);

        return recoveredSigner == signer;
    }
}
