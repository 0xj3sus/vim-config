
#!/usr/bin/env bash

set -e

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
SOURCE="$REPO_DIR/.vimrc"
TARGET="$HOME/.vimrc"

# Check configuration
if [ ! -f "$SOURCE" ]; then
    echo "Error: .vimrc not found."
    exit 1
fi

# Check existing installation
if [ -L "$TARGET" ] && [ "$(readlink "$TARGET")" = "$SOURCE" ]; then
    echo "Vim configuration already installed."
    exit 0
fi

# Backup existing configuration
BACKUP_DIR=""

if [ -e "$TARGET" ] || [ -L "$TARGET" ]; then
    BACKUP_DIR="$(mktemp -d "$HOME/.vim-backup.XXXXXXXX")"
    mv -- "$TARGET" "$BACKUP_DIR/.vimrc"
    echo "Backup saved: $BACKUP_DIR"
fi

# Create symbolic link
if ! ln -s -- "$SOURCE" "$TARGET"; then
    if [ -n "$BACKUP_DIR" ]; then
        mv -- "$BACKUP_DIR/.vimrc" "$TARGET"
    fi
    echo "Installation failed."
    exit 1
fi

# Check dependencies
if ! command -v xclip >/dev/null 2>&1; then
    echo "Warning: xclip is not installed."
fi

echo "Vim configuration installed successfully."

