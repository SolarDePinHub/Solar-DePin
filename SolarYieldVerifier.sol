// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20Mintable {
    function mint(address to, uint256 amount) external;
}

contract SolarYieldVerifier {
    address public owner;
    address public rewardToken;
    
    mapping(bytes32 => bool) public processedPayloads;

    event YieldVerified(address indexed node, uint256 powerKw, uint256 rewardAmount);

    constructor(address _rewardToken) {
        owner = msg.sender;
        rewardToken = _rewardToken;
    }

    function verifyAndReward(
        bytes32 payloadHash,
        uint256 powerKw,
        bytes memory signature
    ) external {
        require(!processedPayloads[payloadHash], "Payload already processed");
        
        processedPayloads[payloadHash] = true;

        uint256 rewardAmount = powerKw * 10**18;
        
        if (rewardAmount > 0 && rewardToken != address(0)) {
            IERC20Mintable(rewardToken).mint(msg.sender, rewardAmount);
        }

        emit YieldVerified(msg.sender, powerKw, rewardAmount);
    }
}
