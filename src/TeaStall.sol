// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

contract TeaStall {
    using SafeERC20 for IERC20;

    IERC20 public immutable token;
    address public immutable owner;
    uint256 public constant PRICE = 5e18;
    mapping(address => uint256) public cups;

    constructor(address tokenAddress) {
        token = IERC20(tokenAddress);
        owner = msg.sender;
    }

    function buyTea() external {
        cups[msg.sender] += 1;
        token.safeTransferFrom(msg.sender, owner, PRICE);
    }
}
