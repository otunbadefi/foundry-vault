// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Vault {
    mapping(address => uint256) public balance;
    mapping(address => uint256) public shares;

    uint256 public totalShares;

    // deposit ETH and mint shares
    function deposit() external payable {
        require(msg.value > 0, "No ETH sent");

        uint256 share;
        
        if (totalShares == 0) {
            share = msg.value;
        } else {
            share = (msg.value * totalShares) / address(this).balance;
        }

        balance[msg.sender] += msg.value;
        shares[msg.sender] += share;
        totalShares += share;
    }

    // withdraw proportional ETH
    function withdraw(uint256 _share) external {
        require(shares[msg.sender] >= _share, "Not enough shares");

        uint256 amount = (address(this).balance * _share) / totalShares;

        shares[msg.sender] -= _share;
        totalShares -= _share;

        payable(msg.sender).transfer(amount);
    }

    function contractBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
