// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SecureTrade {
    struct Commitment {
        bytes32 hash;
        bool revealed;
    }

    mapping(address => Commitment) public commitments;

    event Committed(address indexed user, bytes32 hash);
    event Revealed(address indexed user, uint256 value, string salt);

    // Step 1: Commit hash = keccak256(abi.encodePacked(value, salt))
    function commit(bytes32 _hash) external {
        require(commitments[msg.sender].hash == bytes32(0), "Already committed");
        commitments[msg.sender] = Commitment(_hash, false);
        emit Committed(msg.sender, _hash);
    }

    // Step 2: Reveal to execute trade securely
    function reveal(uint256 _value, string memory _salt) external {
        Commitment storage c = commitments[msg.sender];
        require(!c.revealed, "Already revealed");
        require(c.hash == keccak256(abi.encodePacked(_value, _salt)), "Invalid reveal");

        c.revealed = true;
        emit Revealed(msg.sender, _value, _salt);

        // Execute secured logic (swap/trade)
        executeSecureTrade(msg.sender, _value);
    }

    function executeSecureTrade(address user, uint256 value) internal {
        // Safe logic, not visible before reveal
        // Example: send tokens or execute swap logic
    }
}
