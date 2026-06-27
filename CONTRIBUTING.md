# 🤝 Contributing to GoldenFib Signal Engine

First off — thanks for considering a contribution. Every improvement, no matter how small, makes this better for everyone using it.

---

## Ways to Contribute

### 🐛 Bug Reports
Found a signal that doesn't behave as documented? Open an issue with:
- Your TradingView chart screenshot
- Timeframe and ticker
- Indicator settings (lookback, EMA period)
- What you expected vs what happened

### 💡 Feature Requests
Have an idea for improvement? Open an issue tagged `enhancement`. Good ideas to pitch:
- Session filters
- Multi-timeframe confluence
- ATR-based dynamic SL
- Alternative visual styles

### 🔧 Code Contributions

1. **Fork** this repository
2. Create a **branch**: `git checkout -b feature/your-feature-name`
3. Make your changes to `src/GoldenFib_Signal_Engine.pine`
4. **Test** your changes:
   - Add/describe test scenarios in `tests/signal-scenarios.md`
   - Manually verify on TradingView with at least 3 different tickers
5. **Commit** with a clear message: `git commit -m "feat: add session filter option"`
6. **Push** and open a **Pull Request**

---

## Pine Script Style Guidelines

- Use `//══` section headers for major blocks
- Keep input variables at the top, always with `group` and `tooltip`
- Comment every non-obvious formula
- Avoid look-ahead bias — always offset historical lookups with `[1]`
- Test edge cases (zero distances, flat markets, ultra-short lookbacks)

---

## Commit Message Format

```
type: short description

Types: feat | fix | docs | style | refactor | test | chore
```

Examples:
- `feat: add ATR-based stop loss option`
- `fix: prevent division by zero in lot calculator`
- `docs: update setup guide with M15 recommendations`

---

## Code of Conduct

Be respectful. This is a learning project. Constructive feedback only.

---

*Questions? Reach out at [rathchanratharo@gmail.com](mailto:rathchanratharo@gmail.com)*
