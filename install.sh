#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
config_root=${XDG_CONFIG_HOME:-"$HOME/.config"}
import_line='@import url("nautilus-jellybeans.css");'

install_gtk_version() {
    version=$1
    source_file="$script_dir/theme/$version/nautilus-jellybeans.css"
    target_dir="$config_root/$version"
    gtk_css="$target_dir/gtk.css"

    mkdir -p "$target_dir"
    cp "$source_file" "$target_dir/nautilus-jellybeans.css"
    touch "$gtk_css"

    if ! grep -Fqx "$import_line" "$gtk_css"; then
        printf '\n%s\n' "$import_line" >> "$gtk_css"
    fi
}

install_gtk_version gtk-4.0
install_gtk_version gtk-3.0

printf '%s\n' 'Installed Nautilus Jellybeans Theme.'
printf '%s\n' 'Close every Nautilus window, then run: nautilus --new-window'
