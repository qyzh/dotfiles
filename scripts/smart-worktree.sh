#!/bin/bash

# Smart Worktree Creator with Tool Integration
# Automatically detects available tools and creates worktree with proper setup

set -e

TOOL=""
BRANCH_NAME=""
REMOTE_BRANCH=""

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --claude-code)
            TOOL="claude-code"
            shift
            ;;
        --opencode)
            TOOL="opencode"
            shift
            ;;
        --codex)
            TOOL="codex"
            shift
            ;;
        -h|--help)
            echo "Usage: $0 [options] <branch-name> [remote-branch]"
            echo ""
            echo "Options:"
            echo "  --claude-code    Setup worktree for Claude Code"
            echo "  --opencode       Setup worktree for OpenCode"
            echo "  --codex          Setup worktree for Codex"
            echo "  -h, --help       Show this help message"
            echo ""
            echo "Examples:"
            echo "  $0 --claude-code feature/new-auth"
            echo "  $0 --opencode bugfix/login-issue origin/main"
            exit 0
            ;;
        *)
            if [ -z "$BRANCH_NAME" ]; then
                BRANCH_NAME="$1"
            elif [ -z "$REMOTE_BRANCH" ]; then
                REMOTE_BRANCH="$1"
            else
                echo "❌ Unknown argument: $1"
                exit 1
            fi
            shift
            ;;
    esac
done

if [ -z "$BRANCH_NAME" ]; then
    echo "❌ Branch name is required"
    echo "Usage: $0 [options] <branch-name> [remote-branch]"
    exit 1
fi

# Get repository info
REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null)
if [ -z "$REPO_ROOT" ]; then
    echo "❌ Not in a git repository"
    exit 1
fi

WORKTREE_DIR="$REPO_ROOT/worktrees/$BRANCH_NAME"

echo "🌳 Creating smart worktree: $BRANCH_NAME"
echo "📁 Repository: $REPO_ROOT"
echo "🎯 Target: $WORKTREE_DIR"
echo "🔧 Tool: ${TOOL:-none}"

# Create worktree
mkdir -p "$WORKTREE_DIR"
git worktree add "$WORKTREE_DIR" "${REMOTE_BRANCH:-$BRANCH_NAME}"

# Setup tool-specific configurations
case "$TOOL" in
    "claude-code")
        echo "🤖 Setting up Claude Code environment..."
        if command -v claude-code >/dev/null 2>&1; then
            # Create .claude-code config if needed
            cat > "$WORKTREE_DIR/.claude-code-config.json" << EOF
{
  "projectRoot": "$REPO_ROOT",
  "worktreePath": "$WORKTREE_DIR",
  "branch": "$BRANCH_NAME"
}
EOF
            echo "✅ Claude Code config created"
        fi
        ;;
    "opencode")
        echo "🔧 Setting up OpenCode environment..."
        if command -v opencode >/dev/null 2>&1; then
            # Create .opencode config
            cat > "$WORKTREE_DIR/.opencode-config.json" << EOF
{
  "workspace": "$WORKTREE_DIR",
  "mainRepo": "$REPO_ROOT",
  "branch": "$BRANCH_NAME"
}
EOF
            echo "✅ OpenCode config created"
        fi
        ;;
    "codex")
        echo "📝 Setting up Codex environment..."
        if command -v codex >/dev/null 2>&1; then
            # Create .codex config
            cat > "$WORKTREE_DIR/.codex-config.json" << EOF
{
  "project_path": "$WORKTREE_DIR",
  "repository_path": "$REPO_ROOT",
  "current_branch": "$BRANCH_NAME"
}
EOF
            echo "✅ Codex config created"
        fi
        ;;
esac

echo "✅ Worktree created successfully!"
echo "📂 Directory: $WORKTREE_DIR"
echo "🔗 Branch: ${REMOTE_BRANCH:-$BRANCH_NAME}"
echo ""
echo "🚀 You can now work in: $WORKTREE_DIR"
echo "💡 To switch to this worktree: cd $WORKTREE_DIR"
if [ -n "$TOOL" ]; then
    echo "🔧 Tool configured: $TOOL"
fi