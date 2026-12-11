// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract CustomERC20 is ERC20, Ownable {

    uint8 private immutable _decimals;

    // initialSupply is in WHOLE tokens (scaled by decimals inside)
    constructor(
        string memory name_,
        string memory symbol_,
        uint8 decimals_,
        uint256 initialSupply,
        address owner_
    )
        ERC20(name_, symbol_)
        Ownable(owner_)
    {
        _decimals = decimals_;
        _mint(owner_, initialSupply * 10 ** uint256(decimals_));
    }

    function decimals() public view override returns (uint8) {
        return _decimals;
    }

    // Only owner can mint more (raw units)
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}
