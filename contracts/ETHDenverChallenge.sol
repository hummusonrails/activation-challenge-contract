// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 *
 * ETHDenver 2026 - Arbitrum Challenge
 *
 *
 * Welcome, builder! Your mission is to register your address
 * by completing three steps IN ORDER:
 *
 *   Step 1: Call unlock() with the correct code
 *   Step 2: Call confirm() with the correct phrase
 *   Step 3: Call register() to complete the challenge
 *
 * Read the contract carefully - all the hints you need are here!
 *
 * Good luck!
 */
contract ETHDenverChallenge {

    // HINTS

    /**
     * HINT FOR STEP 1:
     * Arbitrum One launched on mainnet in this year.
     * The unlock code is this year!
     */
    uint256 public constant ARBITRUM_MAINNET_LAUNCH_YEAR = 2021;

    /**
     * HINT FOR STEP 2:
     * Write smart contracts in Rust, C, or C++ with Arbitrum ______!
     * (It's a 6-letter word - Arbitrum's Rust SDK for WASM smart contracts)
     * The confirm phrase is this word in ALL CAPS.
     */
    string public constant ARBITRUM_SDK_HINT = "Write smart contracts in Rust with Arbitrum ______!";

    // STATE VARIABLES

    /**
     * Tracks each participant's current stage:
     *   0 = Not started (hasn't called unlock yet)
     *   1 = Unlocked (passed step 1, ready for step 2)
     *   2 = Confirmed (passed step 2, ready for step 3)
     *   3 = Registered (completed all steps!)
     */
    mapping(address => uint8) private participantStage;

    /**
     * Stores the timestamp when each participant completed the challenge.
     * Only populated after successfully calling register().
     */
    mapping(address => uint256) public completionTime;

    /**
     * List of all addresses that have completed the challenge.
     * Used by staff to see who finished.
     */
    address[] private registeredParticipants;

    // EVENTS

    /// @notice Emitted when someone completes Step 1
    event Unlocked(address indexed participant);

    /// @notice Emitted when someone completes Step 2
    event Confirmed(address indexed participant);

    /// @notice Emitted when someone completes all steps!
    event Registered(address indexed participant, uint256 timestamp);

    // CHALLENGE FUNCTIONS

    /**
     * STEP 1: Unlock
     *
     * Call this function with the correct code to begin.
     *
     * @param code The secret code (hint: check the constants above!)
     *
     * Requirements:
     * - You must not have already unlocked
     * - The code must be correct
     */
    function unlock(uint256 code) external {
        // Check: Make sure this address hasn't already unlocked
        require(
            participantStage[msg.sender] == 0,
            "Already unlocked! Move on to step 2: confirm()"
        );

        // Check: Is the code correct?
        // The answer is hidden in plain sight above...
        require(
            code == ARBITRUM_MAINNET_LAUNCH_YEAR,
            "Wrong code! Read the hints at the top of the contract."
        );

        // Success! Update this participant's stage to 1 (Unlocked)
        participantStage[msg.sender] = 1;

        // Let everyone know this address unlocked
        emit Unlocked(msg.sender);
    }

    /**
     * STEP 2: Confirm
     *
     * Call this function with the correct phrase to continue.
     *
     * @param phrase The secret phrase (hint: check the motto hint above!)
     *
     * Requirements:
     * - You must have completed Step 1 first
     * - The phrase must be correct (case sensitive!)
     */
    function confirm(string memory phrase) external {
        // Check: Make sure this address has completed step 1
        require(
            participantStage[msg.sender] == 1,
            "Complete step 1 first! Call unlock() with the correct code."
        );

        // Check: Is the phrase correct?
        // We compare the keccak256 hash of the input to the expected phrase.
        // The phrase is 6 letters, ALL CAPS - Arbitrum's Rust SDK for Wasm smart contracts
        require(
            keccak256(bytes(phrase)) == keccak256(bytes("STYLUS")),
            "Wrong phrase! Check the ARBITRUM_SDK_HINT."
        );

        // Success! Update this participant's stage to 2 (Confirmed)
        participantStage[msg.sender] = 2;

        // Let everyone know this address confirmed
        emit Confirmed(msg.sender);
    }

    /**
     * STEP 3: Register
     *
     * Call this function to complete the challenge and register your address!
     *
     * Requirements:
     * - You must have completed Steps 1 and 2 first
     */
    function register() external {
        // Check: Make sure this address has completed step 2
        require(
            participantStage[msg.sender] == 2,
            "Complete step 2 first! Call confirm() with the correct phrase."
        );

        // Success! Update this participant's stage to 3 (Registered)
        participantStage[msg.sender] = 3;

        // Record the completion timestamp
        completionTime[msg.sender] = block.timestamp;

        // Add this address to our list of successful participants
        registeredParticipants.push(msg.sender);

        // Celebrate!
        emit Registered(msg.sender, block.timestamp);
    }

    // VIEW FUNCTIONS

    /**
     * Check your (or anyone's) current progress in the challenge.
     *
     * @param participant The address to check
     * @return stage The current stage:
     *         0 = Not started
     *         1 = Unlocked (step 1 complete)
     *         2 = Confirmed (step 2 complete)
     *         3 = Registered (all steps complete!)
     */
    function checkProgress(address participant) external view returns (uint8 stage) {
        return participantStage[participant];
    }

    /**
     * Get the total number of participants who have completed the challenge.
     *
     * @return count The number of registered participants
     */
    function getRegisteredCount() external view returns (uint256 count) {
        return registeredParticipants.length;
    }

    /**
     * Get the list of all addresses that completed the challenge.
     * Useful for staff to verify completions.
     *
     * @return addresses Array of all registered participant addresses
     */
    function getRegisteredAddresses() external view returns (address[] memory addresses) {
        return registeredParticipants;
    }

    /**
     * Check if a specific address has completed the challenge.
     *
     * @param participant The address to check
     * @return completed True if they finished all steps
     */
    function isRegistered(address participant) external view returns (bool completed) {
        return participantStage[participant] == 3;
    }

    /**
     * Get a human-readable description of a participant's current stage.
     *
     * @param participant The address to check
     * @return description A string describing their progress
     */
    function getProgressDescription(address participant) external view returns (string memory description) {
        uint8 stage = participantStage[participant];

        if (stage == 0) {
            return "Not started - call unlock(code) to begin!";
        } else if (stage == 1) {
            return "Unlocked - call confirm(phrase) to continue!";
        } else if (stage == 2) {
            return "Confirmed - call register() to complete!";
        } else {
            return "Registered - Challenge complete! Congratulations!";
        }
    }
}
