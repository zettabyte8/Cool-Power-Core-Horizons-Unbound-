// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// STATUS: UNRUN. Written without a Solidity compiler. Run `forge test -vvv`, fix any compile errors,
// and treat these tests as a starting point, not as proof of safety.

import "forge-std/Test.sol";
import "../src/CoolPowerCoreReserveCoinV7.sol";

interface ITestToken {
    function mint(address to, uint256 amt) external;
    function approve(address spender, uint256 amt) external;
    function balanceOf(address a) external view returns (uint256);
}

abstract contract BaseToken {
    string public name;
    string public symbol;
    uint8 public decimals;
    uint256 internal feeBps;
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    constructor(string memory n, string memory s, uint8 d, uint256 f) {
        name = n;
        symbol = s;
        decimals = d;
        feeBps = f;
    }

    function mint(address to, uint256 amt) external {
        balanceOf[to] += amt;
    }

    function _move(address from, address to, uint256 amt) internal {
        require(balanceOf[from] >= amt, "bal");
        balanceOf[from] -= amt;
        uint256 fee = (amt * feeBps) / 10_000;
        balanceOf[to] += amt - fee;
    }

    function _spend(address from, uint256 amt) internal {
        uint256 al = allowance[from][msg.sender];
        require(al >= amt, "allow");
        allowance[from][msg.sender] = al - amt;
    }
}

/// Standard ERC-20 (optionally with a transfer fee).
contract MockToken is BaseToken {
    constructor(string memory n, string memory s, uint8 d, uint256 f) BaseToken(n, s, d, f) {}

    function approve(address sp, uint256 amt) external returns (bool) {
        allowance[msg.sender][sp] = amt;
        return true;
    }

    function transfer(address to, uint256 amt) external returns (bool) {
        _move(msg.sender, to, amt);
        return true;
    }

    function transferFrom(address from, address to, uint256 amt) external returns (bool) {
        _spend(from, amt);
        _move(from, to, amt);
        return true;
    }
}

/// USDT-style token: transfer/transferFrom/approve return nothing.
contract NoReturnToken is BaseToken {
    constructor(string memory n, string memory s, uint8 d) BaseToken(n, s, d, 0) {}

    function approve(address sp, uint256 amt) external {
        allowance[msg.sender][sp] = amt;
    }

    function transfer(address to, uint256 amt) external {
        _move(msg.sender, to, amt);
    }

    function transferFrom(address from, address to, uint256 amt) external {
        _spend(from, amt);
        _move(from, to, amt);
    }
}

contract MockOracle {
    mapping(address => uint256) public price;
    mapping(address => uint256) public updatedAt;

    function set(address asset, uint256 p) external {
        price[asset] = p;
        updatedAt[asset] = block.timestamp;
    }

    function getPrice(address asset) external view returns (uint256, uint256) {
        return (price[asset], updatedAt[asset]);
    }
}

contract CoolPowerCoreReserveCoinV7Test is Test {
    CoolPowerCoreReserveCoinV7 cpc;
    MockOracle oracle;
    MockToken usdc;   // 6 decimals
    MockToken weth;   // 18 decimals
    NoReturnToken usdt; // 6 decimals, no return values

    address safe = address(0x5AFE);
    address alice = address(0xA11CE);
    address bob = address(0xB0B);
    address carol = address(0xCA201);

    function setUp() public {
        vm.warp(1_000_000);
        usdc = new MockToken("USD Coin", "USDC", 6, 0);
        weth = new MockToken("Wrapped Ether", "WETH", 18, 0);
        usdt = new NoReturnToken("Tether", "USDT", 6);
        oracle = new MockOracle();
        cpc = new CoolPowerCoreReserveCoinV7(safe);

        vm.startPrank(safe);
        cpc.queueAsset(address(usdc), address(oracle), 1 days, 0.9e18, 1.1e18);
        cpc.queueAsset(address(weth), address(oracle), 1 days, 1_000e18, 10_000e18);
        cpc.queueAsset(address(usdt), address(oracle), 1 days, 0.9e18, 1.1e18);
        vm.warp(block.timestamp + 2 days + 1);
        cpc.applyAsset(address(usdc));
        cpc.applyAsset(address(weth));
        cpc.applyAsset(address(usdt));
        cpc.setAssetLimits(address(usdc), 1_000_000e6, true, true);
        cpc.setAssetLimits(address(weth), 1_000e18, true, true);
        cpc.setAssetLimits(address(usdt), 1_000_000e6, true, true);
        vm.stopPrank();

        _refreshOracle();
    }

    // ---------------------------------------------------------------- helpers

    function _refreshOracle() internal {
        oracle.set(address(usdc), 1e18);
        oracle.set(address(weth), 3200e18);
        oracle.set(address(usdt), 1e18);
    }

    function _deposit(address who, address token, uint256 amt) internal returns (uint256 shares) {
        ITestToken(token).mint(who, amt);
        vm.startPrank(who);
        ITestToken(token).approve(address(cpc), amt);
        shares = cpc.deposit(token, amt, 0);
        vm.stopPrank();
    }

    function _injectYield(address token, uint256 amt) internal {
        ITestToken(token).mint(safe, amt);
        vm.startPrank(safe);
        ITestToken(token).approve(address(cpc), amt);
        cpc.injectYield(token, amt);
        vm.stopPrank();
    }

    // ---------------------------------------------------------------- decimals (the V6 drain bug)

    function test_decimalsAreNormalized() public {
        uint256 a = _deposit(alice, address(usdc), 10_000e6);
        uint256 b = _deposit(bob, address(weth), 1e18);
        assertEq(a, 10_000e18 - 1_000); // first deposit minus MIN_LIQUIDITY
        assertEq(b, 3_200e18);
        assertEq(cpc.navUSD18(), 1e18);
    }

    function test_dustRedeemCannotDrainUsdc() public {
        _deposit(alice, address(usdc), 10_000e6);
        _deposit(bob, address(weth), 1e18);
        vm.prank(bob);
        vm.expectRevert(bytes("CPC: slippage"));
        cpc.redeem(address(usdc), 1e10, 0); // worth about $0.00000001

        vm.prank(bob);
        uint256 out = cpc.redeem(address(usdc), 100e18, 0); // 100 CPC at NAV 1.0, minus 0.10% fee
        assertEq(out, 99_900_000); // 99.9 USDC
    }

    // ---------------------------------------------------------------- slippage / oracle

    function test_depositSlippageGuard() public {
        _deposit(alice, address(usdc), 10_000e6);
        usdc.mint(bob, 100e6);
        vm.startPrank(bob);
        usdc.approve(address(cpc), 100e6);
        vm.expectRevert(bytes("CPC: slippage"));
        cpc.deposit(address(usdc), 100e6, type(uint256).max);
        vm.stopPrank();
    }

    function test_staleOracleBlocksDeposit() public {
        _deposit(alice, address(usdc), 10_000e6);
        vm.warp(block.timestamp + 2 days);
        usdc.mint(bob, 100e6);
        vm.startPrank(bob);
        usdc.approve(address(cpc), 100e6);
        vm.expectRevert(bytes("CPC: stale price"));
        cpc.deposit(address(usdc), 100e6, 0);
        vm.stopPrank();
    }

    function test_priceOutsideBoundsBlocksDeposit() public {
        _deposit(alice, address(usdc), 10_000e6);
        oracle.set(address(usdc), 0.5e18);
        usdc.mint(bob, 100e6);
        vm.startPrank(bob);
        usdc.approve(address(cpc), 100e6);
        vm.expectRevert(bytes("CPC: price out of bounds"));
        cpc.deposit(address(usdc), 100e6, 0);
        vm.stopPrank();
    }

    // ---------------------------------------------------------------- yield streaming / JIT

    function test_yieldVestsLinearlyAndJitDepositorGainsNothing() public {
        _deposit(alice, address(usdc), 10_000e6);
        _injectYield(address(usdc), 1_000e6);
        assertEq(cpc.navUSD18(), 1e18); // nothing vested yet

        uint256 bobShares = _deposit(bob, address(usdc), 10_000e6);
        vm.prank(bob);
        uint256 out = cpc.redeem(address(usdc), bobShares, 0);
        assertEq(out, 9_990e6); // only the 0.10% fee is lost; none of the injected yield captured

        vm.warp(block.timestamp + 3 days + 12 hours);
        _refreshOracle();
        assertEq(cpc.navUSD18(), 1.051e18); // half of 1,000 yield + 10 fee vested

        vm.warp(block.timestamp + 3 days + 12 hours);
        _refreshOracle();
        assertEq(cpc.navUSD18(), 1.101e18); // fully vested
    }

    function test_inKindExcludesUnvestedYield() public {
        uint256 aliceShares = _deposit(alice, address(usdc), 10_000e6);
        _injectYield(address(usdc), 1_000e6);
        vm.prank(alice);
        cpc.redeemInKind(aliceShares, 0);
        assertApproxEqAbs(usdc.balanceOf(alice), 10_000e6, 1);
        assertEq(cpc.accounted(address(usdc)), 1_000e6 + 1); // unvested yield (and 1 unit of rounding) stays
    }

    // ---------------------------------------------------------------- in-kind exit

    function test_inKindExitWorksWhenPausedAndOracleStale() public {
        _deposit(alice, address(usdc), 10_000e6);
        _deposit(bob, address(weth), 1e18);
        vm.prank(safe);
        cpc.setPaused(true);
        vm.warp(block.timestamp + 30 days); // oracle is now stale

        uint256 bobShares = cpc.balanceOf(bob);
        vm.prank(bob);
        cpc.redeemInKind(bobShares, 0);

        // supply is 13,200e18 including the locked MIN_LIQUIDITY shares
        assertEq(usdc.balanceOf(bob), (uint256(10_000e6) * 3_200e18) / 13_200e18);
        assertEq(weth.balanceOf(bob), (uint256(1e18) * 3_200e18) / 13_200e18);
    }

    function test_pausedBlocksDepositAndSingleRedeem() public {
        uint256 shares = _deposit(alice, address(usdc), 10_000e6);
        vm.prank(safe);
        cpc.setPaused(true);

        usdc.mint(bob, 100e6);
        vm.startPrank(bob);
        usdc.approve(address(cpc), 100e6);
        vm.expectRevert(bytes("CPC: paused"));
        cpc.deposit(address(usdc), 100e6, 0);
        vm.stopPrank();

        vm.prank(alice);
        vm.expectRevert(bytes("CPC: paused"));
        cpc.redeem(address(usdc), shares, 0);
    }

    function test_singleRedeemRevertsWhenAssetLiquidityLow() public {
        _deposit(alice, address(usdc), 100e6);       // only $100 of USDC in the pool
        uint256 bobShares = _deposit(bob, address(weth), 1e18); // $3,200 of WETH
        vm.prank(bob);
        vm.expectRevert(bytes("CPC: asset liquidity low, use redeemInKind"));
        cpc.redeem(address(usdc), bobShares, 0);
    }

    // ---------------------------------------------------------------- token quirks

    function test_usdtStyleTokenDepositAndRedeem() public {
        uint256 shares = _deposit(alice, address(usdt), 1_000e6);
        assertGt(shares, 0);
        vm.prank(alice);
        uint256 out = cpc.redeem(address(usdt), 100e18, 0);
        assertEq(out, 99_900_000);
        assertEq(usdt.balanceOf(alice), out);
    }

    function test_feeOnTransferCreditsOnlyWhatArrives() public {
        MockToken feeTok = new MockToken("Fee", "FEE", 6, 100); // 1% fee
        oracle.set(address(feeTok), 1e18);
        vm.startPrank(safe);
        cpc.queueAsset(address(feeTok), address(oracle), 1 days, 0.9e18, 1.1e18);
        vm.warp(block.timestamp + 2 days + 1);
        cpc.applyAsset(address(feeTok));
        cpc.setAssetLimits(address(feeTok), 1_000_000e6, true, true);
        vm.stopPrank();
        _refreshOracle();
        oracle.set(address(feeTok), 1e18);

        _deposit(alice, address(feeTok), 1_000e6);
        assertEq(cpc.accounted(address(feeTok)), 990e6); // 1,000 sent, 990 received
    }

    // ---------------------------------------------------------------- governance / admin

    function test_listingIsTimeLocked() public {
        MockToken t = new MockToken("New", "NEW", 18, 0);
        oracle.set(address(t), 1e18);
        vm.startPrank(safe);
        cpc.queueAsset(address(t), address(oracle), 1 days, 0.5e18, 2e18);
        vm.expectRevert(bytes("CPC: timelock"));
        cpc.applyAsset(address(t));
        vm.stopPrank();
    }

    function test_onlyOwnerFunctions() public {
        vm.startPrank(alice);
        vm.expectRevert(bytes("CPC: not owner"));
        cpc.setPaused(true);
        vm.expectRevert(bytes("CPC: not owner"));
        cpc.setRedeemFeeBps(5);
        vm.expectRevert(bytes("CPC: not owner"));
        cpc.injectYield(address(usdc), 1);
        vm.expectRevert(bytes("CPC: not owner"));
        cpc.setAssetLimits(address(usdc), 1, true, true);
        vm.stopPrank();
    }

    function test_feeCapAndTwoStepOwnership() public {
        vm.prank(safe);
        vm.expectRevert(bytes("CPC: fee too high"));
        cpc.setRedeemFeeBps(101);

        vm.prank(safe);
        cpc.transferOwnership(alice);
        assertEq(cpc.owner(), safe); // not yet
        vm.prank(alice);
        cpc.acceptOwnership();
        assertEq(cpc.owner(), alice);
    }

    function test_sweepExcessCannotTouchReserves() public {
        _deposit(alice, address(usdc), 10_000e6);
        usdc.mint(address(cpc), 5e6); // sent by mistake

        vm.startPrank(safe);
        cpc.sweepExcess(address(usdc), carol);
        assertEq(usdc.balanceOf(carol), 5e6);
        assertEq(cpc.accounted(address(usdc)), 10_000e6);
        vm.expectRevert(bytes("CPC: no excess"));
        cpc.sweepExcess(address(usdc), carol);
        vm.stopPrank();
    }

    // ---------------------------------------------------------------- ERC-20 surface

    function test_erc20ApproveAndTransferFrom() public {
        uint256 shares = _deposit(alice, address(usdc), 10_000e6);
        vm.prank(alice);
        cpc.approve(bob, 100e18);
        vm.prank(bob);
        cpc.transferFrom(alice, carol, 40e18);
        assertEq(cpc.balanceOf(carol), 40e18);
        assertEq(cpc.allowance(alice, bob), 60e18);
        assertEq(cpc.balanceOf(alice), shares - 40e18);

        vm.prank(bob);
        vm.expectRevert(bytes("CPC: allowance"));
        cpc.transferFrom(alice, carol, 61e18);
    }

    function test_previewMatchesActualDeposit() public {
        _deposit(alice, address(usdc), 10_000e6);
        uint256 preview = cpc.previewDeposit(address(weth), 1e18);
        uint256 actual = _deposit(bob, address(weth), 1e18);
        assertEq(preview, actual);
    }
}
