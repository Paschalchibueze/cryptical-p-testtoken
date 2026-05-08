// SPDX-License-Identifier: MIT
pragma solidity ^0.8.22;

/**
 * 
 *   CrypticalPTestToken (TCP)                     
 *   BEP-20 Token on BNB Smart Chain Testnet         
 *   Built for: Future Interns Blockchain Task 2
 *   Standard:  ERC-20 / BEP-20 (fully compatible)
 *   OpenZeppelin Contracts v5 (latest, audited)              
 * 
 *
 * SECURITY DESIGN DECISIONS
 * ─────────────────────────
 *  Burnable        — Token holders can permanently destroy their own tokens,
 *                      creating a deflationary mechanism. Reduces supply over time.
 *
 *  Pausable        — Owner can freeze ALL transfers in an emergency (e.g., exploit
 *                      detected, regulatory hold). This is the single most important
 *                      security feature for a new token. Prevents attackers from
 *                      draining liquidity if a vulnerability is found post-deploy.
 *
 *  Fixed Supply    — Total supply is minted ONCE at deployment to the owner.
 *                      No mint() function is exposed. This prevents:
 *                        • Rug pulls via infinite minting
 *                        • Supply inflation attacks
 *                        • Accidental over-issuance
 *
 *  Ownable2Step    — Two-step ownership transfer (propose → accept). Prevents
 *                      accidentally transferring ownership to a wrong/dead address
 *                      and losing control of pause/unpause permanently.
 *
 *  No receive()    — Contract does not accept raw BNB. Prevents accidental sends
 *                      and reduces attack surface.
 *
 *  Checks-Effects-Interactions pattern followed throughout.
 *
 *  OZ v5 _update() override — Correct way to combine ERC20Pausable + ERC20Burnable
 *                               in OpenZeppelin v5 (replaces the old _beforeTokenTransfer hook).
 *
 * KNOWN LIMITATIONS (testnet scope)
 * ──────────────────────────────────
 * ⚠ Owner has full pause power — On mainnet you would replace with a
 *   multi-sig (e.g., Gnosis Safe) or a TimelockController + Governor.
 * ⚠ No upgradeability — Contract is immutable once deployed, which is
 *   actually safer for a simple token (no proxy attack surface).
 */

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol";
import "@openzeppelin/contracts/access/Ownable2Step.sol";

contract CrypticalPTestToken is ERC20, ERC20Burnable, ERC20Pausable, Ownable2Step {

    // ─── Events ────────────────────────────────────────────────────────────────

    /// @notice Emitted when the owner pauses all token transfers.
    /// @param account The address that triggered the pause.
    event TokensPaused(address indexed account);

    /// @notice Emitted when the owner resumes all token transfers.
    /// @param account The address that triggered the unpause.
    event TokensUnpaused(address indexed account);

    // ─── Constants ─────────────────────────────────────────────────────────────

    /// @notice Total fixed supply: 100,000,000 TCP (100 million tokens).
    /// @dev    18 decimals = standard ERC-20. Supply is minted once at deploy.
    ///         No further minting is ever possible.
    uint256 public constant INITIAL_SUPPLY = 100_000_000 * 10 ** 18;

    // ─── Constructor ───────────────────────────────────────────────────────────

    /**
     * @notice Deploys the CrypticalPTestToken contract.
     * @dev    Mints the entire fixed supply to the deployer's address.
     *         Ownership is set to the deployer via Ownable2Step.
     *         The contract starts in an UNPAUSED state.
     *
     * @param initialOwner The address that will own the contract and
     *                     receive the entire initial supply.
     *                     MUST NOT be address(0).
     */
    constructor(address initialOwner)
        ERC20("Cryptical P TestToken", "TCP")
        Ownable(initialOwner)
    {
        require(initialOwner != address(0), "TCP: owner cannot be zero address");

        // Mint the entire fixed supply to the initial owner.
        // After this, _mint is never called again — supply is permanently capped.
        _mint(initialOwner, INITIAL_SUPPLY);
    }

    // ─── Owner-Only Functions ──────────────────────────────────────────────────

    /**
     * @notice Pauses all token transfers, minting, and burning.
     * @dev    Can only be called by the contract owner.
     *         Use in emergencies: suspected exploit, regulatory requirement, etc.
     *         Emits {TokensPaused} and the standard {Paused} event from Pausable.
     */
    function pause() external onlyOwner {
        _pause();
        emit TokensPaused(msg.sender);
    }

    /**
     * @notice Resumes all token transfers, minting, and burning.
     * @dev    Can only be called by the contract owner.
     *         Emits {TokensUnpaused} and the standard {Unpaused} event from Pausable.
     */
    function unpause() external onlyOwner {
        _unpause();
        emit TokensUnpaused(msg.sender);
    }

    // ─── View Functions ────────────────────────────────────────────────────────

    /**
     * @notice Returns the number of decimal places used by this token.
     * @dev    Standard ERC-20/BEP-20 is 18. Overriding explicitly for clarity.
     * @return uint8 The decimal count (18).
     */
    function decimals() public pure override returns (uint8) {
        return 18;
    }

    /**
     * @notice Returns whether the contract is currently paused.
     * @return bool True if paused, false if active.
     */
    function isPaused() external view returns (bool) {
        return paused();
    }

    // ─── Required Override ─────────────────────────────────────────────────────

    /**
     * @dev OpenZeppelin v5 requires a single _update() override when combining
     *      ERC20Pausable and ERC20Burnable (or any two extensions that both
     *      override _update). This replaces the old _beforeTokenTransfer hook.
     *
     *      Execution order:
     *        1. ERC20Pausable._update() — reverts if contract is paused
     *        2. ERC20._update()         — executes the actual transfer/mint/burn
     *
     *      This covers transfers, mints, AND burns in one clean override.
     */
    function _update(address from, address to, uint256 value)
        internal
        override(ERC20, ERC20Pausable)
    {
        super._update(from, to, value);
    }
}
