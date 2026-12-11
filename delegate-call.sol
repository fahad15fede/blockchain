// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StorageLogic {

    uint256 public number;

    function setNumber(uint256 _number) public {
        number = _number;
    }

    function increment() public {
        number++;
    }

    function decrement() public {
        require(number > 0, "Number cannot be negative");
        number--;
    }
}

contract StorageProxy {

    uint256 public number;

    address public logicContract;

    constructor(address _logicContract) {
        logicContract = _logicContract;
    }

    function setNumber(uint256 _number) public {
        (bool success, ) = logicContract.delegatecall(
            abi.encodeWithSignature("setNumber(uint256)", _number)
        );

        require(success, "Delegatecall failed");
    }

    function increment() public {
        (bool success, ) = logicContract.delegatecall(
            abi.encodeWithSignature("increment()")
        );

        require(success, "Delegatecall failed");
    }

    function decrement() public {
        (bool success, ) = logicContract.delegatecall(
            abi.encodeWithSignature("decrement()")
        );

        require(success, "Delegatecall failed");
    }
}
