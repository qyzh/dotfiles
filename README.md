# dotfiles — Omarchy Linux

Config pribadi. Tiap app ada di `config/<app>/` dan di-symlink utuh ke `~/.config/<app>`.
hypr, waybar, dan mako tidak ditrack: pakai default Omarchy.

## Apps ditrack
`alacritty btop cava fish foot herdr imv kitty nvim nwg-dock-hyprland qutebrowser tmux`

## Setup
```bash
git clone git@github.com:qyzh/dotfiles.git ~/Work/git/dotfiles
cd ~/Work/git/dotfiles
./link.sh              # link semua app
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
- `config/qutebrowser/autoconfig.yml` di-ignore. Tema Omarchy me-regenerate file itu.
- herdr: `~/.config/herdr` juga berisi runtime state (plugin, log, sesi, `.env`), jadi `link.sh` hanya me-link file yang ditrack (`config.toml` dan `settings.json`/`allowlist.txt` resurrect), bukan direktorinya. Di mesin baru, jalankan `herdr plugin install` sesuai kebutuhan dan taruh `.env` discord manual.
- `config/btop/themes/current.theme` adalah symlink lokal ke tema Omarchy aktif dan di-ignore.
