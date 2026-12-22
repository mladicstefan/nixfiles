message="$1 failed on $(date '+%F %R'). Details: journalctl -u $1"
echo "$message" >> /var/lib/reports/failures.txt
echo "<3>$message"
timeout 10 runuser -u djamla -- env DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus \
  notify-send --urgency=critical "$1 failed" "Details: journalctl -u $1" ||
  echo "No desktop session to notify"
