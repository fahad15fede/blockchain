// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract CustomNFT is ERC721, Ownable {

    uint256 public tokenCounter;
    uint256 public maxSupply;
    bool public paused;
    address public minter;          // TokenToNFT contract
    string private _metadataURI;

    constructor(
        string memory name_,
        string memory symbol_,
        string memory metadataURI_,
        uint256 maxSupply_,
        address owner_
    )
        ERC721(name_, symbol_)
        Ownable(owner_)
    {
        _metadataURI = metadataURI_;
        maxSupply = maxSupply_;
    }

    // Owner (factory at deploy time) sets who may mint
    function setMinter(address minter_) external onlyOwner {
        require(minter_ != address(0), "Zero address");
        minter = minter_;
    }

    // Owner or minter can mint
    function mintNFT(address to) external returns (uint256) {
        require(msg.sender == minter || msg.sender == owner(), "Not allowed");
        require(tokenCounter < maxSupply, "Max supply reached");

        uint256 tokenId = tokenCounter;
        tokenCounter++;
        _safeMint(to, tokenId);
        return tokenId;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        require(_ownerOf(tokenId) != address(0), "NFT does not exist");
        return _metadataURI;
    }

    function setMetadataURI(string memory uri) external onlyOwner {
        _metadataURI = uri;
    }

    // NFT owner can burn
    function burn(uint256 tokenId) external {
        require(ownerOf(tokenId) == msg.sender, "Not NFT owner");
        _burn(tokenId);
    }

    function pause() external onlyOwner { paused = true; }
    function unpause() external onlyOwner { paused = false; }

    // Block transfers while paused
    function _update(address to, uint256 tokenId, address auth)
        internal
        override
        returns (address)
    {
        require(!paused, "NFT transfers paused");
        return super._update(to, tokenId, auth);
    }
}
