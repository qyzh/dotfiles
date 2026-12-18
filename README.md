# dotfiles — Omarchy Linux

Config pribadi. Config di `config/<app>/` di-symlink ke `~/.config/<app>`, per file untuk hypr dan herdr.
Waybar dan mako tidak ditrack.

## Apps ditrack
`btop cava foot herdr hypr nvim nwg-dock-hyprland tmux`

## Setup
```bash
git clone git@github.com:qyzh/dotfiles.git ~/Work/git/dotfiles
cd ~/Work/git/dotfiles
./link.sh              # link semua app yang ditrack
```

## Kelola
```bash
./link.sh nvim tmux    # link app tertentu
./link.sh unlink       # buang symlink yang menunjuk ke repo (file repo utuh)
./link.sh unlink nvim  # buang symlink satu app
```
File atau direktori asli yang sudah ada di target dipindah ke `<target>.bak-<timestamp>`, bukan dihapus.

## Tambah app baru
```bash
mv ~/.config/<app> config/<app>
./link.sh <app>
```

## Catatan
- hypr: `./link.sh hypr` hanya memasang `bindings.lua` di atas default Omarchy Lua. Pasang plugin `io.github.maajix.spotlight` dan `tahayvr.postcard` dulu agar shortcut berfungsi. Cek dengan `hyprctl reload && hyprctl configerrors`. Jika symlink diganti oleh update atau setup plugin, bandingkan isinya sebelum link ulang. Untuk rollback, setelah `./link.sh unlink hypr` pulihkan `bindings.lua` dari backup tadi.
- herdr: `~/.config/herdr` juga berisi runtime state (plugin, log, sesi, `.env`), jadi `link.sh` hanya me-link file yang ditrack (`config.toml` dan `settings.json`/`allowlist.txt` resurrect), bukan direktorinya. Di mesin baru, jalankan `herdr plugin install` sesuai kebutuhan dan taruh `.env` discord manual.
- `config/btop/themes/current.theme` adalah symlink lokal ke tema Omarchy aktif dan di-ignore.
- `config/nvim/lua/plugins/theme.lua` juga symlink lokal ke tema Omarchy aktif (`~/.local/state/omarchy/current/theme/neovim.lua`) dan di-ignore. `btop.conf` memakai `color_theme = "current"` supaya ikut tema Omarchy.
