#!/bin/bash

# Load the worktree functions (mkwt, lstwt, rmwt, gowt) and their completion.
# Add this line to your ~/.bashrc:
# source /path/to/dotfiles/scripts/auto-load-worktree.sh

_wt_dir="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
if [ -f "$_wt_dir/worktree-functions.sh" ]; then
    source "$_wt_dir/worktree-functions.sh"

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
else
    echo "❌ Worktree functions not found at: $_wt_dir/worktree-functions.sh"
fi
unset _wt_dir
