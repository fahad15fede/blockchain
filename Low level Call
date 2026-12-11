
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Bank {

    uint256 public balance;

    event Deposited(address indexed from, uint256 amount);
    event Withdrawn(address indexed to, uint256 amount);

    function deposit() external payable {
        require(msg.value > 0, "Send some ETH");

        balance += msg.value;

        emit Deposited(msg.sender, msg.value);
    }

    function withdraw(
        uint256 amount,
        address payable recipient
    ) external {

        require(amount > 0, "Invalid amount");
        require(amount <= balance, "Insufficient balance");

        balance -= amount;

        (bool success, ) = recipient.call{value: amount}("");

        require(success, "Transfer failed");

        emit Withdrawn(recipient, amount);
    }

    receive() external payable {
        balance += msg.value;

        emit Deposited(msg.sender, msg.value);
    }
}

contract BankCaller {

    function depositToBank(address bank) external payable {

        (bool success, ) = bank.call{value: msg.value}(
            abi.encodeWithSignature("deposit()")
        );

        require(success, "Deposit failed");
    }

    function withdrawFromBank(
        address bank,
        uint256 amount,
        address payable recipient
    ) external {

        (bool success, ) = bank.call(
            abi.encodeWithSignature(
                "withdraw(uint256,address)",
                amount,
                recipient
            )
        );

        require(success, "Withdrawal failed");
    }
}
