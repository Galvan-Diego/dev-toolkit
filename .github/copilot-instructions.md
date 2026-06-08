# Dotfiles Project Instructions

## Project Goal

This repository contains personal shell utilities, aliases, helper functions, and environment configuration used across multiple Linux machines.

The repository must prioritize:

* Portability
* Readability
* Maintainability
* Compatibility across Bash and Zsh

The goal is to allow quick setup on a new machine by cloning the repository and running a simple installation script.

---

## Supported Shells

All shell scripts must be compatible with:

* Bash
* Zsh

Avoid shell-specific features unless absolutely necessary.

Do not use:

* zstyle
* compinit
* autoload
* Bash-only array syntax when a POSIX-compatible alternative exists

When compatibility is uncertain, prefer portable shell syntax.

---

## Project Structure

Expected structure:

dotfiles/
├── README.md
├── install.sh
├── shell/
│   ├── common.sh
│   ├── docker.sh
│   ├── git.sh
│   ├── linux.sh
│   └── postgres.sh
└── docs/

Each file should group commands by domain.

Examples:

* docker.sh → Docker aliases and functions
* git.sh → Git aliases and functions
* postgres.sh → PostgreSQL helpers
* linux.sh → Linux utilities
* common.sh → Generic shell helpers

---

## Coding Standards

### Functions

Prefer functions over aliases when:

* Parameters are required
* Conditional logic exists
* Output formatting is needed

Example:

dps() {
...
}

### Aliases

Use aliases only for simple command shortcuts.

Example:

alias gs='git status'

### Naming

Use short but meaningful names.

Examples:

dps
dlogs
dex
pglogs
gs
gco

Avoid cryptic names.

---

## Documentation

Every function should contain a short comment explaining:

* Purpose
* Parameters
* Example usage

Example:

# Show running Docker containers with a readable table.
#
# Usage:
#   dps           Show Name, Status and Ports
#   dps -i        Show Container ID, Name, Status and Ports
#   dps -m        Show Image, Name, Status and Ports
#   dps --help    Show this help message

---

## Installation

The repository provides an install.sh script that:

* Detects ~/.bashrc and ~/.zshrc independently
* Writes a single managed block into each config file found:

```
# >>> dotfiles >>>
[ -f "/path/to/shell/common.sh" ] && . "/path/to/shell/common.sh"
...
# <<< dotfiles <<<
```

* Auto-discovers every *.sh file in shell/ via glob — no edits to install.sh needed when adding new helpers
* Replaces the block on re-runs instead of appending, so duplicates are impossible
* Is safe to run multiple times (idempotent)

Known limitation: install.sh uses `sed -i` (GNU sed). This is Linux-only.
On macOS, `sed -i ''` is required. macOS support is a future TODO.

---

## Design Philosophy

Commands should optimize common developer workflows.

Prefer:

* Reduced typing
* Cleaner output
* Human-readable formatting

Focus on commands that are useful daily for:

* Docker
* Git
* PostgreSQL
* Linux administration
* Development workflows

Avoid adding commands that provide little value over the original command.

Every helper should save time or improve readability.
