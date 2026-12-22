WALLPAPER_DIR="$HOME/.config/wallpapers/"
THUMB_DIR="$HOME/.cache/wallpaper_thumbs/"

mkdir -p "$THUMB_DIR"

mapfile -t WALLPAPERS < <(find -L "$WALLPAPER_DIR" -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' -o -iname '*.bmp' \) | sort)

TOTAL=${#WALLPAPERS[@]}
if ((TOTAL == 0)); then
    echo "No image files found in $WALLPAPER_DIR"
    exit 1
fi

for wallpaper in "${WALLPAPERS[@]}"; do
    filename=$(basename "$wallpaper")
    thumb_path="$THUMB_DIR/${filename%.*}_thumb.jpg"

    if [[ ! -f "$thumb_path" ]] || [[ "$wallpaper" -nt "$thumb_path" ]]; then
        magick "$wallpaper" -resize 150x150^ -gravity center -extent 150x150 "$thumb_path" 2>/dev/null || true
    fi
done

WALLPAPER_LIST=""
for wallpaper in "${WALLPAPERS[@]}"; do
    filename=$(basename "$wallpaper")
    WALLPAPER_LIST+="$filename"$'\n'
done

CHOICE=$(echo "$WALLPAPER_LIST" | wofi --dmenu --prompt "Wallpaper" --insensitive --pre-display-cmd "display-thumb %s")

if [[ -z "$CHOICE" ]]; then
    exit 0
fi

FULL_PATH=""
for wallpaper in "${WALLPAPERS[@]}"; do
    if [[ "$(basename "$wallpaper")" == "$CHOICE" ]]; then
        FULL_PATH="$wallpaper"
        break
    fi
done

if [[ -n "$FULL_PATH" ]]; then
    awww img "$FULL_PATH" --transition-type grow --transition-fps 60 --transition-duration 0.3
else
    echo "Error: Could not find wallpaper file for '$CHOICE'"
    exit 1
fi
