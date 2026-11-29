# termux-launcher

Launch and manage Android apps or open local files directly from Termux using fuzzy matching.

## Scripts

- **`termux_launcher` (alias: `launch`)**: Query, fuzzy-select, launch, soft-stop, or force-close installed Android apps.
- **`termux_opener` (alias: `openfile`)**: Fuzzy-find local files and open them in Android apps via `termux-open` or a selected package.

## Requirements

- **Termux** (`am`, `pm`, `cmd`)
- **`fzf`**: Fuzzy selection (`pkg install fzf`)
- **`aapt`**: App label extraction for cache generation (`pkg install aapt`)
- **`termux-tools`**: Provides `termux-open` for default file opening
- **`file`** *(optional)*: Fallback MIME type detection for unrecognized file extensions
- **Root (`su`) or active ADB session** *(optional)*: Required only for force-closing apps (`-k`)
- **`make`** *(optional)*: For automated installation (`pkg install make`)

## Installation

### Using Make

Install both scripts to `~/.local/bin` (ensure `~/.local/bin` is in your `$PATH`):

```sh
make install
```

You can also specify a custom prefix or remove the scripts and cache:

```sh
make install PREFIX=\$PREFIX  # Install directly to Termux's \$PREFIX/bin
make uninstall                # Remove installed scripts
make clean-cache              # Remove ~/.config/termux-launcher
```

### Shell Integration (Recommended)

Both scripts detect whether they are executed directly or sourced. Sourcing them in your `~/.bashrc` or `~/.zshrc` loads `termux_launcher` and `termux_opener` into your shell session and enables the `launch` and `openfile` aliases (as well as `launch -f`):

```sh
# Add to ~/.bashrc or ~/.zshrc
source ~/.local/bin/termux_launcher
source ~/.local/bin/termux_opener
```

> **Note:** If you run the scripts directly as standalone executables instead of sourcing them, use `termux_launcher` and `termux_opener` rather than the `launch` and `openfile` aliases, and make sure both are in your `$PATH` so `termux_launcher -f` can find `termux_opener`.

## Usage

### `termux_launcher` / `launch`

```sh
launch [OPTION] [PATTERN]
```

| Option | Description |
| :--- | :--- |
| `-u` | Build or update the app cache (`~/.config/termux-launcher/cache`) |
| `-c` | Check and remove malformed entries from the cache |
| `-s` | Soft-stop background app processes (`am kill`) |
| `-k` | Force-close an app (`am force-stop`, requires root or ADB) |
| `-f` | Forward arguments directly to `termux_opener` |
| `-h` | Show help message |

**Examples:**
```sh
launch              # Open interactive fzf app picker
launch firefox      # Auto-launch if single match, or filter fzf list
launch -u           # Refresh installed app list and show diff
launch -k chrome    # Force-stop Chrome
launch -f notes.md  # Open file via termux_opener
```

### `termux_opener` / `openfile`

Searches up to 4 directory levels deep from the current working directory if an exact file path is not provided.

```sh
openfile [OPTION] [PATTERN]
```

| Option | Description |
| :--- | :--- |
| `-a` | Pick a target Android app from the `termux_launcher` cache |
| `-c` | Force the Android system chooser dialog |
| `-h` | Show help message |

**Examples:**
```sh
openfile                # Fuzzy-find a file and open with default handler
openfile report.pdf     # Open exact file or fuzzy-match "report.pdf"
openfile -c image.png   # Open with Android "Open with" chooser
openfile -a song.mp3    # Pick a specific Android app to open the file
```
