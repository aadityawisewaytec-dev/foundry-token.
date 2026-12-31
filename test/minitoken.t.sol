// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Test} from "forge-std/Test.sol";
import {miniToken} from "../src/miniToken.sol";
import {IminiToken} from "../src/interface/Iminitoken.sol";
import {Teastall} from "../src/Teastall.sol";

contract MiniTokenTest is Test {
    miniToken public token;
    Teastall public stall;

    address public owner = address(this);
    address public buyer = makeAddr("buyer");
    uint256 public constant INITIAL_WHOLE_TOKENS = 1000;
    uint256 public constant TEA_PRICE = 5 * 10 ** 18;

    function setUp() public {
        token = new miniToken(INITIAL_WHOLE_TOKENS);
        stall = new Teastall(address(token), TEA_PRICE);

       
        token.transfer(buyer, 50 * 10 ** 18);
    }

    function testInitialSupply() public view {
        assertEq(token.totalSupply(), 1000 * 10 ** 18);
        assertEq(token.balanceOf(owner), 950 * 10 ** 18);
        assertEq(token.balanceOf(buyer), 50 * 10 ** 18);
    }

    function testBuyTeaSuccess() public {
        vm.startPrank(buyer);
        token.approve(address(stall), TEA_PRICE);
        stall.buyTea();
        vm.stopPrank();

        assertEq(token.balanceOf(buyer), 45 * 10 ** 18);
        assertEq(token.balanceOf(owner), 955 * 10 ** 18);
    }

    function testBuyTeaRevertsWithoutApproval() public {
        vm.prank(buyer);
        vm.expectRevert(
            abi.encodeWithSelector(
                IminiToken.InsufficientAllowance.selector,
                address(stall),
                0,
                TEA_PRICE
            )
        );
        stall.buyTea();
    }
function test_InvalidPrice() public {
    vm.prank(buyer);
    vm.expectRevert(Teastall.InvalidPrice.selector);
    new Teastall(address(token), 0); 
}

}
