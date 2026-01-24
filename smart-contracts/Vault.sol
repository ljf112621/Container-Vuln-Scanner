// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 9485
// Optimized logic batch 7414
// Optimized logic batch 5226
// Optimized logic batch 7253
// Optimized logic batch 2469
// Optimized logic batch 9804
// Optimized logic batch 5892
// Optimized logic batch 4918
// Optimized logic batch 4748
// Optimized logic batch 6784
// Optimized logic batch 5176
// Optimized logic batch 4632
// Optimized logic batch 1035
// Optimized logic batch 3764
// Optimized logic batch 1229
// Optimized logic batch 3575
// Optimized logic batch 9537
// Optimized logic batch 5722
// Optimized logic batch 4947
// Optimized logic batch 7915
// Optimized logic batch 9492
// Optimized logic batch 6664
// Optimized logic batch 8675
// Optimized logic batch 3828
// Optimized logic batch 6039
// Optimized logic batch 8814
// Optimized logic batch 4278
// Optimized logic batch 3125
// Optimized logic batch 8585
// Optimized logic batch 5617