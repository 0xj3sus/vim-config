# Vim Config

My personal, lightweight and portable Vim configuration.

## Features

- Move lines using keyboard shortcuts.
- System clipboard integration.
- Automatic configuration backup.
- Symbolic link-based installation.
- Safe uninstallation and rollback.
- No Vim plugins required.
- No sudo required for installation.

## Requirements

- Linux
- Vim
- Git
- Bash
- GNU coreutils
- xclip (for clipboard integration)

## Installation

```bash
git clone https://github.com/0xj3sus/vim-config.git
cd vim-config
bash install.sh
```

## Keyboard Shortcuts

| Shortcut | Mode | Action |
|----------|------|--------|
| Alt + Up | Normal | Move line up |
| Alt + Down | Normal | Move line down |
| Alt + Up | Visual | Move selected lines up |
| Alt + Down | Visual | Move selected lines down |
| Leader + a | Normal | Copy entire file |
| Leader + y | Visual | Copy selected text |
| Leader + p | Normal | Paste below current line |

The default Leader key is `\`.

## Update

```bash
cd ~/vim-config
git pull
```

Changes are applied the next time Vim starts.

## Backup

The installer automatically backs up an existing
.vimrc file inside:

    ~/.vim-backup.XXXXXXXX/

The backup location is printed during installation.

## Uninstallation

Restore a previous configuration:

```bash
bash uninstall.sh ~/.vim-backup.XXXXXXXX
```

Replace XXXXXXXX with your actual backup directory.

Remove the symbolic link without restoring a backup:

```bash
bash uninstall.sh --remove
```

## Compatibility

- Ubuntu with Vim 8.2: installation and rollback tested.
- Fedora: not yet tested.

Clipboard integration requires xclip and a working
X11 or XWayland environment.

## Author

[0xj3sus](https://github.com/0xj3sus)
