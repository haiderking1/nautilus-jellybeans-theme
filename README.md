# Nautilus Jellybeans Theme

A flat Jellybeans-inspired skin for GNOME Files. It themes the full file canvas, sidebar, headerbar, search, menus, selection, and the breadcrumb container that Nautilus normally paints with its own tint.

![Nautilus Jellybeans Theme](assets/nautilus-jellybeans.png)

## Palette

- Background: `#151515`
- Text: `#dedede`
- Selection: `#464d91`
- Focus: `#ffa460`

## Install

```sh
git clone https://github.com/haiderking1/nautilus-jellybeans-theme.git
cd nautilus-jellybeans-theme
./install.sh
nautilus -q
nautilus --new-window
```

The installer copies the theme into both GTK4 and GTK3 config directories and adds one `@import` line to each `gtk.css`. Existing CSS stays in place.

## Uninstall

```sh
./uninstall.sh
nautilus -q
nautilus --new-window
```

## Notes

- Tested with Nautilus 50.2.2, GTK 4.22.4, and libadwaita 1.9.3 on Wayland.
- The GTK4 file does the Nautilus theming. The smaller GTK3 file keeps older file choosers visually consistent.
- GTK apps read user CSS globally, so other GTK apps may pick up parts of the palette.

## License

MIT
