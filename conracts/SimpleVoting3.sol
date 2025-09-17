// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleVoting3 {
    string[] public proposals = ["Yes", "No"];
    mapping(string => uint256) public votes;
    mapping(address => bool) public hasVoted;

    function vote(string calldata proposal) external {
        require(!hasVoted[msg.sender], "Already voted");
        require(
            keccak256(bytes(proposal)) == keccak256(bytes("Yes")) ||
            keccak256(bytes(proposal)) == keccak256(bytes("No")),
            "Invalid proposal"
        );
        votes[proposal]++;
        hasVoted[msg.sender] = true;
    }

    function getVotes(string calldata proposal) external view returns (uint256) {
        return votes[proposal];
    }

    function winningProposal() external view returns (string memory winner) {
        if (votes["Yes"] >= votes["No"]) {
            winner = "Yes";
        } else {
            winner = "No";
        }
    }
}
