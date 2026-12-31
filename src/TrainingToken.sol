// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";


contract TrainingToken is ERC20 {
    constructor(uint256 wholeTokens) ERC20("Training Token", "TRN") {
        _mint(msg.sender, wholeTokens * 10 ** decimals());
    }
}
