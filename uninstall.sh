#!/usr/bin/env bash

set -e

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
SOURCE="$REPO_DIR/.vimrc"
TARGET="$HOME/.vimrc"

if [ ! -L "$TARGET" ] || [ "$(readlink "$TARGET")" != "$SOURCE" ]; then
    echo "Error: Configuration is not managed by this repository."
    exit 1
fi

if [ "$#" -ne 1 ]; then
    echo "Usage: bash uninstall.sh <backup_directory>"
    echo "       bash uninstall.sh --remove"
    exit 1
fi

if [ "$1" = "--remove" ]; then
    unlink "$TARGET"
    echo "Vim configuration removed."
    exit 0
fi

BACKUP="$1/.vimrc"

if [ ! -f "$BACKUP" ] && [ ! -L "$BACKUP" ]; then
    echo "Error: Backup not found."
    exit 1
fi

TEMP_DIR="$(mktemp -d "$HOME/.vim-restore.XXXXXXXX")"

trap 'rm -f -- "$TEMP_DIR/.vimrc"; rmdir -- "$TEMP_DIR"' EXIT

cp -a -- "$BACKUP" "$TEMP_DIR/.vimrc"
mv -T -- "$TEMP_DIR/.vimrc" "$TARGET"

echo "Original Vim configuration restored."
