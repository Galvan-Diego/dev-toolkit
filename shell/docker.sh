# Docker helper functions.
# Compatible with Bash and Zsh.
#
# Usage: source this file from your .bashrc or .zshrc,
# or let install.sh add it automatically.

# Show running Docker containers with a readable table.
#
# Options are parsed first to select the format string,
# then a single docker ps call is made at the end.
#
# Usage:
#   dps           Show Name, Status and Ports
#   dps -i        Show Container ID, Name, Status and Ports
#   dps --id      Show Container ID, Name, Status and Ports
#   dps -m        Show Image, Name, Status and Ports
#   dps --img     Show Image, Name, Status and Ports
#   dps -h        Show this help message
#   dps --help    Show this help message
dps() {
    local format

    case "$1" in
        -h|--help)
            echo "Usage: dps [OPTION]"
            echo ""
            echo "Show running Docker containers."
            echo ""
            echo "Options:"
            echo "  (none)       Show Name, Status and Ports"
            echo "  -i, --id     Show Container ID, Name, Status and Ports"
            echo "  -m, --img    Show Image, Name, Status and Ports"
            echo "  -h, --help   Show this help message"
            return 0
            ;;
        -i|--id)
            format="table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}"
            ;;
        -m|--img)
            format="table {{.Image}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}"
            ;;
        "")
            format="table {{.Names}}\t{{.Status}}\t{{.Ports}}"
            ;;
        *)
            echo "dps: unknown option '$1'" >&2
            echo "Run 'dps --help' for usage." >&2
            return 1
            ;;
    esac

    docker ps --format "$format"
}
