# 🪙 CrypticalPTestToken (TCP)

> A secure BEP-20 token deployed on BNB Smart Chain Testnet.
---

## Token Details

| Property | Value |
|----------|-------|
| Name | Cryptical P TestToken |
| Symbol | TCP |
| Standard| BEP-20 (ERC-20 compatible) |
| Network | BNB Smart Chain Testnet |
| Chain ID | 97 |
| Total Supply | 100,000,000 TCP |
| Decimals | 18 |
| Contract Address | `0xE9E3e39E91f51060318C0d46Be823fF387165A72` |
| BscScan| https://testnet.bscscan.com/address/0xE9E3e39E91f51060318C0d46Be823fF387165A72 |

---

## Features

| Feature | Description |
|---------|-------------|
| Burnable | Token holders can permanently destroy their tokens — deflationary by design |
| Pausable| Owner can freeze all transfers in an emergency |
| Fixed Suppy | 100M minted once at deploy. No mint function exists — supply cannot be inflated |
| Ownable2Step| Two-step ownership transfer — prevents accidental lockout |

---

## Security Design

- Built on OpenZeppelin Contracts v5 (latest audited release)
- Uses the `_update()` override pattern (OZ v5 standard — not the deprecated hook pattern)
- No `mint()` function exposed — zero rug-pull surface
- No `payable` functions — contract cannot receive BNB
- `Ownable2Step` prevents one-click ownership mistakes
- See [`docs/SECURITY_AUDIT_NOTES.md`](docs/SECURITY_AUDIT_NOTES.md) for full vulnerability assessment

---

## Repository Structure

```
cryptical-p-testtoken/
├── contracts/
│   └── CrypticalPTestToken.sol     ← Main smart contract
├── scripts/
│   └── TestPlan.sol                ← Test cases (run in Remix)
├── docs/
│   ├── DEPLOY_GUIDE.md             ← Step-by-step deployment instructions
│   ├── USECASE_AND_ROADMAP.md      ← Token use case & project roadmap
│   └── SECURITY_AUDIT_NOTES.md    ← Security vulnerability assessment
├── assets/
│   └── (token logo)
└── README.md
```

---

## How to Deploy (Quick Start)

Full instructions in [`docs/DEPLOY_GUIDE.md`](docs/DEPLOY_GUIDE.md).

Tools needed:
1. [MetaMask](https://metamask.io) with BSC Testnet configured (Chain ID: 97)
2. Free tBNB from [BNB Faucet](https://www.bnbchain.org/en/testnet-faucet)
3. [Remix IDE](https://remix.ethereum.org) — browser based, no install

Summary:

1. Open Remix IDE
2. Paste CrypticalPTestToken.sol
3. Compile with Solidity 0.8.22, optimizer ON (200 runs)
4. Deploy via Injected Provider (MetaMask) on BSC Testnet
5. Pass your wallet address as initialOwner
6. Confirm transaction in MetaMask
7. Add TCP to MetaMask via "Import Token"
---

## Contract Functions
### Read (free, no gas)
| Function | Returns | Description |
|----------|---------|-------------|
| `name()` | string | "Cryptical P TestToken" |
| `symbol()` | string | "TCP" |
| `decimals()` | uint8 | 18 |
| `totalSupply()` | uint256 | Current total supply |
| `balanceOf(address)` | uint256 | Token balance of address |
| `allowance(owner, spender)` | uint256 | Current spending allowance |
| `owner()` | address | Current contract owner |
| `pendingOwner()` | address | Address awaiting ownership (Ownable2Step) |
| `isPaused()` | bool | True if transfers are paused |
| `paused()` | bool | Same as isPaused |

### Write (requires gas / tBNB)
| Function | Who Can Call | Description |
|----------|-------------|-------------|
| `transfer(to, amount)` | Anyone | Send TCP to another address |
| `approve(spender, amount)` | Anyone | Approve spender for transferFrom |
| `transferFrom(from, to, amount)` | Approved spenders | Transfer on behalf of another |
| `burn(amount)` | Anyone (own tokens) | Permanently destroy your TCP |
| `burnFrom(account, amount)` | Approved spenders | Burn from approved allowance |
| `pause()` | Owner only | Freeze all transfers |
| `unpause()` | Owner only | Resume all transfers |
| `transferOwnership(address)` | Owner only | Propose new owner (Step 1 of 2) |
| `acceptOwnership()` | Pending owner only | Complete ownership transfer (Step 2 of 2) |
| `renounceOwnership()` | Owner only |  Permanently removes owner — use with caution |

---

## Use Case

TCP is designed as a Freelance Developer Reputation & Payment Token.

- Developers earn TCP for completed work
- TCP can be burned as a quality bond when accepting jobs
- The deflationary burn mechanism creates scarcity over time
- Emergency pause protects users during disputes or security events

Full details: [`docs/USECASE_AND_ROADMAP.md`](docs/USECASE_AND_ROADMAP.md)

---

##  Disclaimer

This token is deployed on BNB Smart Chain Testnet for educational purposes only.
- `TCP` has no real monetary value
- `tBNB` used for gas has no real monetary value
- Do NOT send real BNB to this contract
- This contract has not been professionally audited — do not use on mainnet

---

## License

MIT — see [LICENSE](LICENSE)

---

Built by: [CHIBUEZE IFECHUKWU PASCHAL - CRYPTICAL P] | Future Interns — Blockchain & Crypto Internship 2025

Smart contract framework used : [OpenZeppelin Contracts v5](https://docs.openzeppelin.com/contracts/5.x/)
