// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testWrapAndUnwrap() public {WrappedETH w=new WrappedETH(); address a=makeAddr("a"); vm.deal(a,2 ether); vm.prank(a); w.deposit{value:1 ether}(); assertEq(w.balanceOf(a),1 ether); vm.prank(a); w.withdraw(0.4 ether); assertEq(w.balanceOf(a),0.6 ether); assertEq(a.balance,1.4 ether); assertEq(address(w).balance,w.totalSupply()); vm.prank(a); vm.expectRevert(); w.withdraw(1 ether);}
}
