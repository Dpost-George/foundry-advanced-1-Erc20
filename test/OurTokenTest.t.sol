// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";
import {OurToken} from "../src/OurToken.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;

    //Users for test
    address userE = makeAddr("userE");
    address userA = makeAddr("userA");
    address userM = makeAddr("userM");
    address userNo = makeAddr("userNo");
    //Initial Balance for each of our users
    uint256 constant STARTING_USER_BALANCE = 1000 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

        vm.prank(msg.sender);
        ourToken.transfer(userE, STARTING_USER_BALANCE);
    }

    function test_balnaceUserE() public view {
        assertEq(STARTING_USER_BALANCE, ourToken.balanceOf(userE));
    }

    function testAllowancesWork() public {
        //transferFrom
        uint256 initialAllowance = 1000 ether;
        uint256 transferAmount = 500 ether;
        // UserE approves userM to spend tokens on her behalf
        vm.prank(userE);
        ourToken.approve(userM, initialAllowance);

        vm.prank(userM);
        ourToken.transferFrom(userE, userM, transferAmount);

        //assert
        assertEq(ourToken.balanceOf(userM), transferAmount);
        assertEq(
            ourToken.balanceOf(userE),
            (initialAllowance - transferAmount)
        );
    }
}
