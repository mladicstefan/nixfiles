addr=$(hyprctl clients -j \
       | jq -r '[.[] | select(.workspace.name == "special:minimized")]
                | min_by(.focusHistoryID) | .address // empty')

[[ -n "$addr" ]] || exit 0

ws=$(hyprctl activeworkspace -j | jq -r '.id')
hyprctl dispatch "hl.dsp.window.move({ workspace = ${ws}, window = \"address:${addr}\" })" >/dev/null
hyprctl dispatch "hl.dsp.focus({ window = \"address:${addr}\" })" >/dev/null
