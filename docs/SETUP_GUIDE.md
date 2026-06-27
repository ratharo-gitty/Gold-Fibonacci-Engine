# 🛠️ Setup Guide — GoldenFib Signal Engine

> Complete walkthrough from zero to receiving mobile alerts on your phone.

---

## Prerequisites

- A [TradingView](https://www.tradingview.com) account (free tier works)
- The TradingView mobile app installed (for push notifications)
- Basic familiarity with TradingView charts

---

## Step 1 — Add the Indicator

1. Go to [TradingView](https://www.tradingview.com) and open a chart
2. Set your ticker to **XAUUSD** (or any instrument you trade)
3. Click **Pine Editor** at the bottom of the screen
4. Select all existing code (`Ctrl+A`) and delete it
5. Copy the full contents of [`src/GoldenFib_Signal_Engine.pine`](../src/GoldenFib_Signal_Engine.pine)
6. Paste it into the editor
7. Click **Add to chart** (the play button ▶️)

The indicator will now appear on your chart showing:
- 🟢/🔴 **EMA line** — trend direction
- ⬜ **Step lines** — swing high and swing low
- 🟡 **Golden Zone shading** — the 50–61.8% area
- ▲▼ **Signal arrows** — buy/sell triggers

---

## Step 2 — Configure Your Settings

Click the ⚙️ gear icon next to the indicator name. Set:

| Setting | Recommended Value | Why |
|---|---|---|
| Lookback Period | `100` | Captures meaningful swing points on H1 |
| Risk % | `1.0` | Industry-standard starting risk |
| Account Balance | Your actual balance | Required for accurate lot sizing |
| Trend Filter EMA | `50` | Classic institutional trend filter |

Click **OK** to apply.

---

## Step 3 — Set Up Mobile Alerts

### 3a. Create the Alert

1. Right-click anywhere on the chart
2. Select **Add alert** (or press `Alt+A`)
3. In the **Condition** dropdown, select `GoldenFib Signal Engine`
4. Leave the second dropdown at any option (the alert fires on both buy and sell)
5. Set **Trigger** to `Once Per Bar Close`
   - ⚠️ This is important — it prevents signals from the current unclosed bar

### 3b. Configure Notifications

In the alert creation dialog:

- ✅ Check **App notifications** (push to mobile)
- ✅ Check **Email** (optional backup)
- ❌ Disable webhook unless you're automating

### 3c. Name Your Alert

Give it a clear name like `GoldenFib - XAUUSD H1` so you can identify it in your alerts list.

Click **Create**.

---

## Step 4 — Mobile App Setup

1. Install the **TradingView** app from App Store or Google Play
2. Sign in with the same account
3. Go to **Profile → Settings → Notifications**
4. Make sure **Price alerts** are enabled
5. Allow notifications in your phone's system settings

You're done. When a signal fires at bar close, your phone will buzz with the trade details.

---

## Step 5 — Reading an Alert

```
🚀 GOLDENFIB BUY
Ticker : XAUUSD
Lot    : 0.45
SL     : 2318.50
```

| Field | Meaning |
|---|---|
| Direction | BUY 🚀 or SELL 🔥 |
| Ticker | The instrument that fired |
| Lot | Your calculated position size based on risk settings |
| SL | Your stop-loss price (the swept swing high or low) |

**Entry price:** Use the open of the next bar after the signal bar closes.  
**Stop loss:** The `SL` value in the alert.  
**Take profit:** Manual — minimum 2:1 RR recommended.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| No signals appearing | Lower the lookback period, or check that price is trending (not ranging) |
| Too many signals | Increase the lookback period, or switch to a higher timeframe |
| Alert not firing | Make sure trigger is set to "Once Per Bar Close" |
| Wrong lot size | Verify your Account Balance in the indicator settings |
| Notification not arriving | Check phone notification permissions for TradingView app |

---

## Next Steps

- Read [THEORY.md](THEORY.md) to understand the logic deeply
- Log your trades in [backtest-log-template.md](backtest-log-template.md)
- Check [../CHANGELOG.md](../CHANGELOG.md) for version updates
