// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {UzairToken} from "../src/UzairToken.sol";

contract UzairTokenTest is Test {
    UzairToken private token;
    address private alice;
    address private spender;

    function setUp() public {
        token = new UzairToken();
        alice = makeAddr("alice");
        spender = makeAddr("spender");
    }

    function test_ConstructorMintsFixedInitialSupplyToDeployer() public view {
        assertEq(token.INITIAL_SUPPLY(), 1_000_000 ether);
        assertEq(token.totalSupply(), token.INITIAL_SUPPLY());
        assertEq(token.balanceOf(address(this)), token.INITIAL_SUPPLY());
    }

    function test_TokenMetadata() public view {
        assertEq(token.name(), "Uzair Token");
        assertEq(token.symbol(), "UZR");
        assertEq(token.decimals(), 18);
    }

    function test_ApproveAndAllowance() public {
        uint256 approvedAmount = 250 ether;

        vm.prank(address(this));
        assertTrue(token.approve(spender, approvedAmount));
        assertEq(token.allowance(address(this), spender), approvedAmount);
    }

    function test_TransferFromUsesAndReducesAllowance() public {
        uint256 approvedAmount = 100 ether;
        uint256 transferAmount = 40 ether;

        token.approve(spender, approvedAmount);
        vm.prank(spender);
        assertTrue(token.transferFrom(address(this), alice, transferAmount));

        assertEq(token.balanceOf(alice), transferAmount);
        assertEq(token.allowance(address(this), spender), approvedAmount - transferAmount);
    }

    function test_TransferFromRevertsAboveAllowance() public {
        uint256 approvedAmount = 1 ether;
        token.approve(spender, approvedAmount);

        vm.expectRevert();
        vm.prank(spender);
        token.transferFrom(address(this), alice, approvedAmount + 1);
    }

    function test_TransferMovesTokensToRecipient() public {
        uint256 amount = 125 ether;

        assertTrue(token.transfer(alice, amount));

        assertEq(token.balanceOf(address(this)), token.INITIAL_SUPPLY() - amount);
        assertEq(token.balanceOf(alice), amount);
    }

    function test_TransferRevertsWhenAmountExceedsBalance() public {
        uint256 amount = token.INITIAL_SUPPLY() + 1;
        vm.expectRevert();
        token.transfer(alice, amount);
    }
}

