hyprctl clients -j 2>/dev/null | jq -c --arg ws "special:minimized" '
  [.[] | select(.workspace.name == $ws)] as $w
  | { text:    (if ($w | length) > 0 then ("󰖰 " + ($w | length | tostring)) else "" end),
      tooltip: (if ($w | length) > 0
                then ([$w[].title] | join("\n"))
                else "" end) }
' 2>/dev/null || printf '{"text":"","tooltip":""}\n'
