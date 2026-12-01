# Joint Savings Account | Solidity Prototype

How can two designated account holders share an Ethereum balance? I built a Solidity contract that accepts test ether, limits withdrawals to the configured holders, and records the last withdrawal. In a fresh local test, **16 test ETH in deposits and 15 test ETH in withdrawals left 1 test ETH in the contract**.

## What I built

The [completed contract](Starter_Code/joint_savings-3.sol) lets the deployer configure two distinct holders once. Either holder can initiate a withdrawal to one of the two configured addresses. The contract exposes the live balance and the last withdrawal amount and recipient.

## Demo evidence

These original screenshots illustrate the bootcamp workflow. The current contract was verified in a separate local run.

### Configure the two accounts

![Original account configuration](Execution_Results/SetAccounts.png)

### Deposit test ether

![Original deposit and balance check](Execution_Results/added%2010%20eth%20and%20checkbalance%20.png)

### Withdraw to a configured account

![Original withdrawal to the second configured account](Execution_Results/withdraw%2010%20eth%20to%20account2.png)

[View all seven original screenshots](Execution_Results/)

## How I verified it

I compiled the completed contract with **Solidity 0.5.17** and deployed it to a fresh local Ganache chain. I checked the account setup restrictions, three deposits of 1, 5, and 10 test ETH, withdrawals of 5 and 10 test ETH, the last-withdrawal fields, and live balance updates when ether was sent directly.

The original implementation checked the withdrawal destination without checking the caller. The updated contract checks both and permits only the deployer to set the two holders once. It reads the current balance directly so transfers through the fallback function appear in the balance.

To reproduce the demo in Remix, compile [the completed source](Starter_Code/joint_savings-3.sol) with Solidity 0.5.17, deploy on a local VM, set two test accounts from the deployer, make deposits, and switch to a configured holder before withdrawing. Amount arguments to `withdraw` are in wei. The assignment scaffold remains in [joint_savings.sol](Starter_Code/joint_savings.sol).

## What action it supports

Use this prototype to demonstrate deposits, holder-authorized withdrawals, and balance reconciliation. Either holder may act independently. The design does not require approval from both holders.
