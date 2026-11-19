# Worktree Manager Functions
# Add these to your ~/.bashrc or ~/.zshrc

# Navigate to project and create worktree
mkwt() {
    if [ $# -lt 1 ]; then
        echo "Usage: mkwt <branch-name> [remote-branch]"
        echo "Example: mkwt feature/new-auth origin/main"
        return 1
    fi
    
    BRANCH_NAME="$1"
    REMOTE_BRANCH="${2:-$1}"
    
    # Find git repository
    GIT_DIR=$(git rev-parse --git-dir 2>/dev/null)
    if [ -z "$GIT_DIR" ]; then
        echo "❌ Not in a git repository"
        return 1
    fi
    
    REPO_ROOT=$(git rev-parse --show-toplevel)
    WORKTREE_DIR="$REPO_ROOT/worktrees/$BRANCH_NAME"
    
    echo "🌳 Creating worktree: $BRANCH_NAME"
    echo "📁 Repository: $REPO_ROOT"
    echo "🎯 Target: $WORKTREE_DIR"
    
    # Create worktree
    mkdir -p "$WORKTREE_DIR"
    git worktree add "$WORKTREE_DIR" "$REMOTE_BRANCH"
    
    echo "✅ Worktree ready at: $WORKTREE_DIR"
    echo "🚀 cd $WORKTREE_DIR to start working"
}

# List all worktrees
lstwt() {
    git worktree list 2>/dev/null || echo "❌ No worktrees found"
}

# Remove worktree
rmwt() {
    if [ $# -lt 1 ]; then
        echo "Usage: rmwt <branch-name-or-path>"
        echo "Example: rmwt feature/new-auth  OR  rmwt /path/to/worktree"
        return 1
    fi
    
    git worktree remove "$1" && echo "✅ Worktree removed: $1"
}

# Quick switch to worktree
gowt() {
    if [ $# -lt 1 ]; then
        echo "Usage: gowt <branch-name>"
        echo "Example: gowt feature/new-auth"
        return 1
    fi
    
    BRANCH_NAME="$1"
    REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null)
    
    if [ -z "$REPO_ROOT" ]; then
        echo "❌ Not in a git repository"
        return 1
    fi
    
    WORKTREE_DIR="$REPO_ROOT/worktrees/$BRANCH_NAME"
    
    if [ -d "$WORKTREE_DIR" ]; then
        cd "$WORKTREE_DIR"
        echo "🎯 Switched to: $WORKTREE_DIR"
    else
        echo "❌ Worktree not found: $WORKTREE_DIR"
        echo "💡 Use mkwt $BRANCH_NAME to create it first"
    fi
}