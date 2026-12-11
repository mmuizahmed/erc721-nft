// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MyNFT {
    string public name = "Muiz NFT";
    string public symbol = "MNFT";

    uint256 public nextTokenId = 1;

    mapping(uint256 => address) private _owners;
    mapping(address => uint256) public balanceOf;
    mapping(uint256 => address) public getApproved;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event Approval(address indexed owner, address indexed approved, uint256 indexed tokenId);

    function mint(address to) public returns (uint256) {
        require(to != address(0), "mint to zero address");
        uint256 tokenId = nextTokenId;
        nextTokenId++;

        _owners[tokenId] = to;
        balanceOf[to]++;

        emit Transfer(address(0), to, tokenId);
        return tokenId;
    }

    function ownerOf(uint256 tokenId) public view returns (address) {
        address owner = _owners[tokenId];
        require(owner != address(0), "token does not exist");
        return owner;
    }

    function approve(address approved, uint256 tokenId) public {
        require(ownerOf(tokenId) == msg.sender, "only owner can approve");
        getApproved[tokenId] = approved;
        emit Approval(msg.sender, approved, tokenId);
    }

    function transferFrom(address from, address to, uint256 tokenId) public {
        address owner = ownerOf(tokenId);
        require(owner == from, "from is not the owner");
        require(to != address(0), "transfer to zero address");
        require(msg.sender == owner || msg.sender == getApproved[tokenId], "not owner or approved");

        getApproved[tokenId] = address(0);
        balanceOf[from]--;
        balanceOf[to]++;
        _owners[tokenId] = to;

        emit Transfer(from, to, tokenId);
    }
}
