// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Capped} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Capped.sol";
import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {Ownable2Step} from "@openzeppelin/contracts/access/Ownable2Step.sol";

contract CourseToken is ERC20Capped, ERC20Burnable, Ownable2Step {
    uint256 public totalMinted;

    error LifetimeCapExceeded(uint256 attempted, uint256 cap);

    constructor()
        ERC20("Course Token", "CRS")
        ERC20Capped(1_000_000e18)
        Ownable(msg.sender)
    {
        _mint(msg.sender, 600_000e18);
    }

    function mint(address to, uint256 value) external onlyOwner {
        _mint(to, value);
    }

    function _update(address from, address to, uint256 value)
        internal
        override(ERC20, ERC20Capped)
    {
        if (from == address(0)) {
            if (totalMinted + value > cap()) {
                revert LifetimeCapExceeded(totalMinted + value, cap());
            }
            totalMinted += value;
        }
        super._update(from, to, value);
    }
}
