

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/cryptography/EIP712.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

contract EIP712Example is EIP712 {

    using ECDSA for bytes32;

    struct Mail {
        address from;
        address to;
        string message;
    }

    bytes32 private constant MAIL_TYPEHASH =
        keccak256("Mail(address from,address to,string message)");

    constructor()
        EIP712("MailApp", "1")
    {}

    function verify(
        Mail memory mail,
        bytes memory signature
    ) public view returns (address) {

        bytes32 structHash = keccak256(
            abi.encode(
                MAIL_TYPEHASH,
                mail.from,
                mail.to,
                keccak256(bytes(mail.message))
            )
        );

        bytes32 digest = _hashTypedDataV4(structHash);

        address signer = ECDSA.recover(digest, signature);

        require(signer == mail.from, "Invalid signature");

        return signer;
    }
}
