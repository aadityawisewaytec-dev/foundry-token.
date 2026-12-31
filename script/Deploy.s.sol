// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Script, console} from "forge-std/Script.sol";
import {CourseToken} from "../src/CourseToken.sol";
import {TeamVesting} from "../src/TeamVesting.sol";

contract Deploy is Script {
    function run() external {
        require(block.chainid == 31337 || block.chainid == 97, "Wrong network");
        address team = vm.envAddress("TEAM_WALLET");

        vm.startBroadcast();
        CourseToken token = new CourseToken();
        TeamVesting vesting = new TeamVesting(token, team, 10 minutes, 1 hours);
        token.mint(address(vesting), 200_000e18);
        vm.stopBroadcast();

        console.log("Token:  ", address(token));
        console.log("Vesting:", address(vesting));
    }
}
