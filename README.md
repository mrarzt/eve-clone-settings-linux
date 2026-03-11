# Clone EVE Settings

Copy EVE Online UI settings from one character to all others on Linux (Steam/Proton).

## Requirements

- EVE Online installed via Steam on Linux
- Bash

## Usage

```bash
chmod +x eve-clone-settings-linux.sh
./eve-clone-settings-linux.sh
```

1. The script auto-detects your EVE settings directory
2. It lists all found character IDs with links to [evewho.com](https://evewho.com) so you can identify them
3. Enter the Character ID of the character whose UI you want to copy
4. Confirm — done

> ⚠️ **Close EVE Online before running the script.**

## How it works

EVE stores per-character UI settings in `core_char_<ID>.dat` files. The script copies the master character's file to all other character files, effectively syncing the UI layout across all your alts.

A timestamped backup of your settings folder is created automatically before any changes are made.

## Restore from backup

If something goes wrong:

```bash
rm -rf "<settings_dir>"
mv "<settings_dir>_backup_YYYYMMDD_HHMMSS" "<settings_dir>"
```

The backup path is printed at the end of each run.
