// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/**
 * @title  CoolPowerCoreReserveCoinV7 (CPC)
 * @notice A floating-NAV basket token. Users deposit whitelisted assets and receive CPC at the
 *         current NAV; they can redeem into a single listed asset (at NAV, minus a small fee) or
 *         take a pro-rata share of every asset ("in kind") at any time, even when paused.
 *
 * WHAT THIS CONTRACT DOES NOT DO (read before describing it to anyone)
 *  - It does NOT deploy deposits into Lido, Beefy, Aerodrome, ETFs or any strategy.
 *  - It does NOT generate yield. The only way value is added is the owner calling injectYield()
 *    with the owner's own tokens; that value vests linearly over STREAM_DURATION.
 *  - It does NOT guarantee that deposits are returned in full. NAV floats with market prices.
 *  - Single-asset redemption depends on that asset having enough liquid balance in the contract
 *    and on a fresh oracle price. The in-kind exit depends on neither.
 *
 * STATUS: UNCOMPILED AND UNAUDITED. Written without a compiler available. Compile, run the Foundry
 *         tests, test on a testnet, and obtain a professional audit before any real funds.
 *
 * ASSET POLICY: list only plain ERC-20 tokens (no rebasing, no transfer hooks, no blacklists you
 *         cannot live with). Use wstETH, not stETH. Tokenized equities/ETFs may restrict who can
 *         hold or transfer them and have stale prices outside market hours; do not list them
 *         without legal and technical review.
 *
 * ORACLE: each asset has an oracle returning the USD price of ONE WHOLE token scaled by 1e18,
 *         plus the update timestamp. Wrap Chainlink (or similar) feeds in a small adapter.
 *         Oracle address, staleness and price bounds can only change through a time-locked queue.
 */

interface IERC20Metadata {
    function decimals() external view returns (uint8);
    function balanceOf(address account) external view returns (uint256);
}

interface IPriceOracle {
    /// @return priceUSD18 USD price of one whole token, scaled by 1e18
    /// @return updatedAt  unix timestamp of the last price update
    function getPrice(address asset) external view returns (uint256 priceUSD18, uint256 updatedAt);
}

/// @dev Minimal safe-transfer helper that tolerates tokens (e.g. USDT) that return no value.
library SafeTransfer {
    function safeTransfer(address token, address to, uint256 amount) internal {
        require(token.code.length > 0, "CPC: token not a contract");
        (bool ok, bytes memory ret) = token.call(abi.encodeWithSelector(0xa9059cbb, to, amount));
        require(ok && (ret.length == 0 || abi.decode(ret, (bool))), "CPC: transfer failed");
    }

    function safeTransferFrom(address token, address from, address to, uint256 amount) internal {
        require(token.code.length > 0, "CPC: token not a contract");
        (bool ok, bytes memory ret) = token.call(abi.encodeWithSelector(0x23b872dd, from, to, amount));
        require(ok && (ret.length == 0 || abi.decode(ret, (bool))), "CPC: transferFrom failed");
    }
}

contract CoolPowerCoreReserveCoinV7 {
    // ------------------------------------------------------------------ ERC-20
    string public constant name = "Cool Power Core Reserve Coin";
    string public constant symbol = "CPC";
    uint8 public constant decimals = 18;

    uint256 public totalSupply;
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    // ------------------------------------------------------------------ constants
    uint256 public constant MIN_LIQUIDITY = 1_000;      // shares permanently locked on first deposit
    address internal constant DEAD = address(0xdead);
    uint256 public constant STREAM_DURATION = 7 days;   // injected yield vests linearly over this
    uint256 public constant TIMELOCK = 2 days;          // delay for listing / oracle changes
    uint256 public constant MAX_ASSETS = 16;
    uint256 public constant MAX_REDEEM_FEE_BPS = 100;   // 1.00%

    // ------------------------------------------------------------------ state
    address public owner;          // intended: Gnosis Safe (use a multi-signer threshold)
    address public pendingOwner;
    bool public paused;            // pauses deposit() and redeem(); never redeemInKind()
    uint256 public redeemFeeBps = 10; // 0.10%, stays in the pool for remaining holders

    struct Asset {
        bool listed;
        bool depositsEnabled;
        bool redeemEnabled;
        uint8 decimals;
        uint32 maxStaleness;       // seconds
        IPriceOracle oracle;
        uint256 minPriceUSD18;     // sanity bounds on the oracle price
        uint256 maxPriceUSD18;
        uint256 depositCap;        // max accounted balance, in token units
    }

    struct Pending {
        address oracle;
        uint32 maxStaleness;
        uint256 minPriceUSD18;
        uint256 maxPriceUSD18;
        uint64 eta;
    }

    struct Stream {
        uint128 amount;            // unvested amount at `start`
        uint64 start;
        uint64 end;
    }

    mapping(address => Asset) public assets;
    address[] public assetList;
    mapping(address => uint256) public accounted;  // reserves the contract treats as backing CPC
    mapping(address => Stream) public streams;     // yield still vesting, per asset
    mapping(address => Pending) public pending;    // queued listings / oracle changes

    uint256 private _locked = 1;

    // ------------------------------------------------------------------ events
    event Deposit(address indexed user, address indexed asset, uint256 amountReceived, uint256 shares);
    event Redeem(address indexed user, address indexed asset, uint256 cpcBurned, uint256 amountOut);
    event RedeemInKind(address indexed user, uint256 cpcBurned, uint256 skipMask);
    event YieldInjected(address indexed asset, uint256 amount, uint256 vestingSeconds);
    event AssetQueued(address indexed asset, address oracle, uint256 eta);
    event AssetApplied(address indexed asset, address oracle);
    event AssetQueueCancelled(address indexed asset);
    event AssetLimitsSet(address indexed asset, uint256 depositCap, bool depositsEnabled, bool redeemEnabled);
    event PausedSet(bool paused);
    event RedeemFeeSet(uint256 bps);
    event ExcessSwept(address indexed token, address indexed to, uint256 amount);
    event OwnershipTransferStarted(address indexed previousOwner, address indexed newOwner);
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    // ------------------------------------------------------------------ modifiers
    modifier onlyOwner() {
        require(msg.sender == owner, "CPC: not owner");
        _;
    }

    modifier nonReentrant() {
        require(_locked == 1, "CPC: reentrancy");
        _locked = 2;
        _;
        _locked = 1;
    }

    constructor(address initialOwner) {
        require(initialOwner != address(0), "CPC: zero owner");
        owner = initialOwner;
        emit OwnershipTransferred(address(0), initialOwner);
    }

    // ================================================================== ERC-20

    function approve(address spender, uint256 value) external returns (bool) {
        allowance[msg.sender][spender] = value;
        emit Approval(msg.sender, spender, value);
        return true;
    }

    function transfer(address to, uint256 value) external returns (bool) {
        _transfer(msg.sender, to, value);
        return true;
    }

    function transferFrom(address from, address to, uint256 value) external returns (bool) {
        uint256 allowed = allowance[from][msg.sender];
        if (allowed != type(uint256).max) {
            require(allowed >= value, "CPC: allowance");
            allowance[from][msg.sender] = allowed - value;
        }
        _transfer(from, to, value);
        return true;
    }

    function _transfer(address from, address to, uint256 value) internal {
        require(to != address(0), "CPC: zero address");
        require(balanceOf[from] >= value, "CPC: balance");
        balanceOf[from] -= value;
        balanceOf[to] += value;
        emit Transfer(from, to, value);
    }

    function _mint(address to, uint256 value) internal {
        totalSupply += value;
        balanceOf[to] += value;
        emit Transfer(address(0), to, value);
    }

    function _burn(address from, uint256 value) internal {
        balanceOf[from] -= value;
        totalSupply -= value;
        emit Transfer(from, address(0), value);
    }

    // ================================================================== pricing / NAV

    /// @notice Yield injected by the owner that has not vested yet (token units).
    function unvestedOf(address asset) public view returns (uint256) {
        Stream memory s = streams[asset];
        if (block.timestamp >= s.end) return 0;
        return (uint256(s.amount) * (s.end - block.timestamp)) / (s.end - s.start);
    }

    /// @notice Balance that currently backs CPC: accounted reserves minus unvested yield.
    function availableOf(address asset) public view returns (uint256) {
        uint256 acc = accounted[asset];
        uint256 unvested = unvestedOf(asset);
        return acc > unvested ? acc - unvested : 0;
    }

    function _price(address asset) internal view returns (uint256 price) {
        Asset storage a = assets[asset];
        uint256 updatedAt;
        (price, updatedAt) = a.oracle.getPrice(asset);
        require(price >= a.minPriceUSD18 && price <= a.maxPriceUSD18, "CPC: price out of bounds");
        require(updatedAt <= block.timestamp && block.timestamp - updatedAt <= a.maxStaleness, "CPC: stale price");
    }

    /// @dev amount is in token units; price is USD per WHOLE token (1e18); result is USD (1e18).
    function _valueUSD18(address asset, uint256 amount, uint256 price) internal view returns (uint256) {
        return (amount * price) / (uint256(10) ** assets[asset].decimals);
    }

    /// @notice Total USD value (1e18) of vested reserves. Reverts if any held asset has a bad price.
    function totalValueUSD18() public view returns (uint256 total) {
        uint256 n = assetList.length;
        for (uint256 i = 0; i < n; ++i) {
            address a = assetList[i];
            uint256 avail = availableOf(a);
            if (avail == 0) continue; // an empty asset's oracle cannot block the contract
            total += _valueUSD18(a, avail, _price(a));
        }
    }

    /// @notice USD value (1e18) of one whole CPC.
    function navUSD18() public view returns (uint256) {
        if (totalSupply == 0) return 1e18;
        return (totalValueUSD18() * 1e18) / totalSupply;
    }

    function previewDeposit(address asset, uint256 amountIn) external view returns (uint256 shares) {
        uint256 nav = navUSD18();
        require(nav > 0, "CPC: NAV is zero");
        shares = (_valueUSD18(asset, amountIn, _price(asset)) * 1e18) / nav;
        if (totalSupply == 0 && shares > MIN_LIQUIDITY) shares -= MIN_LIQUIDITY;
    }

    function previewRedeem(address assetOut, uint256 cpcAmount) external view returns (uint256 amountOut) {
        uint256 valueUSD = (cpcAmount * navUSD18()) / 1e18;
        valueUSD -= (valueUSD * redeemFeeBps) / 10_000;
        amountOut = (valueUSD * (uint256(10) ** assets[assetOut].decimals)) / _price(assetOut);
    }

    // ================================================================== deposit / redeem

    /// @notice Deposit a listed asset and receive CPC at the current NAV.
    /// @param minCpcOut Revert if fewer CPC would be minted (slippage / price-move protection).
    function deposit(address asset, uint256 amountIn, uint256 minCpcOut)
        external
        nonReentrant
        returns (uint256 shares)
    {
        require(!paused, "CPC: paused");
        Asset storage a = assets[asset];
        require(a.listed && a.depositsEnabled, "CPC: deposits disabled");
        require(amountIn > 0, "CPC: zero amount");

        uint256 nav = navUSD18();
        require(nav > 0, "CPC: NAV is zero");
        uint256 price = _price(asset);

        uint256 received = _pull(asset, amountIn); // credits what actually arrived (fee-on-transfer safe)
        require(received > 0, "CPC: nothing received");
        require(accounted[asset] + received <= a.depositCap, "CPC: deposit cap");
        accounted[asset] += received;

        shares = (_valueUSD18(asset, received, price) * 1e18) / nav;
        if (totalSupply == 0) {
            require(shares > MIN_LIQUIDITY, "CPC: first deposit too small");
            _mint(DEAD, MIN_LIQUIDITY);
            shares -= MIN_LIQUIDITY;
        }
        require(shares > 0 && shares >= minCpcOut, "CPC: slippage");
        _mint(msg.sender, shares);
        emit Deposit(msg.sender, asset, received, shares);
    }

    /// @notice Burn CPC for a single listed asset at NAV, minus redeemFeeBps.
    ///         Reverts if that asset does not hold enough vested balance; use redeemInKind then.
    function redeem(address assetOut, uint256 cpcAmount, uint256 minAmountOut)
        external
        nonReentrant
        returns (uint256 amountOut)
    {
        require(!paused, "CPC: paused");
        Asset storage a = assets[assetOut];
        require(a.listed && a.redeemEnabled, "CPC: redemptions disabled");
        require(cpcAmount > 0 && balanceOf[msg.sender] >= cpcAmount, "CPC: bad amount");

        uint256 valueUSD = (cpcAmount * navUSD18()) / 1e18;
        valueUSD -= (valueUSD * redeemFeeBps) / 10_000; // fee stays in the pool
        amountOut = (valueUSD * (uint256(10) ** a.decimals)) / _price(assetOut);
        require(amountOut > 0 && amountOut >= minAmountOut, "CPC: slippage");
        require(amountOut <= availableOf(assetOut), "CPC: asset liquidity low, use redeemInKind");

        _burn(msg.sender, cpcAmount);
        accounted[assetOut] -= amountOut;
        SafeTransfer.safeTransfer(assetOut, msg.sender, amountOut);
        emit Redeem(msg.sender, assetOut, cpcAmount, amountOut);
    }

    /// @notice Burn CPC for a pro-rata share of every asset's vested balance. Needs no oracle, is not
    ///         affected by pause, and charges no fee. Bit i of skipMask forfeits asset i's share
    ///         (use only if a token transfer to you would revert, e.g. you are blacklisted).
    function redeemInKind(uint256 cpcAmount, uint256 skipMask) external nonReentrant {
        require(cpcAmount > 0 && balanceOf[msg.sender] >= cpcAmount, "CPC: bad amount");
        uint256 supply = totalSupply;
        uint256 n = assetList.length;
        uint256[] memory outs = new uint256[](n);

        for (uint256 i = 0; i < n; ++i) {
            if ((skipMask >> i) & 1 == 1) continue;
            address a = assetList[i];
            uint256 out = (availableOf(a) * cpcAmount) / supply;
            outs[i] = out;
            if (out > 0) accounted[a] -= out;
        }

        _burn(msg.sender, cpcAmount);

        for (uint256 i = 0; i < n; ++i) {
            if (outs[i] > 0) SafeTransfer.safeTransfer(assetList[i], msg.sender, outs[i]);
        }
        emit RedeemInKind(msg.sender, cpcAmount, skipMask);
    }

    function _pull(address asset, uint256 amount) internal returns (uint256 received) {
        uint256 balBefore = IERC20Metadata(asset).balanceOf(address(this));
        SafeTransfer.safeTransferFrom(asset, msg.sender, address(this), amount);
        received = IERC20Metadata(asset).balanceOf(address(this)) - balBefore;
    }

    // ================================================================== owner: yield

    /// @notice Owner adds tokens to a listed asset's reserves. The value vests linearly over
    ///         STREAM_DURATION so it cannot be captured by depositing just before the injection.
    function injectYield(address asset, uint256 amount) external onlyOwner nonReentrant {
        require(assets[asset].listed, "CPC: not listed");
        require(amount > 0, "CPC: zero amount");
        uint256 received = _pull(asset, amount);
        require(received > 0, "CPC: nothing received");

        uint256 total = unvestedOf(asset) + received;
        require(total <= type(uint128).max, "CPC: too large");
        accounted[asset] += received;
        streams[asset] = Stream(uint128(total), uint64(block.timestamp), uint64(block.timestamp + STREAM_DURATION));
        emit YieldInjected(asset, received, STREAM_DURATION);
    }

    // ================================================================== owner: assets (time-locked)

    /// @notice Queue a new listing, or an oracle/bounds change for a listed asset. Takes effect after TIMELOCK.
    function queueAsset(
        address asset,
        address oracle_,
        uint32 maxStaleness,
        uint256 minPriceUSD18,
        uint256 maxPriceUSD18
    ) external onlyOwner {
        require(asset.code.length > 0 && oracle_.code.length > 0, "CPC: not a contract");
        require(maxStaleness > 0, "CPC: staleness");
        require(minPriceUSD18 > 0 && maxPriceUSD18 >= minPriceUSD18, "CPC: bounds");
        uint64 eta = uint64(block.timestamp + TIMELOCK);
        pending[asset] = Pending(oracle_, maxStaleness, minPriceUSD18, maxPriceUSD18, eta);
        emit AssetQueued(asset, oracle_, eta);
    }

    function cancelQueuedAsset(address asset) external onlyOwner {
        delete pending[asset];
        emit AssetQueueCancelled(asset);
    }

    /// @notice Apply a queued listing/change after the timelock. New assets start with deposits and
    ///         redemptions disabled and a zero cap; enable them with setAssetLimits().
    function applyAsset(address asset) external onlyOwner {
        Pending memory p = pending[asset];
        require(p.eta != 0 && block.timestamp >= p.eta, "CPC: timelock");
        Asset storage a = assets[asset];
        if (!a.listed) {
            require(assetList.length < MAX_ASSETS, "CPC: too many assets");
            uint8 d = IERC20Metadata(asset).decimals();
            require(d <= 18, "CPC: decimals");
            a.decimals = d;
            a.listed = true;
            assetList.push(asset);
        }
        a.oracle = IPriceOracle(p.oracle);
        a.maxStaleness = p.maxStaleness;
        a.minPriceUSD18 = p.minPriceUSD18;
        a.maxPriceUSD18 = p.maxPriceUSD18;
        delete pending[asset];
        emit AssetApplied(asset, p.oracle);
    }

    function setAssetLimits(address asset, uint256 depositCap, bool depositsEnabled, bool redeemEnabled)
        external
        onlyOwner
    {
        Asset storage a = assets[asset];
        require(a.listed, "CPC: not listed");
        a.depositCap = depositCap;
        a.depositsEnabled = depositsEnabled;
        a.redeemEnabled = redeemEnabled;
        emit AssetLimitsSet(asset, depositCap, depositsEnabled, redeemEnabled);
    }

    // ================================================================== owner: admin

    function setPaused(bool value) external onlyOwner {
        paused = value;
        emit PausedSet(value);
    }

    function setRedeemFeeBps(uint256 bps) external onlyOwner {
        require(bps <= MAX_REDEEM_FEE_BPS, "CPC: fee too high");
        redeemFeeBps = bps;
        emit RedeemFeeSet(bps);
    }

    /// @notice Recover tokens sent to the contract by mistake. Can never touch accounted reserves.
    function sweepExcess(address token, address to) external onlyOwner nonReentrant {
        require(to != address(0), "CPC: zero address");
        uint256 bal = IERC20Metadata(token).balanceOf(address(this));
        uint256 acc = accounted[token];
        require(bal > acc, "CPC: no excess");
        uint256 amount = bal - acc;
        SafeTransfer.safeTransfer(token, to, amount);
        emit ExcessSwept(token, to, amount);
    }

    function transferOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "CPC: zero owner");
        pendingOwner = newOwner;
        emit OwnershipTransferStarted(owner, newOwner);
    }

    function acceptOwnership() external {
        require(msg.sender == pendingOwner, "CPC: not pending owner");
        emit OwnershipTransferred(owner, msg.sender);
        owner = msg.sender;
        pendingOwner = address(0);
    }

    function assetCount() external view returns (uint256) {
        return assetList.length;
    }
}
