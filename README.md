# dotfiles

Personal shell utilities, aliases, and helper functions for daily development workflows.
Compatible with **Bash** and **Zsh**.

---

## Requirements

- Bash or Zsh
- Docker (for `shell/docker.sh`)
- Git (for `shell/git.sh`)
- PostgreSQL client (for `shell/postgres.sh`)

---

## Installation

Clone the repository and run the install script:

```sh
git clone https://github.com/your-username/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

Then reload your shell:

```sh
source ~/.bashrc   # Bash
source ~/.zshrc    # Zsh
```

The install script is safe to run multiple times. On each run it replaces the
managed block cleanly — no duplicate entries are ever added.

---

## How helpers are loaded

`install.sh` writes a single managed block into `~/.bashrc` and/or `~/.zshrc`:

```sh
# >>> dotfiles >>>
[ -f "/home/user/dotfiles/shell/common.sh" ]   && . "/home/user/dotfiles/shell/common.sh"
[ -f "/home/user/dotfiles/shell/docker.sh" ]   && . "/home/user/dotfiles/shell/docker.sh"
[ -f "/home/user/dotfiles/shell/git.sh" ]      && . "/home/user/dotfiles/shell/git.sh"
[ -f "/home/user/dotfiles/shell/linux.sh" ]    && . "/home/user/dotfiles/shell/linux.sh"
[ -f "/home/user/dotfiles/shell/postgres.sh" ] && . "/home/user/dotfiles/shell/postgres.sh"
# <<< dotfiles <<<
```

The `[ -f "..." ]` guard means missing files are silently skipped — the shell
never errors on startup.

---

## Repository structure

```
dotfiles/
├── README.md
├── install.sh          Idempotent installer — detects Bash and Zsh automatically
├── shell/
│   ├── common.sh       Generic shell helpers
│   ├── docker.sh       Docker aliases and functions
│   ├── git.sh          Git aliases and functions
│   ├── linux.sh        Linux utilities
│   └── postgres.sh     PostgreSQL helpers
└── docs/
```

---

## How to add a new helper

1. Create a new file in `shell/`, e.g. `shell/aws.sh`.
2. Add your functions and aliases following the coding style below.
3. Re-run `bash install.sh` — the new file is picked up automatically.

No changes to `install.sh` are needed. It sources every `*.sh` file it finds
in `shell/` in alphabetical order.

---

## Coding style

**Functions** — use when parameters, logic, or formatted output are needed:

```sh
# Short description of what the function does.
# Usage:
#   myfunction
#   myfunction -flag
myfunction() {
    ...
}
```

**Aliases** — use only for simple one-liner shortcuts:

```sh
alias gs='git status'
```

---

## Helper reference

### docker.sh — `dps`

Show running Docker containers as a formatted table.

```sh
dps              # Name, Status, Ports
dps -i           # Container ID, Name, Status, Ports
dps --id         # same as -i
dps -m           # Image, Name, Status, Ports
dps --img        # same as -m
dps --help       # usage
```

Example output (`dps`):

```
NAMES            STATUS          PORTS
web              Up 3 hours      0.0.0.0:8080->8080/tcp
db               Up 3 hours      5432/tcp
```

### git.sh

Coming soon.

### postgres.sh

Coming soon.

### linux.sh

Coming soon.

### common.sh

Coming soon.

---

## Known limitations

### macOS compatibility (`install.sh`)

`install.sh` currently targets Linux only. The `sed -i` call in `remove_block`
uses GNU sed syntax, which differs on macOS:

| Platform | Required syntax |
|---|---|
| Linux (GNU sed) | `sed -i "..."` |
| macOS (BSD sed) | `sed -i '' "..."` |

Running `install.sh` on macOS will fail at the block-removal step.

> **TODO:** Update `remove_block` to detect the platform and use the correct
> `sed -i` variant. Not needed until macOS support is required.

---

## Design philosophy

Every helper should reduce typing or improve readability.
If a command provides little value over the original, it does not belong here.
