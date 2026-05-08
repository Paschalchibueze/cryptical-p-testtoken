// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

/**
 * 
 *    CrypticalPTestToken — Remix Test Interactions      
 *    Run these calls manually in Remix after deploy   
 *
 *
 * PURPOSE: This file documents every function call you should
 * test in Remix IDE to verify your deployed TCP token works
 * correctly and securely before submitting your deliverables.
 *
 * HOW TO USE:
 *   1. Deploy CrypticalPTestToken.sol first (see DEPLOY_GUIDE.md)
 *   2. In Remix, use the "Deployed Contracts" panel to call each function
 *   3. Check each result matches the EXPECTED OUTPUT listed below
 *
 * ─────────────────────────────────────────────────────────
 * TEST PLAN
 * ─────────────────────────────────────────────────────────
 *
 * [TEST 1] Verify token metadata
 * ────────────────────────────────
 *   Call: name()
 *   Expected: "Cryptical P TestToken"
 *
 *   Call: symbol()
 *   Expected: "TCP"
 *
 *   Call: decimals()
 *   Expected: 18
 *
 *   Call: totalSupply()
 *   Expected: 100000000000000000000000000 (100 million * 10^18)
 *
 * [TEST 2] Verify initial supply allocation
 * ──────────────────────────────────────────
 *   Call: balanceOf(<YOUR_WALLET_ADDRESS>)
 *   Expected: 100000000000000000000000000 (entire supply)
 *
 * [TEST 3] Verify ownership
 * ──────────────────────────
 *   Call: owner()
 *   Expected: <YOUR_WALLET_ADDRESS>
 *
 *   Call: isPaused()
 *   Expected: false (contract starts unpaused)
 *
 * [TEST 4] Test a transfer
 * ─────────────────────────
 *   Call: transfer(<ANOTHER_ADDRESS>, 1000000000000000000000)  [= 1000 TCP]
 *   Expected: transaction succeeds, Transfer event emitted
 *
 *   Call: balanceOf(<ANOTHER_ADDRESS>)
 *   Expected: 1000000000000000000000 (1000 TCP)
 *
 * [TEST 5] Test burn functionality
 * ──────────────────────────────────
 *   Call: burn(500000000000000000000)  [= 500 TCP burned from your balance]
 *   Expected: transaction succeeds, Transfer event emitted (to address(0))
 *
 *   Call: totalSupply()
 *   Expected: reduced by 500 TCP from original
 *   This proves the deflationary burn mechanism works.
 *
 * [TEST 6] Test pause / unpause (SECURITY FEATURE)
 * ──────────────────────────────────────────────────
 *   Call: pause()  [from owner wallet only]
 *   Expected: transaction succeeds, Paused + TokensPaused events emitted
 *
 *   Call: isPaused()
 *   Expected: true
 *
 *   Call: transfer(<ANY_ADDRESS>, 1)  [while paused]
 *   Expected: REVERTS with "EnforcedPause" error
 *   This confirms the emergency stop works.
 *
 *   Call: unpause()  [from owner wallet only]
 *   Expected: transaction succeeds, Unpaused + TokensUnpaused events emitted
 *
 *   Call: transfer(<ANY_ADDRESS>, 1)  [after unpause]
 *   Expected: succeeds again ✓
 *
 * [TEST 7] Test access control on pause
 * ──────────────────────────────────────
 *   Switch MetaMask to a DIFFERENT wallet (not owner)
 *   Call: pause()
 *   Expected: REVERTS with "OwnableUnauthorizedAccount" error
 *   This confirms only the owner can pause. ✓
 *
 * [TEST 8] Test Ownable2Step transfer
 * ─────────────────────────────────────
 *   Call: transferOwnership(<NEW_ADDRESS>)
 *   Expected: pendingOwner() = <NEW_ADDRESS>, owner() still = original owner
 *
 *   From <NEW_ADDRESS> wallet:
 *   Call: acceptOwnership()
 *   Expected: owner() = <NEW_ADDRESS>
 *   This is the 2-step safety pattern — prevents sending to wrong address.
 *
 * [TEST 9] Verify no zero-address constructor bypass
 * ────────────────────────────────────────────────────
 *   Deploy with initialOwner = 0x0000000000000000000000000000000000000000
 *   Expected: REVERTS with "TCP: owner cannot be zero address"
 *
 * ─────────────────────────────────────────────────────────
 * SECURITY CHECKS SUMMARY
 * ─────────────────────────────────────────────────────────
 *  Fixed supply (no mint after deploy)
 *  Pause blocks all transfers (tested in TEST 6)
 *  Only owner can pause (tested in TEST 7)
 *  Burn reduces total supply (tested in TEST 5)
 *  Ownable2Step prevents ownership mistakes (TEST 8)
 *  Zero-address owner rejected (TEST 9)
 */
