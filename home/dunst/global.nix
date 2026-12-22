{
  config,
  lib,
  pkgs,
  ...
}:
{
  services.dunst.settings.global = {
    monitor = 0;
    follow = "mouse";

    width = "(0, 380)";
    height = "(0, 300)";
    origin = "top-right";
    offset = "(12, 34)";
    scale = 0;
    notification_limit = 5;

    progress_bar = true;
    progress_bar_height = 8;
    progress_bar_frame_width = 0;
    progress_bar_min_width = 150;
    progress_bar_max_width = 348;
    progress_bar_corner_radius = 4;

    indicate_hidden = true;
    transparency = 0;
    separator_height = 0;
    padding = 14;
    horizontal_padding = 16;
    text_icon_padding = 12;
    frame_width = 1;
    frame_color = "#ffffff26";
    gap_size = 8;
    corner_radius = 12;
    separator_color = "frame";
    sort = true;

    font = "Inter 12";
    line_height = 4;
    markup = "full";
    format = "<b>%s</b>\\n%b";
    alignment = "left";
    vertical_alignment = "center";
    show_age_threshold = 60;
    ellipsize = "end";
    ignore_newline = false;
    stack_duplicates = true;
    hide_duplicate_count = false;
    show_indicators = false;

    enable_recursive_icon_lookup = true;
    icon_theme = "Papirus-Dark, Adwaita";
    icon_position = "left";
    min_icon_size = 32;
    max_icon_size = 48;

    sticky_history = true;
    history_length = 20;

    dmenu = "${lib.getExe' config.programs.rofi.finalPackage "rofi"} -dmenu -p dunst";
    browser = lib.getExe' pkgs.xdg-utils "xdg-open";
    always_run_script = true;
    title = "Dunst";
    class = "Dunst";

    mouse_left_click = "do_action, close_current";
    mouse_middle_click = "close_all";
    mouse_right_click = "close_current";
  };
}
