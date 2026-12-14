// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
contract WrappedETH is ERC20,ReentrancyGuard {
    constructor() ERC20("Wrapped Ether Demo","WETH"){}
    event Deposit(address indexed account,uint256 amount);
    event Withdrawal(address indexed account,uint256 amount);
    function deposit() public payable {require(msg.value>0,"zero deposit");_mint(msg.sender,msg.value);emit Deposit(msg.sender,msg.value);}
    receive() external payable {deposit();}
    function withdraw(uint256 amount) external nonReentrant {require(amount>0,"zero withdrawal");_burn(msg.sender,amount);(bool ok,)=payable(msg.sender).call{value:amount}("");require(ok,"ETH transfer failed");emit Withdrawal(msg.sender,amount);}
}
