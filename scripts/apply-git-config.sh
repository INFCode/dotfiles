#!/bin/sh
# Apply the dotdrop-managed git configuration.
#
# Usage: apply-git-config.sh <editor> <username> <email>
#
# - If ~/.gitconfig does not exist, render it directly from templates/gitconfig.
# - If it exists, merge the managed keys with `git config --global`, preserving
#   local aliases, [url] insteadOf rewrites and any other settings.
# - If it exists but git is not installed, warn and skip the sync.

set -eu

editor=${1-}
username=${2-}
email=${3-}

if [ -z "$editor" ] || [ -z "$username" ] || [ -z "$email" ]; then
    echo "error: usage: $0 <editor> <username> <email>" >&2
    exit 2
fi

cfg="${HOME:?}/.gitconfig"
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
template="$script_dir/../templates/gitconfig"

escape_sed() {
    printf '%s' "$1" | sed -e 's/[\\|&]/\\&/g'
}

write_from_template() {
    if [ ! -f "$template" ]; then
        echo "error: gitconfig template not found: $template" >&2
        exit 1
    fi
    tmp=$(mktemp "${cfg}.XXXXXX")
    trap 'rm -f "$tmp"' 0
    sed \
        -e "s|@EDITOR@|$(escape_sed "$editor")|g" \
        -e "s|@USERNAME@|$(escape_sed "$username")|g" \
        -e "s|@EMAIL@|$(escape_sed "$email")|g" \
        "$template" >"$tmp"
    chmod 644 "$tmp"
    mv "$tmp" "$cfg"
    trap - 0
}

if [ ! -e "$cfg" ]; then
    write_from_template
    exit 0
fi

if ! command -v git >/dev/null 2>&1; then
    echo "warning: git is not installed; skipping git config sync. Install git and retry." >&2
    exit 0
fi

git config --global --replace-all alias.st status
git config --global --replace-all alias.co checkout
git config --global --replace-all alias.pushfl "push --force-with-lease"
git config --global --replace-all alias.cmt "commit -m"
git config --global --replace-all alias.cmtamne "commit --amend --no-edit"
git config --global --replace-all core.editor "$editor"
git config --global --replace-all pull.ff only
git config --global --replace-all push.autoSetupRemote true
git config --global --replace-all user.name "$username"
git config --global --replace-all user.email "$email"
