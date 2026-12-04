## **Overview**

This is a Solidity‑based decentralized crowdfunding smart contract that enables contributors to fund a campaign, vote on spending requests, and approve payments transparently on-chain.

## **Contract Features**

- Campaign funding with ETH contributions
- Funding target and deadline tracking
- Manager-controlled request creation
- Contributor voting system
- Majority approval mechanism
- Secure payment transaction.
- Refund support when funding target is not reached.


## **Tech Stack**

- Solidity ^0.8.31
- Remix IDE


## **Demo Flow**

1. Deployed the crowdfunding contract with a funding target of 2 ETH and a campaign duration of 30 minutes.
2. Three contributor accounts funded the campaign by contributing 1 ETH each, resulting in a total of 3 ETH raised.
3. The campaign manager created funding requests for:
- Green Initiative
- Youth Empowerment
4. Contributors voted on the funding requests using the voteRequest() function.
5. The Youth Empowerment request received majority approval from contributors.
6. The campaign manager executed the approved request using the makePayment() function.
7. Funds were successfully transferred to the designated recipient account, verifying the complete crowdfunding workflow.



