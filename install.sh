#!/usr/bin/env bash
# install.sh - Install dotfiles shell helpers into .bashrc and/or .zshrc.
#
# Usage:
#   bash install.sh
#
# Safe to run multiple times. Any existing dotfiles block is replaced cleanly.
#
# Adds a managed block to each detected shell config file:
#
#   # >>> dotfiles >>>
#   [ -f "/path/to/shell/common.sh" ] && . "/path/to/shell/common.sh"
#   ...
#   # <<< dotfiles <<<
#
# New .sh files added to shell/ are picked up automatically on the next run.

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
SHELL_DIR="$DOTFILES_DIR/shell"

# Markers that wrap the managed block inside shell config files.
BLOCK_START="# >>> dotfiles >>>"
BLOCK_END="# <<< dotfiles <<<"

# ---- Validation --------------------------------------------------------------

# Confirm the shell/ directory exists and contains at least one .sh file.
validate() {
    if [ ! -d "$SHELL_DIR" ]; then
        echo "Error: shell/ directory not found: $SHELL_DIR" >&2
        exit 1
    fi

    local found=0
    for f in "$SHELL_DIR"/*.sh; do
        [ -f "$f" ] && found=1 && break
    done

    if [ "$found" -eq 0 ]; then
        echo "Error: no .sh files found in $SHELL_DIR" >&2
        exit 1
    fi
}

# ---- Block management --------------------------------------------------------

# Print the complete dotfiles source block.
# Automatically includes every .sh file found in shell/, in glob order.
build_block() {
    echo "$BLOCK_START"
    for f in "$SHELL_DIR"/*.sh; do
        [ -f "$f" ] || continue
        echo "[ -f \"$f\" ] && . \"$f\""
    done
    echo "$BLOCK_END"
}

# Remove any existing dotfiles block from a config file.
# Uses sed to delete all lines between and including the block markers.
remove_block() {
    sed -i "/^# >>> dotfiles >>>/,/^# <<< dotfiles <<</d" "$1"
}

# Return 0 if a dotfiles block already exists in the given config file.
block_exists() {
    grep -qF "$BLOCK_START" "$1" 2>/dev/null
}

# ---- Installation ------------------------------------------------------------

# Write or replace the dotfiles block in a single config file.
install_for_config() {
    local config_file="$1"

    # Remove existing block to prevent duplicates, then re-append.
    remove_block "$config_file"

    # Blank line separator before the block for readability.
    printf '\n' >> "$config_file"
    build_block >> "$config_file"
}

# ---- Main --------------------------------------------------------------------

echo "dotfiles installer"
echo "=================="
echo ""

validate

installed=0
updated=0
skipped=0

echo "Configuring shell files:"
echo ""

for config_file in "$HOME/.bashrc" "$HOME/.zshrc"; do
    if [ ! -f "$config_file" ]; then
        echo "  [skipped]   $config_file — not found"
        skipped=$((skipped + 1))
        continue
    fi

    if block_exists "$config_file"; then
        label="updated"
        updated=$((updated + 1))
    else
        label="installed"
        installed=$((installed + 1))
    fi

    install_for_config "$config_file"
    echo "  [$label]  $config_file"
done

# ---- Summary -----------------------------------------------------------------

echo ""
echo "Shell helpers:"
echo ""
for f in "$SHELL_DIR"/*.sh; do
    [ -f "$f" ] && echo "  $f"
done

echo ""
echo "Results: $installed installed, $updated updated, $skipped skipped."
echo ""
echo "Reload your shell to apply changes:"
echo "  source ~/.bashrc   # Bash"
echo "  source ~/.zshrc    # Zsh"
