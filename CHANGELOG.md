# Changelog

All notable changes to GoldenFib Signal Engine are documented here.

Format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

---

## [1.2.0] — 2025-07-01

### Added
- Golden Zone visual fill (gold shading between 50% and 61.8% levels)
- Tooltips on all input parameters
- Input grouping in settings panel (`Core Settings` / `Risk Management`)
- `minval` / `maxval` guards on all numeric inputs

### Changed
- Alert message formatting — aligned columns with spaces for cleaner mobile display
- Plot linewidth for EMA increased to 2 for better visibility

---

## [1.1.0] — 2025-06-15

### Added
- Smart Lot Calculator — position size computed and included in alert message
- `slDist` / `riskUsd` / `smartLot` variables with full comments

### Fixed
- Edge case: `smartLot` safely returns `0` when `slDist = 0` (no division by zero)

---

## [1.0.0] — 2025-06-01

### Initial Release
- EMA(50) trend filter
- Fractal swing high/low detection with configurable lookback
- Fibonacci Golden Zone computation (50% and 61.8%)
- Swing-Failure Pattern (SFP) signal logic for BUY and SELL
- Signal arrows via `plotshape`
- Mobile alert integration via `alert()` function
- Lookback period, risk %, account size, and EMA period as user inputs
