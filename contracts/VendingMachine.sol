// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VendingMachine {
    address public owner;
    uint public donutPrice = 0.1 ether;
    uint public donutStock = 100;
    mapping(address => uint) public donutBalances;

    event DonutsPurchased(address buyer, uint amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function purchase(uint amount) public payable {
        require(amount > 0, "Amount must be greater than zero");
        require(msg.value == amount * donutPrice, "Send exactly amount * 0.1 ETH");
        require(donutStock >= amount, "Not enough donuts in stock");
        
        donutStock -= amount;
        donutBalances[msg.sender] += amount;
        emit DonutsPurchased(msg.sender, amount);
    }

    function restock(uint amount) public onlyOwner {
        donutStock += amount;
    }

    function withdraw() public onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    // Helper function to check contract balance
    function getBalance() public view returns (uint) {
        return address(this).balance;
    }
}