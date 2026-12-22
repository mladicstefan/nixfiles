set -o pipefail
count() { sort | uniq -c | sort -rn | head -n 20; }
week() { journalctl --since=-7d --no-pager -q "$@"; }

{
  echo "Week up to $(date '+%F %R')"
  printf '\n== Failed units now\n'
  systemctl --failed --no-legend --plain
  printf '\n== Errors by unit\n'
  week -p err -o json | jq -r '._SYSTEMD_UNIT // .SYSLOG_IDENTIFIER // "unknown"' | count
  printf '\n== Failed logins\n'
  week -o cat | { grep -E 'authentication failure;|FAILED LOGIN' || true; } | count
  printf '\n== AppArmor denials\n'
  week -o cat | { grep -oE 'apparmor="DENIED".* name="[^"]*"' || true; } |
    sed -E 's/.*profile="([^"]*)" name="([^"]*)"/\1 \2/' | count
  printf '\n== Audit events by key\n'
  aureport --input-logs --key --summary --start week-ago | tail -n +6
  printf '\n== Refused connections in the kernel log\n'
  week -k -o cat | grep -c 'refused connection' || true
  printf '\n== Failures reported by maintenance jobs\n'
  tail -n 20 /var/lib/reports/failures.txt 2>/dev/null || echo none
} > "/var/lib/reports/summary-$(date +%F).txt"
