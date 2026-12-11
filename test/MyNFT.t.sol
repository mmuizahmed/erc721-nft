// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {MyNFT} from "../src/MyNFT.sol";

contract MyNFTTest is Test {
    MyNFT nft;
    address alice = makeAddr("alice");
    address bob = makeAddr("bob");

    function setUp() public {
        nft = new MyNFT();
    }

    function testMintTwoNfts() public {
        uint256 firstId = nft.mint(alice);
        uint256 secondId = nft.mint(alice);

        assertTrue(firstId != secondId);
        assertEq(nft.ownerOf(firstId), alice);
        assertEq(nft.ownerOf(secondId), alice);
        assertEq(nft.balanceOf(alice), 2);
    }

    function testTransferOneNft() public {
        uint256 firstId = nft.mint(alice);
        uint256 secondId = nft.mint(alice);

        vm.prank(alice);
        nft.transferFrom(alice, bob, firstId);

        assertEq(nft.ownerOf(firstId), bob);
        assertEq(nft.ownerOf(secondId), alice);
        assertEq(nft.balanceOf(alice), 1);
        assertEq(nft.balanceOf(bob), 1);
    }

    function testNonOwnerCannotTransfer() public {
        uint256 tokenId = nft.mint(alice);

        vm.prank(bob);
        vm.expectRevert("not owner or approved");
        nft.transferFrom(alice, bob, tokenId);
    }

    function testApproveAndTransfer() public {
        uint256 tokenId = nft.mint(alice);

        vm.prank(alice);
        nft.approve(bob, tokenId);

        vm.prank(bob);
        nft.transferFrom(alice, bob, tokenId);
        assertEq(nft.ownerOf(tokenId), bob);
    }
}
