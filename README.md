# Course Token (CRS)

A capped training token with team vesting, on BSC testnet (chain ID 97).
These tokens have no value.

## Addresses

| Contract | Address | Verified code |
| --- | --- | --- |
| CourseToken | `0x7F673F128790845d246fc6B800197737fe032d79` | https://bscscan.com |
| TeamVesting | `0x75C6EC3F6B05Aa30765fCBD56b094dB7D5256B72` | https://bscscan.com |

## Supply
- Cap: 1,000,000 CRS (strict lifetime mint cap — burned tokens do NOT make room for new mints)
- Deployer: 600,000 CRS
- Team vesting: 200,000 CRS, 10-minute cliff, unlocked over 1 hour
- Not minted yet: 200,000 CRS

## What the owner can do
- Mint new tokens to any address, up to the 1,000,000 CRS lifetime cap (`mint`).
- Initiate a 2-step ownership transfer (`transferOwnership`), which only completes when the new owner calls `acceptOwnership`.
- Permanently give up ownership (`renounceOwnership`).

## What the owner cannot do
- Mint more than 1,000,000 CRS in total across the contract's lifetime, even if holders burn tokens.
- Pause transfers, block addresses, charge fees, or take anyone's tokens.
- Change the vesting schedule, redirect vested tokens, or take tokens back from `TeamVesting`.

## Add the token to MetaMask
1. Open MetaMask and switch your network to **BNB Smart Chain Testnet** (Chain ID: `97`).
2. Go to the **Tokens** tab and click **Import tokens**.
3. Paste the `CourseToken` contract address: `0x7F673F128790845d246fc6B800197737fe032d79`
4. Confirm the symbol (`CRS`) and decimals (`18`), then click **Next** -> **Import**.

## Claim vested tokens
1. Make sure you have a small amount of **tBNB** in your beneficiary wallet on BSC Testnet (Chain ID `97`) to pay for gas.
2. Open the `TeamVesting` contract on BscScan Testnet: https://bscscan.com
3. Click **Connect to Web3** and connect your MetaMask wallet (must be the `beneficiary` address).
4. Wait until at least 10 minutes have passed since deployment (or 1 hour for 100% of the 200,000 CRS to unlock).
5. Expand **`1. claim`**, click **Write**, and confirm the transaction in MetaMask.
6. Check your MetaMask `CRS` balance — your unlocked tokens will appear automatically.

## Run the tests
```bash
forge test
```
