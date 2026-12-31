// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Test} from "forge-std/Test.sol";
import {CourseToken} from "../src/CourseToken.sol";
import {TeamVesting} from "../src/TeamVesting.sol";

contract TeamVestingTest is Test {
    CourseToken token;
    TeamVesting vesting;
    address team = makeAddr("team");
    address stranger = makeAddr("stranger");
    uint256 start;

    function setUp() public {
        token = new CourseToken();
        vesting = new TeamVesting(token, team, 90 days, 360 days);
        token.mint(address(vesting), 200_000e18);
        start = vesting.start();
    }

    function test_NothingBeforeCliff() public {
        vm.warp(start + 90 days - 1);
        assertEq(vesting.claimable(), 0);
        vm.expectRevert(TeamVesting.NothingToClaim.selector);
        vesting.claim();
    }

    function test_QuarterUnlocksAtCliff() public {
        vm.warp(start + 90 days);
        assertEq(vesting.claimable(), 50_000e18);
    }

    function test_ClaimsAddUpToTheTotal() public {
        vm.warp(start + 180 days);
        vesting.claim();
        assertEq(token.balanceOf(team), 100_000e18);

        vm.warp(start + 270 days);
        vesting.claim();
        assertEq(token.balanceOf(team), 150_000e18);

        vm.warp(start + 360 days);
        vesting.claim();
        assertEq(token.balanceOf(team), 200_000e18);
        assertEq(token.balanceOf(address(vesting)), 0);
    }

    function test_StrangerCannotRedirectTokens() public {
        vm.warp(start + 180 days);
        vm.prank(stranger);
        vesting.claim();
        
        assertEq(token.balanceOf(stranger), 0);
        assertEq(token.balanceOf(team), 100_000e18);
    }
    function test_balance_of_team_after_duration () public{
        vm.warp (start + vesting.duration()) ; 
        vm.prank(team);
        vesting.claim();
        assertEq(vesting.claimed(),200_000e18) ;
    }
}
