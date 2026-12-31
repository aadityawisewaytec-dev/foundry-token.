// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {IminiToken} from "./interface/Iminitoken.sol";

contract Teastall {
    IminiToken public immutable token;
    address public owner;
    uint256 public teaPrice;

    error ZeroAddress();
    error InvalidPrice();
    error PaymentFailed();

    event TeaPurchased(address indexed buyer, uint256 price);

    constructor(address tokenAddress, uint256 _teaPrice) {
        if (tokenAddress == address(0)) revert ZeroAddress();
        if (_teaPrice == 0) revert InvalidPrice();
        token = IminiToken(tokenAddress);
        owner = msg.sender;
        teaPrice = _teaPrice;
    }

    function buyTea() external {
        bool ok = token.transferFrom(msg.sender, owner, teaPrice);
        if (!ok) revert PaymentFailed();
        emit TeaPurchased(msg.sender, teaPrice);
    }
}
