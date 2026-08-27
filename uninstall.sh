#!/bin/sh
set -eu

config_root=${XDG_CONFIG_HOME:-"$HOME/.config"}
import_line='@import url("nautilus-jellybeans.css");'

uninstall_gtk_version() {
    version=$1
    target_dir="$config_root/$version"
    gtk_css="$target_dir/gtk.css"

    if [ -f "$gtk_css" ]; then
        temp_file=$(mktemp "$target_dir/gtk.css.XXXXXX")
        grep -Fvx "$import_line" "$gtk_css" > "$temp_file" || true
        chmod --reference="$gtk_css" "$temp_file" 2>/dev/null || true
        mv "$temp_file" "$gtk_css"
    fi

    rm -f "$target_dir/nautilus-jellybeans.css"
}

uninstall_gtk_version gtk-4.0
uninstall_gtk_version gtk-3.0

printf '%s\n' 'Removed Nautilus Jellybeans Theme.'
printf '%s\n' 'Close every Nautilus window, then run: nautilus --new-window'
