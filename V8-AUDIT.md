# V8 audit — V7 to V8

## Closed from V7
1. No asset removal. Fixed: queueDelist / applyDelist, dust-gated, swap-and-pop,
   forced-price escape for a dead oracle. The V7 dead-oracle trap is gone.
2. Skew arbitrage on single-asset exit. Fixed: fee scales with over-pro-rata
   withdrawal, capped 1.00%, retained in the pool for remaining holders.
3. previewRedeem could disagree with redeem. Fixed: both route through _quote.
4. CPC sent to the contract was unrecoverable. Fixed: sweepCPC.
5. Delisted asset could not return. Fixed: applyAsset re-lists.

## Still open
- EIP-2612 permit. Deliberate.
- No per-asset oracle fallback. A dead oracle still bricks navUSD18; the fix is
  governance (delist), not code.
- Fee-on-transfer tokens on the *redeem* leg: accounted is decremented by the
  nominal amount, so an FoT token silently bleeds the pool. List FoT assets only
  if the fee is disclosed.
- Uncompiled. Unaudited.
- Owner is a single address until set to a Safe.

## Test checklist (Foundry, all must pass before testnet)
- [ ] deposit/redeem round trip at flat NAV, fee exact
- [ ] first deposit mints MIN_LIQUIDITY to DEAD
- [ ] redeem beyond pro-rata pays a skew fee, capped at 100 bps
- [ ] previewRedeem == redeem amountOut in every case
- [ ] deposit with minCpcOut too high reverts
- [ ] redeem with minAmountOut too high reverts
- [ ] stale oracle bricks navUSD18
- [ ] stale oracle: redeemInKind still works
- [ ] stale oracle: applyDelist with forcedPrice succeeds
- [ ] applyDelist with > $1 available reverts
- [ ] applyDelist swap-and-pop keeps assetList consistent
- [ ] re-list after delist restores list and index
- [ ] sweepExcess cannot touch accounted
- [ ] sweepCPC moves contract-held CPC
- [ ] reentrancy on redeem and redeemInKind
- [ ] fuzz _quote never exceeds availableOf

## Sequence advice
The audit costs more than the bench rig. Do the rig first. The coin can wait a
year and lose nothing; the patent cannot.