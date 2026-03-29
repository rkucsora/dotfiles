function __wez_pick_dir
    wezterm cli list --format json 2>/dev/null \
    | jq -r '.[] | "\(.pane_id)\t\(.cwd|sub("^file://[^/]*/";"/"))\t\(.title//"")"' \
    | fzf --prompt "Select pane dir> " --with-nth=2 --delimiter '\t' \
    | cut -f2
end

function wezcp
    set src_dir (pwd)
    set file (find "$src_dir" -maxdepth 1 -type f | fzf --prompt "Pick file to copy> "); test -z "$file"; and return
    set dst_dir (__wez_pick_dir); test -z "$dst_dir"; and return
    cp -iv "$file" "$dst_dir"/
end

