#!/system/bin/sh
RESTRICT_CHG="/sys/class/qcom-battery/restrict_chg"

# Restore to default (enabled)
[ -f "$RESTRICT_CHG" ] && echo 0 > "$RESTRICT_CHG" 2>/dev/null