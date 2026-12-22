filename="$1"
thumb_dir="$HOME/.cache/wallpaper_thumbs/"
thumb_name="${filename%.*}_thumb.jpg"
thumb_path="$thumb_dir$thumb_name"

if [[ -f "$thumb_path" ]]; then
    echo "img:$thumb_path:text:$filename"
else
    echo "$filename"
fi
