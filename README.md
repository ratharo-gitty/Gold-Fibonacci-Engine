<div align="center">

<img src="assets/banner.svg" alt="GoldenFib Signal Engine" width="100%"/>

# 🟡 GoldenFib Signal Engine
### Pine Script v6 · TradingView Indicator

[![Pine Script](https://img.shields.io/badge/Pine%20Script-v6-blue?style=for-the-badge&logo=tradingview&logoColor=white)](https://www.tradingview.com/pine-script-docs/en/v5/)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Active-brightgreen?style=for-the-badge)]()
[![Author](https://img.shields.io/badge/Author-ratharo--gitty-orange?style=for-the-badge)](https://github.com/ratharo-gitty)

> **Fibonacci Golden Zone retracement confluenced with Swing-Failure Pattern detection — with built-in smart lot sizing and mobile alerts.**

</div>

---

## 📖 Table of Contents

- [Overview](#-overview)
- [How It Works](#-how-it-works)
- [Signal Logic](#-signal-logic)
- [Smart Lot Calculator](#-smart-lot-calculator)
- [Installation](#-installation)
- [Configuration](#️-configuration)
- [Alert Setup](#-alert-setup)
- [Backtesting Notes](#-backtesting-notes)
- [Project Structure](#-project-structure)
- [Roadmap](#-roadmap)
- [Disclaimer](#️-disclaimer)
- [Author](#-author)

---

## 🔍 Overview

**GoldenFib Signal Engine** combines two high-probability concepts from technical analysis into a single, clean indicator:

| Concept | Role |
|---|---|
| **Fibonacci Golden Zone (50%–61.8%)** | Defines the key retracement area where reversals are statistically more likely |
| **Swing-Failure Pattern (SFP)** | Detects liquidity sweeps — when price spikes past a key level but fails to hold, signaling a potential reversal |
| **EMA Trend Filter** | Ensures signals only fire in the direction of the macro trend — no counter-trend noise |
| **Smart Lot Calculator** | Automatically sizes your position based on your account balance, risk %, and SL distance |

The result: **high-confluence entries with built-in risk management, sent straight to your phone.**

---

## ⚙️ How It Works

```
         ┌──────────────────────────────────────────────┐
         │            GOLDENFIB SIGNAL ENGINE            │
         │                                              │
         │  1. EMA(50) → determines trend direction     │
         │                                              │
         │  2. ta.highest / ta.lowest over [lookback]   │
         │     → identifies swing highs & lows          │
         │                                              │
         │  3. Fibonacci levels computed:               │
         │       50.0% = hi − (0.500 × range)           │
         │       61.8% = hi − (0.618 × range)           │
         │                                              │
         │  4. SFP check:                               │
         │       BUY  → low sweeps below swing low      │
         │              close recovers above 61.8%       │
         │       SELL → high sweeps above swing high    │
         │              close drops below 50.0%         │
         │                                              │
         │  5. Smart Lot = riskUSD ÷ (slDist × 100)    │
         │                                              │
         │  6. Alert fires → your phone buzzes 📲       │
         └──────────────────────────────────────────────┘
```

---

## 🎯 Signal Logic

### BUY Signal
All three conditions must be true simultaneously:

```pinescript
buySignal = bullTrend          // ① Close is above EMA(50)
        and low < lo           // ② This bar swept below the swing low (liquidity grab)
        and close > gzBot      // ③ Closed back above the 61.8% level (rejection confirmed)
```

### SELL Signal
All three conditions must be true simultaneously:

```pinescript
sellSignal = not bullTrend     // ① Close is below EMA(50)
           and high > hi       // ② This bar swept above the swing high (liquidity grab)
           and close < gzTop   // ③ Closed back below the 50.0% level (rejection confirmed)
```

### Visual Guide

```
SELL EXAMPLE:
  ─────────────── Swing High (hi) ── ← price wicks ABOVE this
  ─────────────── 50.0% (gzTop)  ── ← must CLOSE below here  🔴 SELL
  ─────────────── 61.8% (gzBot)  ──
  ...

BUY EXAMPLE:
  ─────────────── 50.0% (gzTop)  ──
  ─────────────── 61.8% (gzBot)  ── ← must CLOSE above here  🟢 BUY
  ─────────────── Swing Low (lo) ── ← price wicks BELOW this
```

---

## 💰 Smart Lot Calculator

Position size is calculated on every signal bar using fixed-risk methodology:

```
riskUSD  = accountSize × (riskPct / 100)
slDist   = |entry price − stop loss level|
smartLot = riskUSD ÷ (slDist × 100)
```

**Example** (default settings, XAUUSD):
- Account: $10,000
- Risk: 1% → $100 at risk
- SL distance: 2.00 points
- Smart Lot = $100 ÷ (2.00 × 100) = **0.50 lots**

> The lot size is included directly in the mobile alert so you know your exact size before you open the trade.

---

## 🚀 Installation

### Method 1 — TradingView Pine Editor (Recommended)

1. Open [TradingView](https://www.tradingview.com) and navigate to your chart
2. Click **Pine Editor** at the bottom of the screen
3. Copy the full contents of [`src/GoldenFib_Signal_Engine.pine`](src/GoldenFib_Signal_Engine.pine)
4. Paste into the Pine Editor, replacing any existing code
5. Click **Add to chart**

### Method 2 — Publish as Private Script

1. Complete Method 1 steps above
2. In Pine Editor, click **Publish script → Publish privately**
3. Access it from **Invite-only scripts** tab in your Indicators panel

---

## ⚙️ Configuration

Open the indicator settings panel (⚙️ gear icon) to configure:

| Parameter | Default | Description |
|---|---|---|
| **Lookback Period** | `100` | Number of bars to scan for swing highs/lows. Higher = fewer but stronger signals. |
| **Risk %** | `1.0` | Percentage of your account to risk on each trade. |
| **Account Balance** | `10,000` | Your trading account size in USD. Used for lot calculation. |
| **Trend Filter EMA** | `50` | EMA period. Signals only fire in alignment with this trend filter. |

### Recommended Settings by Timeframe

| Timeframe | Lookback | EMA |
|---|---|---|
| M15 | 50 | 200 |
| H1 | 100 | 50 |
| H4 | 50 | 50 |
| D1 | 20 | 20 |

---

## 🔔 Alert Setup

1. Right-click anywhere on the chart → **Add alert**
2. In **Condition**, select `GoldenFib Signal Engine`
3. Set **Trigger** to `Once Per Bar Close` for confirmed signals
4. Enable **Notifications → App notifications** for mobile push alerts

**Alert message format:**
```
🚀 GOLDENFIB BUY
Ticker : XAUUSD
Lot    : 0.45
SL     : 2318.50
```

```
🔥 GOLDENFIB SELL
Ticker : XAUUSD
Lot    : 0.45
SL     : 2341.20
```

---

## 📊 Backtesting Notes

This indicator is **not** a strategy script — it is a signal indicator. To backtest:

1. Add the indicator to your chart
2. Use TradingView's **Strategy Tester** by converting or pairing with a strategy script
3. Alternatively, manually backtest by scrolling through historical bars and logging each signal in [`docs/backtest-log-template.md`](docs/backtest-log-template.md)

**Key things to evaluate:**
- Win rate across different sessions (London / New York)
- Average RR (Risk:Reward) per signal
- Signal frequency on your target timeframe
- Performance difference: trending vs ranging markets

---

## 📁 Project Structure

```
goldenfib-signal-engine/
│
├── src/
│   └── GoldenFib_Signal_Engine.pine   ← Main indicator source
│
├── docs/
│   ├── THEORY.md                      ← Deep-dive: SFP + Fibonacci theory
│   ├── SETUP_GUIDE.md                 ← Step-by-step TradingView setup
│   └── backtest-log-template.md       ← CSV-style log for manual backtesting
│
├── assets/
│   └── banner.svg                     ← Repo banner
│
├── scripts/
│   └── validate_pine.sh               ← Lint/format helper script
│
├── tests/
│   └── signal-scenarios.md            ← Documented test cases & edge cases
│
├── .github/
│   └── workflows/
│       └── lint.yml                   ← CI: checks Pine file is present & valid
│
├── CHANGELOG.md                       ← Version history
├── CONTRIBUTING.md                    ← How to contribute
├── LICENSE                            ← MIT License
└── README.md                          ← You are here
```

---

## 🗺️ Roadmap

- [x] v1.0 — Core SFP + Fibonacci signal logic
- [x] v1.1 — Smart lot calculator integrated into alerts
- [x] v1.2 — Golden Zone visual fill added
- [ ] v2.0 — Multi-timeframe confluence filter
- [ ] v2.1 — ATR-based dynamic SL option
- [ ] v2.2 — Session filter (London / New York only)
- [ ] v3.0 — Companion strategy script for automated backtesting

---

## ⚠️ Disclaimer

> **This indicator is for educational and informational purposes only. It is not financial advice. Trading gold (XAUUSD) and other financial instruments involves significant risk of loss. Past performance of any indicator does not guarantee future results. Always use proper risk management. Never risk more than you can afford to lose. The author is not responsible for any trading losses incurred from the use of this tool.**

---

## 👤 Author

<div align="center">

**Chanratharo Rath** · `ratharo-gitty`

🎓 Software Engineering @ Kirirom Institute of Technology, Cambodia  
⚡ Vibecoder — build fast, ship often, iterate always

[![Email](https://img.shields.io/badge/Email-rathchanratharo%40gmail.com-red?style=flat-square&logo=gmail)](mailto:rathchanratharo@gmail.com)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Chanratharo%20Rath-blue?style=flat-square&logo=linkedin)](https://www.linkedin.com/in/chanratharo-rath-5a4502360)
[![Instagram](https://img.shields.io/badge/Instagram-th9ro__onit4riel-purple?style=flat-square&logo=instagram)](https://www.instagram.com/th9ro_onit4riel)
[![Facebook](https://img.shields.io/badge/Facebook-Profile-1877F2?style=flat-square&logo=facebook)](https://www.facebook.com/share/1AyXxMnXNv/)

---

*"He Who Makes No Mistakes, Makes Nothing."*

</div>
