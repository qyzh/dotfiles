# .env Files in Worktree Management

## Apa itu .env files?
`.env` files digunakan untuk menyimpan environment variables sensitif seperti API keys, database credentials, dan konfigurasi development yang tidak boleh masuk ke version control.

## Worktree dan .env Files

### ⚠️ Penting: .env TIDAK Auto-Copied
**Worktree tidak secara otomatis menyalin .env files** antara branch atau worktree. Setiap worktree harus memiliki konfigurasi .env sendiri.

### Mengapa .env Tidak Auto-Copied?
1. **Keamanan**: API keys dan credentials berbeda per environment
2. **Isolasi**: Development, staging, production membutuhkan config berbeda
3. **Privacy**: Credentials tidak boleh terlihat di worktree lain

## Solusi untuk Worktree

### 1. Template Approach (Recommended)
```bash
# Buat .env.template di root proyek
cat > .env.template << 'EOF'
# Database
DB_HOST=localhost
DB_PORT=5432
DB_USER=dev_user
DB_PASSWORD=dev_password

# API Keys
API_KEY=your_api_key_here
API_SECRET=your_api_secret_here

# Development
NODE_ENV=development
DEBUG=true
EOF

# Di setiap worktree, copy dari template
cp .env.template .env
```

### 2. Environment-Specific .env Files
```bash
# .env.development
# .env.staging  
# .env.production

# Di worktree masing-masing:
# Development worktree: cp .env.development .env
# Staging worktree: cp .env.staging .env
```

### 3. Script Setup .env Otomatis
```bash
#!/bin/bash
# setup-env.sh

ENV_FILE="$1"
WORKTREE_DIR="$2"

if [ -f "$ENV_FILE" ]; then
    cp "$ENV_FILE" "$WORKTREE_DIR/.env"
    echo "✅ .env copied to $WORKTREE_DIR"
else
    echo "❌ .env file not found: $ENV_FILE"
fi
```

### 4. Git Ignore untuk .env
```bash
# .gitignore
.env
.env.local
.env.*.local
```

## Integrasi dengan Worktree Manager

### Update worktree-manager.sh
```bash
# Tambahkan fungsi setup .env
setup_env_file() {
    local worktree_dir="$1"
    local env_template="$REPO_ROOT/.env.template"
    
    if [ -f "$env_template" ]; then
        cp "$env_template" "$worktree_dir/.env"
        echo "📝 .env template copied to worktree"
    else
        echo "⚠️  No .env template found, create manually"
    fi
}

# Di worktree-manager.sh, setelah create worktree:
setup_env_file "$WORKTREE_DIR"
```

### Contoh Penggunaan
```bash
# 1. Buat template di proyek utama
echo "API_KEY=dev_key" > .env.template

# 2. Gunakan worktree manager
mkwt feature/new-auth origin/main

# 3. .env otomatis ter-copy ke worktree
# cd worktrees/feature/new-auth
# .env sudah ada dengan template values
```

## Best Practices

### 1. Gunakan .env.template
- Simpan di version control
- Berisi placeholder values
- Dokumentasikan variables yang dibutuhkan

### 2. .env TIDAK masuk version control
- Tambah ke .gitignore
- Generate per worktree/environment

### 3. Dokumentasikan Setup
```markdown
## Environment Setup

1. Copy .env.template to .env
2. Update dengan nilai sesuai environment
3. Jangan commit .env ke repository
```

### 4. Script Setup untuk Team
```bash
#!/bin/bash
# setup-dev-env.sh

echo "Setting up development environment..."
cp .env.template .env
echo "Update .env with your local credentials"
```

## Troubleshooting

### Error: .env not found
```bash
# Cek apakah .env ada
ls -la .env

# Jika tidak ada, buat dari template
cp .env.template .env 2>/dev/null || echo "Create .env manually"
```

### Credential Leakage
- Jangan commit .env ke repository
- Gunakan .gitignore yang tepat
- Audit history untuk .env commits

### Multi-Environment Setup
```bash
# Development
cp .env.development .env

# Staging  
cp .env.staging .env

# Production
cp .env.production .env
```

## Kesimpulan
Worktree tidak perlu "memiliki" .env secara otomatis karena keamanan dan isolasi. Pendekatan terbaik adalah:
1. Gunakan .env.template di version control
2. Generate .env per worktree secara manual atau via script
3. Pastikan .env di-ignore di .gitignore