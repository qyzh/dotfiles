# Worktree Manager Documentation

## Overview
Worktree Manager adalah sistem untuk mengelola git worktree yang selalu menempatkan setiap worktree di dalam direktori proyek itu sendiri.

## Struktur Direktori
```
proyek/
├── .git/
├── src/
├── worktrees/
│   ├── feature-branch-1/
│   ├── feature-branch-2/
│   └── bugfix-issue-3/
```

## Cara Penggunaan

### 1. Fungsi Bash (di ~/.bashrc atau ~/.zshrc)

Tambahkan baris ini ke ~/.bashrc atau ~/.zshrc:
```bash
source ~/Work/git/dotfiles/scripts/worktree-functions.sh
```

Kemudian reload shell atau jalankan:
```bash
source ~/.bashrc
```

#### Fungsi Tersedia:
- `mkwt <branch-name> [remote-branch]` - Buat worktree baru
- `lstwt` - List semua worktree
- `rmwt <branch-name-or-path>` - Hapus worktree
- `gowt <branch-name>` - Switch ke worktree

#### Contoh:
```bash
# Buat worktree untuk feature baru
mkwt feature/new-auth origin/main

# List semua worktree
lstwt

# Switch ke worktree
gowt feature/new-auth

# Hapus worktree
rmwt feature/new-auth
```

### 2. Skrip Lengkap

#### worktree-manager.sh
```bash
./worktree-manager.sh <branch-name> [remote-branch]
```

#### smart-worktree.sh (dengan tool integration)
```bash
# Dengan Claude Code
./smart-worktree.sh --claude-code feature/new-auth

# Dengan OpenCode
./smart-worktree.sh --opencode bugfix/login-issue origin/main

# Dengan Codex
./smart-worktree.sh --codex feature/api-integration

# Tanpa tool spesifik
./smart-worktree.sh feature/simple-change
```

## Keuntungan

1. **Organisasi**: Semua worktree berada di dalam direktori proyek
2. **Isolasi**: Setiap branch memiliki direktori terpisah
3. **Tool Integration**: Otomatis setup konfigurasi untuk Claude Code, OpenCode, Codex
4. **Portability**: Bisa digunakan dari mana saja di dalam proyek

## Tips

1. Gunakan `gowt <branch>` untuk cepat switch antar worktree
2. Gunakan `lstwt` untuk melihat semua worktree yang tersedia
3. Worktree akan otomatis dibuat di `proyek/worktrees/<branch-name>/`
4. Setelah buat worktree, `cd` ke direktori tersebut untuk mulai bekerja

## Integrasi dengan Tools

### Claude Code
- Membuat `.claude-code-config.json` dengan path yang benar
- Mengatur project root dan worktree path

### OpenCode  
- Membuat `.opencode-config.json` dengan workspace configuration
- Menyinkronkan dengan repository utama

### Codex
- Membuat `.codex-config.json` dengan path proyek dan repository
- Mengatur current branch yang benar

## Troubleshooting

### Jika worktree sudah ada:
```bash
# Hapus worktree lama
rmwt <branch-name>

# Buat ulang
mkwt <branch-name>
```

### Jika tidak di dalam git repository:
```bash
# Pastikan di dalam direktori proyek
cd /path/to/your/project
```

### Permission denied:
```bash
# Berikan permission executable
chmod +x ~/Work/git/dotfiles/scripts/*.sh
```