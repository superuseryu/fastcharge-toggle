#!/system/bin/sh
MODDIR="${0%/*}"
RESTRICT_CHG="/sys/class/qcom-battery/restrict_chg"
STATE_FILE="$MODDIR/state"

# Wait until node exists
while [ ! -f "$RESTRICT_CHG" ]; do
    sleep 1
done

# Load saved state (default: disabled)
if [ -f "$STATE_FILE" ]; then
    STATE=$(cat "$STATE_FILE")
else
    STATE="disabled"
fi

# Apply state
if [ "$STATE" = "enabled" ]; then
    chmod 644 "$RESTRICT_CHG" 2>/dev/null
    echo 0 > "$RESTRICT_CHG" 2>/dev/null
else
    chmod 644 "$RESTRICT_CHG" 2>/dev/null
    echo 1 > "$RESTRICT_CHG" 2>/dev/null
fi