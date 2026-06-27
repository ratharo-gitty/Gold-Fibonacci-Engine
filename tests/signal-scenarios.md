# 🧪 Signal Scenarios & Edge Cases

> Documented test cases for validating indicator behavior.

---

## Test Case 1 — Standard BUY Signal

**Setup:**
- Timeframe: H1, XAUUSD
- EMA(50) trend: bullish (close > EMA)
- Swing low at 2310.00 over last 100 bars
- Current bar: low prints at 2308.50 (sweeps below), closes at 2312.00

**Expected behavior:**
- `lo = 2310.00` ✅
- `gzBot = hi − (0.618 × range)` computed ✅
- `low < lo` → `2308.50 < 2310.00` → `true` ✅
- `close > gzBot` → depends on range, but assumed `true` for this test ✅
- `buySignal = true` → green triangle appears ✅
- Alert fires with BUY message ✅

---

## Test Case 2 — Standard SELL Signal

**Setup:**
- EMA(50) trend: bearish (close < EMA)
- Swing high at 2340.00 over last 100 bars
- Current bar: high prints at 2342.00, closes at 2337.00

**Expected behavior:**
- `hi = 2340.00` ✅
- `high > hi` → `2342.00 > 2340.00` → `true` ✅
- `close < gzTop` → `2337.00 < gzTop` ✅
- `sellSignal = true` → red triangle appears ✅

---

## Test Case 3 — Signal Suppressed by Trend Filter

**Setup:**
- Price is above EMA (bullTrend = true)
- A SELL condition technically forms

**Expected behavior:**
- `sellSignal = not bullTrend and ...` → `false and ...` → `false` ✅
- No sell arrow appears ✅
- No alert fires ✅
- **Purpose:** Prevents counter-trend signals

---

## Test Case 4 — Zero SL Distance (Edge Case)

**Setup:**
- `slDist = 0` (entry equals swing level exactly)

**Expected behavior:**
- `smartLot = slDist > 0 ? riskUsd / (slDist * 100) : 0` → `smartLot = 0` ✅
- Alert still fires, but lot shows as `0.00` ✅
- User should manually skip this trade ✅
- **No division by zero error** ✅

---

## Test Case 5 — Look-Ahead Bias Check

**Validation method:**
1. Note where a buy signal fires on bar N
2. Replay the chart to bar N−1
3. Confirm `hi` and `lo` values do NOT include bar N's data

**Expected behavior:**
- `ta.highest(high[1], lookback)` → bar N−1 is the most recent included ✅
- Signal does not repaint on bar close ✅

---

## Test Case 6 — Ranging Market (No Clear Trend)

**Setup:**
- Price oscillates above and below EMA frequently
- Many signals fire rapidly

**Expected behavior:**
- More signals = lower quality in ranging conditions ✅
- **Recommendation:** Increase lookback or switch to trend-following markets
- **Known limitation:** The indicator does not have a built-in ranging filter (roadmap v2.x)

---

## Test Case 7 — Very Small Lookback (lookback = 10)

**Setup:**
- lookback = 10 bars

**Expected behavior:**
- `hi` and `lo` reset frequently → many signals
- Swing levels less significant
- **Recommendation:** Keep lookback ≥ 50 for meaningful structure levels

---

## Known Limitations

| Limitation | Impact | Planned Fix |
|---|---|---|
| No session filter | Signals fire in Asian session (low liquidity) | v2.2 session filter |
| No ATR-based SL | Fixed SL at swing high/low only | v2.1 ATR option |
| No ranging filter | More false signals in choppy markets | v2.0 MTF filter |
| Lot size is approximate | Assumes 100 ticks/point — verify for your broker | User input for tick value |
