// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

contract CrowdFunding {

    struct Request {
        address payable recipient;
        bool completed;
        string description;
        uint256 value;
        uint256 noOfVoters;
        mapping(address => bool) voters;
    }

   event ContributionReceived(address indexed contributor,uint256 amount);
   event RequestCreated(uint256 indexed requestId, address indexed recipient,uint256 amount);
   event PaymentMade( uint256 indexed requestId, address indexed recipient, uint256 amount);
    

    mapping(uint256 => Request) public  requests;
    mapping(address => uint256) public contributors;

    address public immutable manager;
    uint256 public immutable target;
    uint256 public immutable deadline;

    uint256 public constant MINIMUM_CONTRIBUTION = 100 wei;

    uint256 public raisedAmount;
    uint256 public noOfContributors;
    uint256 public numRequests;

    constructor( uint256 _target, uint256 _deadline) {
        manager = msg.sender;
        target = _target;
        deadline = block.timestamp + _deadline;
    }

    modifier onlyManager() {
        require( msg.sender == manager, "Only manager");
        _;
    }

    function contribute() external payable {
        require( block.timestamp < deadline, "Deadline passed");
        require( msg.value >= MINIMUM_CONTRIBUTION, "Too little ETH");
       
        if (contributors[msg.sender] == 0) {
            noOfContributors++;
        }
        contributors[msg.sender] += msg.value;
        raisedAmount += msg.value;

        emit ContributionReceived(  msg.sender, msg.value );
    }

    function createRequest( string calldata _description, address payable _recipient, uint256 _value) external onlyManager {
      uint256 id = numRequests;
      Request storage request = requests[id];

        request.description = _description;
        request.recipient = _recipient;
        request.value = _value;

        emit RequestCreated(id, _recipient, _value);
        numRequests++;
    }

    function voteRequest( uint256 _requestNo) external {

        require( _requestNo < numRequests, "Invalid request" );
        require( contributors[msg.sender] > 0, "Not contributor");
        Request storage request = requests[_requestNo];
        require(!request.voters[msg.sender], "Already voted");
       
       request.voters[msg.sender] = true;
        request.noOfVoters++;
    }

    function makePayment(uint256 _requestNo) external onlyManager {
    require( _requestNo < numRequests, "Invalid request");
    require( raisedAmount >= target, "Target not reached" );

    Request storage request = requests[_requestNo];

    require(!request.completed, "Already completed" );

        require( request.noOfVoters > noOfContributors / 2, "Not approved" );
        request.completed = true;
        (bool success, ) = request.recipient.call{ value: request.value }("");

        require(success, "Transfer not possible");

        emit PaymentMade( _requestNo, request.recipient, request.value );
        }

    // function refund() external {
    //     require( block.timestamp > deadline, "Deadline active");
    //     require(raisedAmount < target, "Target reached");

    //     uint256 amount = contributors[msg.sender];

    //     require( amount > 0, "No contribution");

    //     delete contributors[msg.sender];

    //     (bool success, ) = payable(msg.sender).call{ value: amount }("");
    //      require(success, "Refund not possible");
    // }

    function getContractBalance() external view returns (uint256)
    {
        return address(this).balance;
    }
}
