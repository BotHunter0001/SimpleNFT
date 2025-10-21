// SPDX-License-Identifier: MIT
pragma solidity ^0.8.25;

contract SimpleNFT {
    string public name = "SimpleNFT";
    string public symbol = "SNFT";

    uint256 private _tokenIds;
    mapping(uint256 => address) private _owners;
    mapping(address => uint256) private _balances;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);

    // ERC721 balanceOf
    function balanceOf(address owner) public view returns (uint256) {
        require(owner != address(0), "Zero address");
        return _balances[owner];
    }

    // ERC721 ownerOf
    function ownerOf(uint256 tokenId) public view returns (address) {
        address owner = _owners[tokenId];
        require(owner != address(0), "Not minted");
        return owner;
    }

    // Mint function
    function mint() external returns (uint256) {
        _tokenIds++;
        uint256 newId = _tokenIds;

        _owners[newId] = msg.sender;
        _balances[msg.sender] += 1;

        emit Transfer(address(0), msg.sender, newId);
        return newId;
    }

    // Basic transfer
    function transferFrom(address from, address to, uint256 tokenId) external {
        require(ownerOf(tokenId) == from, "Not owner");
        require(msg.sender == from, "Not authorized");
        require(to != address(0), "Zero address");

        _balances[from] -= 1;
        _balances[to] += 1;
        _owners[tokenId] = to;

        emit Transfer(from, to, tokenId);
    }
}
