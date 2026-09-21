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
    bash ./.bin/cleanup

stow *opt:
    stow {{opt}}

# Install and uninstall dotfiles using GNU Stow
sync: ( stow '-R runtimes tools editors' )


# Uninstall dotfiles using GNU Stow
unsync: ( stow '-D runtimes tools editors' )
    just cleanup


# Commit changes to git
commit:
    git add -A
    git commit -m "✨ Commit-$(( $(git rev-list --count HEAD 2>/dev/null || echo 0) + 1 ))"
    git push
