#!/bin/bash

# Worktree Manager - Selalu menempatkan worktree di dalam direktori proyek
# Usage: ./worktree-manager.sh <branch-name> [remote-branch]

set -e

if [ $# -lt 1 ]; then
    echo "Usage: $0 <branch-name> [remote-branch]"
    echo "Example: $0 feature/new-auth origin/main"
    exit 1
fi

BRANCH_NAME="$1"
REMOTE_BRANCH="${2:-$BRANCH_NAME}"
REPO_ROOT="$(git rev-parse --show-toplevel)"
WORKTREE_DIR="$REPO_ROOT/worktrees/$BRANCH_NAME"

echo "🌳 Managing worktree for branch: $BRANCH_NAME"
echo "📁 Repository root: $REPO_ROOT"
echo "🎯 Worktree directory: $WORKTREE_DIR"

# Check if we're in a git repository
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "❌ Error: Not in a git repository"
    exit 1
fi

# Get current branch
CURRENT_BRANCH=$(git branch --show-current)
echo "📍 Current branch: $CURRENT_BRANCH"

# Create worktree directory if it doesn't exist
mkdir -p "$WORKTREE_DIR"

# Check if worktree already exists
if git worktree list | grep -q "$WORKTREE_DIR"; then
    echo "⚠️  Worktree already exists at: $WORKTREE_DIR"
    echo "🔗 Switching to existing worktree..."
    cd "$WORKTREE_DIR"
    exec bash
fi

# Create new worktree
echo "🌱 Creating new worktree..."
git worktree add "$WORKTREE_DIR" "$REMOTE_BRANCH"

# Setup .env file if template exists
if [ -f "$REPO_ROOT/.env.template" ]; then
    echo "📝 Setting up .env file..."
    cp "$REPO_ROOT/.env.template" "$WORKTREE_DIR/.env"
    echo "✅ .env template copied from: $REPO_ROOT/.env.template"
    echo "⚠️  Remember to update .env with your actual credentials"
elif [ -f "$REPO_ROOT/.env" ]; then
    echo "📝 Copying existing .env file..."
    cp "$REPO_ROOT/.env" "$WORKTREE_DIR/.env"
    echo "✅ .env copied from: $REPO_ROOT/.env"
else
    echo "ℹ️  No .env template found - create .env manually if needed"
fi

echo "✅ Worktree created successfully!"
echo "📂 Directory: $WORKTREE_DIR"
echo "🔗 Branch: $REMOTE_BRANCH"
echo ""
echo "🚀 You can now work in: $WORKTREE_DIR"
echo "💡 To switch to this worktree: cd $WORKTREE_DIR"
echo "🗑️  To remove worktree: git worktree remove $WORKTREE_DIR"
echo "🔧 Setup .env: Check .env file and update with your credentials"