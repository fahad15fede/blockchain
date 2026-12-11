// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./ERC20Token.sol";
import "./ERC721Token.sol";
import "./ERC20ToERC721Convert.sol";

contract NFTFactory {

    struct Params {
        string  tokenName;
        string  tokenSymbol;
        uint8   tokenDecimals;
        uint256 initialMint;
        string  nftName;
        string  nftSymbol;
        string  nftMetadataURI;
        uint256 nftPrice;
        uint256 nftMaxSupply;
    }

    address public creator;
    address public erc20;
    address public nft;
    address public converter;

    event Deployed(
        address indexed creator,
        address erc20,
        address nft,
        address converter
    );

    constructor(
        string memory tokenName,       // "" -> "My Token"
        string memory tokenSymbol,     // "" -> "MTK"
        uint8   tokenDecimals,         // 0  -> 18
        uint256 initialMint,           // 0  -> 1000000 (whole tokens)
        string memory nftName,         // "" -> "My NFT"
        string memory nftSymbol,       // "" -> "MNFT"
        string memory nftMetadataURI,  // "" -> "ipfs://default"
        uint256 nftPrice,              // 0  -> 5 (whole tokens per NFT)
        uint256 nftMaxSupply           // 0  -> 1000
    ) {
        creator = msg.sender;

        Params memory p;

        // ---------- DEFAULTS ----------
        if (bytes(tokenName).length == 0) { p.tokenName = "My Token"; }
        else { p.tokenName = tokenName; }

        if (bytes(tokenSymbol).length == 0) { p.tokenSymbol = "MTK"; }
        else { p.tokenSymbol = tokenSymbol; }

        p.tokenDecimals = tokenDecimals == 0 ? 18 : tokenDecimals;
        p.initialMint   = initialMint == 0 ? 1_000_000 : initialMint;

        if (bytes(nftName).length == 0) { p.nftName = "My NFT"; }
        else { p.nftName = nftName; }

        if (bytes(nftSymbol).length == 0) { p.nftSymbol = "MNFT"; }
        else { p.nftSymbol = nftSymbol; }

        if (bytes(nftMetadataURI).length == 0) { p.nftMetadataURI = "ipfs://default"; }
        else { p.nftMetadataURI = nftMetadataURI; }

        p.nftPrice      = nftPrice == 0 ? 5 : nftPrice;
        p.nftMaxSupply  = nftMaxSupply == 0 ? 1000 : nftMaxSupply;

        _deployAll(p);
    }

    function _deployAll(Params memory p) internal {

        // 1. ERC20 (supply minted to you, you are owner)
        CustomERC20 token = new CustomERC20(
            p.tokenName,
            p.tokenSymbol,
            p.tokenDecimals,
            p.initialMint,
            creator
        );

        // 2. NFT (factory owns it temporarily to set the minter)
        CustomNFT nftContract = new CustomNFT(
            p.nftName,
            p.nftSymbol,
            p.nftMetadataURI,
            p.nftMaxSupply,
            address(this)
        );

        // 3. Converter (price scaled by token decimals)
        TokenToNFT conv = new TokenToNFT(
            address(token),
            address(nftContract),
            p.nftPrice * 10 ** uint256(p.tokenDecimals),
            creator
        );

        // 4. Wire up, then hand NFT ownership to you
        nftContract.setMinter(address(conv));
        nftContract.transferOwnership(creator);

        erc20 = address(token);
        nft = address(nftContract);
        converter = address(conv);

        emit Deployed(creator, erc20, nft, converter);
    }
}
