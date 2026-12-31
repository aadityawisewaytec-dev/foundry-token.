// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

contract TeamVesting {
    using SafeERC20 for IERC20;

    IERC20 public immutable token;
    address public immutable beneficiary;
    uint256 public immutable start;
    uint256 public immutable cliff;      
    uint256 public immutable duration;   
    uint256 public claimed;

    event Claimed(uint256 amount);

    error InvalidSetup();
    error NothingToClaim();

    constructor(
        IERC20 token_,
        address beneficiary_,
        uint256 cliffLength,
        uint256 duration_
    ) {
        if (address(token_) == address(0) || beneficiary_ == address(0))
            revert InvalidSetup();
        if (duration_ == 0 || cliffLength > duration_) revert InvalidSetup();

        token = token_;
        beneficiary = beneficiary_;
        start = block.timestamp;
        cliff = block.timestamp + cliffLength;
        duration = duration_;
    }

    function vested() public view returns (uint256) {
        uint256 total = token.balanceOf(address(this)) + claimed;
        if (block.timestamp < cliff) return 0;
        if (block.timestamp >= start + duration) return total;
        return total * (block.timestamp - start) / duration;
    }

    function claimable() public view returns (uint256) {
        return vested() - claimed;
    }


    function claim() external {
        uint256 amount = claimable();
        if (amount == 0) revert NothingToClaim();

        claimed += amount;
        emit Claimed(amount);
        token.safeTransfer(beneficiary, amount);
    }
}
