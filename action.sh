#!/system/bin/sh
MODDIR="${0%/*}"
RESTRICT_CHG="/sys/class/qcom-battery/restrict_chg"
STATE_FILE="$MODDIR/state"

echo "[FastCharge] Action triggered..."

# Check support
if [ ! -f "$RESTRICT_CHG" ]; then
    echo "[FastCharge] ❌ Node not found, device not supported"
    exit 1
fi

chmod 644 "$RESTRICT_CHG" 2>/dev/null

CUR=$(cat "$RESTRICT_CHG")

if [ "$CUR" = "1" ]; then
    echo 0 > "$RESTRICT_CHG"
    echo enabled > "$STATE_FILE"
    echo "[FastCharge] ⚡ Fast charging ENABLED"
else
    echo 1 > "$RESTRICT_CHG"
    echo disabled > "$STATE_FILE"
    echo "[FastCharge] 🐢 Fast charging DISABLED"
fi

echo "[FastCharge] Done."