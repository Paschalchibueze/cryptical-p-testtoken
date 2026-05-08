#  DEPLOY GUIDE — CrypticalPTestToken (TCP)
## BNB Smart Chain Testnet · Complete Step-by-Step

---
## PHASE 1 — Set Up MetaMask for BNB Testnet

### Step 1.1 — Install MetaMask
- Download from: https://metamask.io/download/
- Add to Chrome/Firefox. Create a new wallet and save your seed phrase securely offline.
- NEVER share your seed phrase with anyone, ever.

### Step 1.2 — Add BNB Smart Chain Testnet to MetaMask

Open MetaMask → click the network dropdown → "Add network" → "Add a network manually"

Enter these exact values (from official BNB Chain docs):

| Field | Value |
|-------|-------|
| Network Name | BSC Testnet |
| RPC URL | `https://data-seed-prebsc-1-s1.bnbchain.org:8545` |
| Chain ID | `97` |
| Currency Symbol | `tBNB` |
| Block Explorer URL | `https://testnet.bscscan.com` |

Click Save, then Switch to BSC Testnet.

---

## PHASE 2 — Get Free Testnet BNB (tBNB)

You need tBNB to pay gas fees for deploying the contract.

### Primary Faucet (Official BNB Chain):
1. Go to: https://www.bnbchain.org/en/testnet-faucet
2. Connect your MetaMask wallet
3. Request tBNB — limit is 1 request per 24 hours
4. Wait ~30 seconds for it to arrive

### Backup Faucets (if official is slow/down):
-Chainlink Faucet: https://faucets.chain.link/bnb-chain-testnet
- QuickNode Faucet: https://faucet.quicknode.com/binance-smart-chain/bnb-testnet

### Verify receipt:
- Open MetaMask → BSC Testnet → you should see tBNB balance
- Or check: `https://testnet.bscscan.com/address/YOUR_WALLET_ADDRESS`

---

## PHASE 3 — Open Remix IDE and Load the Contract

### Step 3.1 — Open Remix
Go to: https://remix.ethereum.org
(No installation required — fully browser-based)

### Step 3.2 — Create the contract file
1. In the left panel, click the File Explorer icon 
2. Click the "+" button to create a new file
3. Name it: `CrypticalPTestToken.sol`
4. Paste the entire contents of `contracts/CrypticalPTestToken.sol` from this repo

### Step 3.3 — Install OpenZeppelin (automatic in Remix)
Remix auto-fetches OpenZeppelin from npm when it sees the imports. No manual install needed.

---

## PHASE 4 — Compile the Contract

### Step 4.1 — Open the Solidity Compiler tab
Click the Solidity Compiler icon  in the left sidebar.

### Step 4.2 — Configure compiler settings

| Setting | Value |
|---------|-------|
| Compiler Version | `0.8.22` or higher (must match `pragma solidity ^0.8.22`) |
| Language| Solidity |
| EVM Version | `paris` (default is fine) |
| Optimization | Dont Enable — Runs:  |

### Step 4.3 — Compile
Click "Compile CrypticalPTestToken.sol"

✅ Success: Green checkmark appears, no errors in the console.

❌ Common errors and fixes:

| Error | Fix |
|-------|-----|
| `Source "@openzeppelin/..." not found` | Wait a few seconds for Remix to fetch packages, then re-compile |
| `TypeError: Derived contract must override _update` | You have an older OZ version imported. Ensure you're using `@openzeppelin/contracts@5.x` |
| `ParserError: Source file requires a version...` | Change compiler to `0.8.22` or `0.8.24` |

---

## PHASE 5 — Deploy to BNB Testnet

### Step 5.1 — Open Deploy & Run tab
Click the Deploy & Run Transactions icon (▶) in the left sidebar.

### Step 5.2 — Configure deployment environment

| Setting | Value |
|---------|-------|
| Environment| `Injected Provider - MetaMask` |
| Account | Your MetaMask wallet address (auto-filled) |
| Gas Limit | `3000000` (default is fine, Remix estimates automatically) |
| Contract | `CrypticalPTestToken` |

> When you select "Injected Provider - MetaMask", a popup will ask you to connect MetaMask. Approve it. Make sure MetaMask is on BSC Testnet (Chain ID 97).

### Step 5.3 — Fill in constructor parameter

Under the Deploy button, you'll see one input field:

```
initialOwner: YOUR_METAMASK_WALLET_ADDRESS
```

Copy your wallet address from MetaMask (click the address at the top of MetaMask to copy it) and paste it here.

 Do NOT deploy with `address(0)` (0x000...000) — the contract will reject it.

### Step 5.4 — Deploy

Click the orange "Deploy" button.

MetaMask will pop up asking you to confirm the transaction.
- Check the gas fee (will be a tiny fraction of tBNB — essentially free)
- Click Confirm

### Step 5.5 — Wait for confirmation

Watch the Remix console at the bottom. After ~3-6 seconds (BNB testnet block time):

 You'll see a green checkmark and a transaction hash like:

[vm] from: 0xYourAddress... to: CrypticalPTestToken.(constructor)
---

## PHASE 6 — Verify Deployment on BscScan Testnet

### Step 6.1 — Find your contract address
In Remix, under Deployed Contracts (bottom left), you'll see your contract listed with its address:

CRYPTICALPTEST... at 0xABCDEF1234...  [copy icon]

Click the copy icon to get your contract address.

### Step 6.2 — View on BscScan
Go to: https://testnet.bscscan.com/address/YOUR_CONTRACT_ADDRESS

You should see:
- The deployment transaction
- Contract creation details
- `CrypticalPTestToken` token name

### Step 6.3 — Verify & Publish Source Code (Important for GitHub deliverable)

1. On BscScan testnet, click the "Contract"tab
2. Click "Verify and Publish"
3. Fill in:
   - Compiler Type: Solidity (Single file)
   - Compiler Version: `v0.8.22` (must match what you compiled with)
   - Open Source License:MIT
4. Paste the flattened contract code(in Remix: right-click the file → "Flatten")
5. Enable optimization: Yes, Runs: 200
6. Click "Verify and Publish"

After verification, BscScan will show a green ✓ on the Contract tab, and anyone can read your source code.

---

## PHASE 7 — Add TCP Token to MetaMask

### Step 7.1
In MetaMask, make sure you're on BSC Testnet.

### Step 7.2
Scroll down → click "Import tokens"

### Step 7.3
Enter:

| Field | Value |
|-------|-------|
| Token Contract Address | Your deployed contract address |
| Token Symbol | TCP (auto-filled) |
| Token Decimal | 18 (auto-filled) |

### Step 7.4
Click "Add Custom Token" → "Import Tokens"

 You should now see 100,000,000 TCP in your MetaMask wallet.

Take a screenshot here for your deliverable!

---

## PHASE 8 — Run the Test Plan

Open `scripts/TestPlan.sol` in this repo and run through each test case in Remix.

Key tests to complete and screenshot:
1. Call `totalSupply()` — confirms 100M supply
2. Call `pause()` — confirms emergency stop
3. Try `transfer()` while paused — confirms it reverts
4. Call `unpause()` — confirms resume
5. Call `burn(1000000000000000000000)` — burn 1,000 TCP to show deflationary mechanism

---

##  All Verified Links

| Tool | URL |
|------|-----|
| Remix IDE | https://remix.ethereum.org |
| BNB Official Faucet | https://www.bnbchain.org/en/testnet-faucet |
| Chainlink Faucet (backup) | https://faucets.chain.link/bnb-chain-testnet |
| QuickNode Faucet (backup) | https://faucet.quicknode.com/binance-smart-chain/bnb-testnet |
| BscScan Testnet | https://testnet.bscscan.com |
| MetaMask | https://metamask.io/download/ |
| OpenZeppelin Docs | https://docs.openzeppelin.com/contracts/5.x/ |
| BNB Chain Docs | https://docs.bnbchain.org |
