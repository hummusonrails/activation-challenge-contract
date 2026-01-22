# ETHDenver 2026 - Arbitrum Challenge

A three-step onchain challenge contract.

## Overview

The ETHDenver Challenge is a smart contract that requires participants to complete three sequential steps to register their address. Each step validates knowledge about Arbitrum and tests the participant's ability to interact with smart contracts.

## Challenge Steps

Participants must complete the following steps in order:

### Step 1: Unlock
Call `unlock(uint256 code)` with the correct code.

**Hint:** The code is the year Arbitrum One launched on mainnet.

### Step 2: Confirm
Call `confirm(string memory phrase)` with the correct phrase.

**Hint:** The phrase is a 6-letter word (in ALL CAPS) representing Arbitrum's Rust SDK for WASM smart contracts.

### Step 3: Register
Call `register()` to complete the challenge.

No parameters required. This finalizes your registration and records your completion timestamp.

## Contract Interface

### Core Functions

```solidity
function unlock(uint256 code) external
function confirm(string memory phrase) external
function register() external
```

### View Functions

```solidity
function checkProgress(address participant) external view returns (uint8)
function getProgressDescription(address participant) external view returns (string memory)
function isRegistered(address participant) external view returns (bool)
function getRegisteredCount() external view returns (uint256)
function getRegisteredAddresses() external view returns (address[] memory)
function completionTime(address participant) external view returns (uint256)
```

### Progress Stages

- **0:** Not started
- **1:** Unlocked (Step 1 complete)
- **2:** Confirmed (Step 2 complete)
- **3:** Registered (All steps complete)

## Events

The contract emits the following events:

```solidity
event Unlocked(address indexed participant)
event Confirmed(address indexed participant)
event Registered(address indexed participant, uint256 timestamp)
```

## How to Complete the Challenge

### Using Cast (Foundry)

```bash
# Step 1: Unlock
cast send <CONTRACT_ADDRESS> "unlock(uint256)" 2021 --rpc-url <RPC_URL> --private-key <PRIVATE_KEY>

# Step 2: Confirm
cast send <CONTRACT_ADDRESS> "confirm(string)" "STYLUS" --rpc-url <RPC_URL> --private-key <PRIVATE_KEY>

# Step 3: Register
cast send <CONTRACT_ADDRESS> "register()" --rpc-url <RPC_URL> --private-key <PRIVATE_KEY>
```

### Check Your Progress

```bash
# Check your current stage
cast call <CONTRACT_ADDRESS> "checkProgress(address)" <YOUR_ADDRESS> --rpc-url <RPC_URL>

# Get progress description
cast call <CONTRACT_ADDRESS> "getProgressDescription(address)" <YOUR_ADDRESS> --rpc-url <RPC_URL>

# Verify registration
cast call <CONTRACT_ADDRESS> "isRegistered(address)" <YOUR_ADDRESS> --rpc-url <RPC_URL>
```

### Using Arbiscan on Arbitrum Sepolia

**Step 1: Navigate to the Contract**

Go to the contract address on Arbiscan: `https://sepolia.arbiscan.io/address/<CONTRACT_ADDRESS>`

**Step 2: Connect Your Wallet**

1. Click on the **Contract** tab
2. Click on the **Write Contract** sub-tab
3. Click **Connect to Web3** and connect your wallet (MetaMask, WalletConnect, etc.)
4. Ensure you are connected to the Arbitrum Sepolia network

**Step 3: Complete the Challenge**

1. **Unlock** - Find the `unlock` function
   - Enter the value you discovered in the `code` field
   - Click **Write** and confirm the transaction

2. **Confirm** - Find the `confirm` function
   - Enter the value you discovered in the `phrase` field
   - Click **Write** and confirm the transaction

3. **Register** - Find the `register` function
   - Click **Write** and confirm the transaction

**Step 4: Verify Your Progress**

1. Click on the **Read Contract** sub-tab
2. Use `checkProgress` with your address to see your current stage
3. Use `isRegistered` with your address to verify completion
4. Use `getProgressDescription` with your address for a status message

## Development

This project uses Foundry for smart contract development.

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation)

### Build

```bash
forge build
```

### Deploy

```bash
forge script script/Deploy.s.sol --rpc-url <RPC_URL> --private-key <PRIVATE_KEY> --broadcast
```

## Contract Details

- **Solidity Version:** 0.8.19
- **License:** [MIT](LICENSE)
- **Contract Location:** `contracts/ETHDenverChallenge.sol`

## Additional Resources

- [Arbitrum Documentation](https://docs.arbitrum.io/)
- [Arbiscan for Arbitrum Sepolia](https://sepolia.arbiscan.io/)
- [Foundry Book](https://book.getfoundry.sh/)
