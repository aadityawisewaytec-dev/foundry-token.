// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Test} from "forge-std/Test.sol";
import {IERC20Errors} from "@openzeppelin/contracts/interfaces/draft-IERC6093.sol";
import {TrainingToken} from "../src/TrainingToken.sol";
import {TeaStall} from "../src/TeaStall.sol";

contract OpenZeppelinTokenTest is Test {
    TrainingToken public token;
    TeaStall public stall;

    address public owner = makeAddr("owner");
    address public asha = makeAddr("asha");
    address public ravi = makeAddr("ravi");

    function setUp() public {
        vm.startPrank(owner);
        token = new TrainingToken(1_000_000);
        stall = new TeaStall(address(token));
        token.transfer(asha, 100e18);
        vm.stopPrank();
    }

    function test_SupplyIsInSmallestUnits() public view {
        assertEq(token.totalSupply(), 1_000_000e18);
        assertEq(token.balanceOf(owner), 999_900e18);
    }

    function test_TransferMovesTokens() public {
        vm.prank(asha);
        token.transfer(ravi, 30e18);

        assertEq(token.balanceOf(asha), 70e18);
        assertEq(token.balanceOf(ravi), 30e18);
    }

    function test_BuyTeaUsesAllowance() public {
        vm.startPrank(asha);
        token.approve(address(stall), 12e18);
        stall.buyTea();
        vm.stopPrank();

        assertEq(stall.cups(asha), 1);
        assertEq(token.balanceOf(asha), 95e18);
        assertEq(token.allowance(asha, address(stall)), 7e18);
    }

    function test_RevertWhen_NotApproved() public {
        vm.prank(asha);
        vm.expectRevert(
            abi.encodeWithSelector(
                IERC20Errors.ERC20InsufficientAllowance.selector, address(stall), 0, 5e18
            )
        );
        stall.buyTea();
    }
    function test_MultipleTeaPurchasesUntilAllowanceRunsOut() public {
    vm.startPrank(asha);
    token.approve(address(stall), 12e18);
    stall.buyTea(); 
    stall.buyTea(); 

    assertEq(stall.cups(asha), 2);
    assertEq(token.allowance(asha, address(stall)), 2e18);

   
    vm.expectRevert(
        abi.encodeWithSelector(
            IERC20Errors.ERC20InsufficientAllowance.selector, address(stall), 2e18, 5e18
        )
    );
    stall.buyTea();
    vm.stopPrank();
}
}