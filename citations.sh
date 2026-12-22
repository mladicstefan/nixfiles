set -eu
readme=$1
ledger=$2
awk '$0 !~ "^- C" NR "\\. " { exit 1 }' "$ledger"
marks=$(grep -oE '\[C[0-9]+\]' "$readme" | wc -l)
links=$(grep -oE '\[C[0-9]+\]\(CITATIONS\.md\?plain=1#L[0-9]+\)' "$readme" | wc -l)
test "$marks" -gt 0
test "$marks" -eq "$links"
grep -oE '\[C[0-9]+\]\(CITATIONS\.md\?plain=1#L[0-9]+\)' "$readme" | sort -u | while read -r link; do
  number=${link#\[C}
  number=${number%%\]*}
  test "$link" = "[C$number](CITATIONS.md?plain=1#L$number)"
  sed -n "${number}p" "$ledger" | grep -q "^- C$number\\. "
done
