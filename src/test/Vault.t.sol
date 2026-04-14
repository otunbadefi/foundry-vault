// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/Vault.sol";

contract VaultTest is Test {
    Vault vault;

    address user = address(1);

    function setUp() public {
        vault = new Vault();
        vm.deal(user, 10 ether);
    }

    function testDeposit() public {
        vm.prank(user);
        vault.deposit{value: 1 ether}();

        assertEq(vault.contractBalance(), 1 ether);
    }

    function testWithdraw() public {
        vm.startPrank(user);

        vault.deposit{value: 2 ether}();
        vault.withdraw(1);

        vm.stopPrank();

        assertTrue(address(user).balance > 0);
    }
}
