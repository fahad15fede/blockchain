// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FundMe {
    // Mapping to store funders' addresses and their funded amounts
    mapping(address => uint256) public funders;

    // Array to keep track of all unique funders' addresses
    address[] public fundersList;

    /**
     * @notice Allows users to deposit funds into the contract.
     * @dev Requires msg.value to be strictly greater than 0.1 Ether.
     */
    function deposit() public payable {
        // Require statement with a condition and error message
        require(msg.value > 0.0002 ether, "Deposit amount must be greater than 0.1 ether");

        // If this is the funder's first time depositing, add them to the list
        if (funders[msg.sender] == 0) {
            fundersList.push(msg.sender);
        }

        // Update the mapping with the accumulated funds
        funders[msg.sender] += msg.value;
    }

    /**
     * @notice Returns the contract's total balance.
     */
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}
