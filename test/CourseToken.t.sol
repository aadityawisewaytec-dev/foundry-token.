// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Test} from "forge-std/Test.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {CourseToken} from "../src/CourseToken.sol";

contract CourseTokenTest is Test {
    CourseToken token;
    address owner = makeAddr("owner");
    address asha = makeAddr("asha");

    function setUp() public {
        vm.prank(owner);
        token = new CourseToken();
    }

    function test_OwnerMintsUpToCap() public {
        vm.prank(owner);
        token.mint(asha, 400_000e18);
        assertEq(token.totalSupply(), token.cap());
        assertEq(token.totalMinted(), token.cap());
    }

    function test_RevertWhen_MintGoesOverCap() public {
        vm.prank(owner);
        vm.expectRevert(
            abi.encodeWithSelector(
                CourseToken.LifetimeCapExceeded.selector,
                1_000_001e18,
                1_000_000e18
            )
        );
        token.mint(asha, 400_001e18);
    }

    function test_RevertWhen_StrangerMints() public {
        vm.prank(asha);
        vm.expectRevert(
            abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, asha)
        );
        token.mint(asha, 1e18);
    }

    function test_BurnLowersSupply() public {
        vm.prank(owner);
        token.burn(100_000e18);
        assertEq(token.totalSupply(), 500_000e18);
        assertEq(token.balanceOf(owner), 500_000e18);
    }

   
    function test_BurnDoesNotAllowMintingPastLifetimeCap() public {
        vm.startPrank(owner);
        token.mint(asha, 400_000e18); 
        token.burn(300_000e18);       

        vm.expectRevert(
            abi.encodeWithSelector(
                CourseToken.LifetimeCapExceeded.selector,
                1_000_001e18,
                1_000_000e18
            )
        );
        token.mint(asha, 1e18);
        vm.stopPrank();
    }

    
    function test_TwoStepOwnershipTransfer() public {
        vm.prank(owner);
        token.transferOwnership(asha);
        vm.prank(asha);
        vm.expectRevert(
            abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, asha));
        token.mint(asha, 100e18);
        vm.prank(asha);
        token.acceptOwnership();
        assertEq(token.owner(), asha);
        vm.prank(asha);
        token.mint(asha, 100e18);
        assertEq(token.balanceOf(asha), 100e18);
    }
}
