// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TodoList {
    address public owner;
    uint256 public taskCount;

    constructor() {
        owner = msg.sender;
    }

    struct Task {
        uint256 id;
        string description;
        address user;
        bool completed;
        uint256 amountPaid;
    }

    mapping(uint256 => Task) public tasks;

    event TaskAdded(uint256 indexed id, string description, address indexed user, uint256 amount);
    event TaskCompleted(uint256 indexed id);
    event Withdraw(address indexed owner, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    function addTask(string memory _description) public payable {
        require(msg.value > 0, "Send some ETH with the task");

        taskCount++;
        tasks[taskCount] = Task({
            id: taskCount,
            description: _description,
            user: msg.sender,
            completed: false,
            amountPaid: msg.value
        });

        emit TaskAdded(taskCount, _description, msg.sender, msg.value);
    }

    function markTaskCompleted(uint256 _id) public {
        Task storage task = tasks[_id];
        require(task.user == msg.sender, "Not your task");
        require(!task.completed, "Already completed");

        task.completed = true;
        emit TaskCompleted(_id);
    }

    function withdraw() public onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "Nothing to withdraw");

        (bool sent, ) = owner.call{value: balance}("");
        require(sent, "Withdrawal failed");

        emit Withdraw(owner, balance);
    }

    function getTask(uint256 _id) public view returns (Task memory) {
        return tasks[_id];
    }

    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
}

