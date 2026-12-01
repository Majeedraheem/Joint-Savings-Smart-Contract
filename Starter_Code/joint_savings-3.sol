pragma solidity ^0.5.0;

/// @notice Local demo of deposits and withdrawals to two configured holders.
contract JointSavings {
    address private initializer;
    address payable private accountOne;
    address payable private accountTwo;
    address public lastToWithdraw;
    uint public lastWithdrawAmount;

    constructor() public {
        initializer = msg.sender;
    }

    function setAccounts(address payable account1, address payable account2) public {
        // Only the deployer can configure the two holders, once.
        require(msg.sender == initializer, "Only deployer can configure");
        require(accountOne == address(0), "Accounts already configured");
        require(account1 != address(0) && account2 != address(0) && account1 != account2,
            "Two distinct nonzero accounts required");
        accountOne = account1;
        accountTwo = account2;
    }

    function withdraw(uint amount, address payable recipient) public {
        // Check both the caller's authority and the payment destination.
        require(msg.sender == accountOne || msg.sender == accountTwo, "Only account holders");
        require(recipient == accountOne || recipient == accountTwo, "Invalid recipient");
        require(amount > 0 && address(this).balance >= amount, "Invalid amount");

        lastToWithdraw = recipient;
        lastWithdrawAmount = amount;
        recipient.transfer(amount);
    }

    // Read the live balance so direct transfers are included.
    function contractBalance() public view returns (uint) {
        return address(this).balance;
    }

    function deposit() public payable {}
    function() external payable {}
}
