#!/usr/bin/env bash
# validate_pine.sh — Local pre-push check for GoldenFib Signal Engine
# Usage: bash scripts/validate_pine.sh

set -e

PINE_FILE="src/GoldenFib_Signal_Engine.pine"
PASS=true

echo ""
echo "═══════════════════════════════════════════════"
echo "  🟡 GoldenFib Signal Engine — Local Validator"
echo "═══════════════════════════════════════════════"
echo ""

# 1. File exists
if [ ! -f "$PINE_FILE" ]; then
  echo "❌ FAIL: $PINE_FILE not found"
  PASS=false
else
  echo "✅ PASS: Pine Script file found"
fi

# 2. Version declaration
if grep -q "//@version=6" "$PINE_FILE"; then
  echo "✅ PASS: Pine Script v6 declaration present"
else
  echo "❌ FAIL: //@version=6 not found in $PINE_FILE"
  PASS=false
fi

# 3. Indicator declaration
if grep -q "indicator(" "$PINE_FILE"; then
  echo "✅ PASS: indicator() call found"
else
  echo "❌ FAIL: indicator() declaration missing"
  PASS=false
fi

# 4. Key functions
for fn in "ta.ema" "ta.highest" "ta.lowest" "plotshape" "alert"; do
  if grep -q "$fn" "$PINE_FILE"; then
    echo "✅ PASS: $fn found"
  else
    echo "⚠️  WARN: $fn not found (might be renamed)"
  fi
done

# 5. No look-ahead bias (check for unoffset ta.highest/ta.lowest)
if grep -qE "ta\.(highest|lowest)\(high," "$PINE_FILE" && ! grep -qE "ta\.(highest|lowest)\(high\[1\]" "$PINE_FILE"; then
  echo "⚠️  WARN: Possible look-ahead bias — check that high/low use [1] offset"
else
  echo "✅ PASS: Look-ahead bias check passed"
fi

# 6. Line count
LINE_COUNT=$(wc -l < "$PINE_FILE")
echo "ℹ️  INFO: $PINE_FILE has $LINE_COUNT lines"

echo ""
if [ "$PASS" = true ]; then
  echo "═══════════════════════════════════════════════"
  echo "  ✅ All checks passed — safe to push"
  echo "═══════════════════════════════════════════════"
else
  echo "═══════════════════════════════════════════════"
  echo "  ❌ Some checks failed — fix before pushing"
  echo "═══════════════════════════════════════════════"
  exit 1
fi
