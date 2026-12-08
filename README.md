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
### Deployment
The crowdfunding contract was deployed with:
- Funding Target: 2 ETH
- Campaign Duration: 1800 seconds
  
### Funding Phase
Three contributors each contributed 1 ETH to the campaign, resulting in a total raised amount of 3 ETH.

### Spending Request
The manager created two funding requests:
- **Request 1**:- **Description**: Green Initiative **Requested Amount**: 10000 wei
- **Request 2**:-  **Description**: Youth Empowerment  **Requested Amount**: 1 ETH
  
### Voting
- Contributors voted on the funding requests using the voteRequest() function.
- The Youth Empowerment request received majority approval from contributors.

## Deployment Proof
The 2_Remix_deployment_proof folder contains screenshots demonstrating contract deployment, campaign funding, request creation, voting, payment transaction and recipient balance verification.


### Approved Payment Transaction
- The campaign manager executed the approved request using the makePayment() function.
- Funds were successfully transferred to the designated recipient account, verifying the complete crowdfunding workflow.



