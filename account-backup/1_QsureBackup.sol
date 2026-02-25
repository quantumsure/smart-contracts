// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import "@oasisprotocol/sapphire-contracts/contracts/Sapphire.sol";

contract QsureBackup {
    // Mapping from user address to api key to its corresponding phrase
    mapping(address => mapping(string => string)) private phrases;

    // Event to return the phrase to the user, encrypted in the transaction logs
    event PhraseReturned(address indexed sender, bytes32 nonce, string account, bytes phrasecipher);

    function addPhrase(string calldata account, string calldata phrs) external {
        phrases[msg.sender][account] = phrs;
    }

    function getPhrase(bytes32 key, string calldata account) external {
        string memory phrs = phrases[msg.sender][account];
        bytes memory phrs_bytes = bytes(phrs);
        bytes32 nonce = bytes32(Sapphire.randomBytes(32, bytes("quantumsurenonce")));
        bytes memory ad = "additional sequence for randomness";
        bytes memory encrypted = Sapphire.encrypt(key, nonce, phrs_bytes, ad); 
        emit PhraseReturned(msg.sender, nonce, account, encrypted);
    }
}
