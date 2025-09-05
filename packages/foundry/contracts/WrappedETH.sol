//SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

// Good luck!

contract WrappedETH is ERC20("WrappedEth", "WETH") {
    error WrappedETH__InsufficientBalance();
    error WrappedETH__TransactionFailed();

    event Deposit(address indexed user, uint256 amount);
    event Withdrawal(address indexed user, uint256 amount);

    function deposit() public payable {
        _mint(msg.sender, msg.value);
        emit Deposit(msg.sender, msg.value);
    }

    function withdraw(uint256 amount) external {
        if(balanceOf(msg.sender)<amount || address(this).balance<amount){
            revert WrappedETH__InsufficientBalance();
        }
        _burn(msg.sender,amount);
        emit Withdrawal(msg.sender,amount);
        (bool success,)=payable(msg.sender).call{value:amount}("");
        if(!success){
            revert WrappedETH__TransactionFailed();
        }
    }

    receive() external payable {
        deposit();
    }

    fallback() external payable {
        deposit();
    }
}
