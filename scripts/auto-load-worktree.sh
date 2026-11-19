#!/bin/bash

# Auto-load Worktree Functions
# Add this line to your ~/.bashrc or ~/.zshrc:
# source ~/Work/git/dotfiles/scripts/auto-load-worktree.sh

# Check if we're in a git repository
if git rev-parse --git-dir >/dev/null 2>&1; then
    # Source worktree functions
    if [ -f "$HOME/Work/git/dotfiles/scripts/worktree-functions.sh" ]; then
        source "$HOME/Work/git/dotfiles/scripts/worktree-functions.sh"
        
        # Auto-complete for worktree functions
        _worktree_completion() {
            local cur prev words cword
            _get_comp_words_by_ref -n : cur prev words cword
            
            case $prev in
                mkwt|rmwt|gowt)
                    # Get available worktrees
                    local worktrees
                    if worktrees=$(git worktree list 2>/dev/null | awk '{print $1}' | xargs -n 1 basename); then
                        COMPREPLY=($(compgen -W "$worktrees" -- "$cur"))
                    else
                        COMPREPLY=()
                    fi
                    return 0
                    ;;
                *)
                    ;;
            esac
            
            # Complete branch names
            if [[ ${words[1]} == mkwt ]] && [[ $cword -eq 2 ]]; then
                local branches
                if branches=$(git branch -r | sed 's/origin\///' | grep -v HEAD); then
                    COMPREPLY=($(compgen -W "$branches" -- "$cur"))
                fi
            fi
        }
        
        # Register completion
        complete -F _worktree_completion mkwt lstwt rmwt gowt
        
        echo "✅ Worktree functions loaded successfully!"
        echo "Available commands: mkwt, lstwt, rmwt, gowt"
    else
        echo "❌ Worktree functions not found at: $HOME/Work/git/dotfiles/scripts/worktree-functions.sh"
    fi
else
    echo "ℹ️  Not in a git repository - functions will be available when you enter one"
fi