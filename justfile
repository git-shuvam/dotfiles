set quiet
set ignore-comments

alias s := sync
alias x := unsync
alias c := commit

_root:
    just -ul

# Clean up dotfiles
[private]
cleanup:
    #!/usr/bin/env bash
    echo 'Cleaning generated dotfiles artifacts...'
    for path in \
        ".cache/nvim" \
        ".cache/zsh" \
        ".config/coc" \
        ".history" \
        ".local/share/nvim" \
        ".local/share/vim" \
        ".local/share/zsh/" \
        ".local/state/zsh/" \
        ".netrwhist" \
        ".vim" \
        ".viminfo" \
        ".zcompcache" \
        ".zsh_sessions"; do
        _path="$HOME/$path"
        if [ -e "$_path" ]; then
            rm -rf "$_path" && echo "🗑️ $_path"
        fi
    done

stow *opt:
    stow {{opt}}

# Install and uninstall dotfiles using GNU Stow
sync: ( stow '-R home' )


# Uninstall dotfiles using GNU Stow
unsync: ( stow '-D home' ) cleanup


# Commit changes to git
commit:
    git add -A
    git commit -m "✨ Commit-$(( $(git rev-list --count HEAD 2>/dev/null || echo 0) + 1 ))"
    git push
