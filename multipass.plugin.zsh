# multipass.plugin.zsh - Multipass shell shortcuts
#
# A lightweight set of shell shortcuts for the multipass command.
# Can be sourced directly or loaded as a custom Zsh/Bash plugin.

if ! command -v multipass &>/dev/null; then
  return
fi

# Main wrapper function:
# - Show a list of shortcuts if passed just -h or --help.
# - Execute 'multipass' with arguments otherwise.
function mp() {
  if [[ $# -eq 1 && ( "$1" == "-h" || "$1" == "--help" ) ]]; then
    echo "Multipass Plugin Shortcuts:"
    echo "  mp [args...]        - Run multipass with the passed arguments."
    echo ""
    echo "  mpal [args...]      - Create an alias (multipass alias)"
    echo "  mpals [args...]     - List available aliases (multipass aliases)"
    echo "  mpau [args...]      - Authenticate client (multipass authenticate)"
    echo "  mpcl [args...]      - Clone an instance (multipass clone)"
    echo "  mpdel [args...]     - Delete instances and snapshots (multipass delete)"
    echo "  mpex [args...]      - Run a command on an instance (multipass exec)"
    echo "  mpf [args...]       - Display available images to create instances from (multipass find)"
    echo "  mpg [args...]       - Get a configuration setting (multipass get)"
    echo "  mpi [args...]       - Display information about instances or snapshots (multipass info)"
    echo "  mpl [args...]       - Create and start an Ubuntu instance (multipass launch)"
    echo "  mpls [args...]      - List all available instances or snapshots (multipass list)"
    echo "  mpmo [args...]      - Mount a local directory in the instance (multipass mount)"
    echo "  mpn [args...]       - List available network interfaces (multipass networks)"
    echo "  mppr [args...]      - Switch the current alias context (multipass prefer)"
    echo "  mppu [args...]      - Purge all deleted instances permanently (multipass purge)"
    echo "  mprec [args...]     - Recover deleted instances (multipass recover)"
    echo "  mpres [args...]     - Restart instances (multipass restart)"
    echo "  mprst [args...]     - Restore an instance from a snapshot (multipass restore)"
    echo "  mps [args...]       - Set a configuration setting (multipass set)"
    echo "  mpsh [args...]      - Open a shell on an instance (multipass shell)"
    echo "  mpsn [args...]      - Take a snapshot of an instance (multipass snapshot)"
    echo "  mpst [args...]      - Start instances (multipass start)"
    echo "  mpsp [args...]      - Stop running instances (multipass stop)"
    echo "  mpsu [args...]      - Suspend running instances (multipass suspend)"
    echo "  mptr [args...]      - Transfer files between the host and instances (multipass transfer)"
    echo "  mpum [args...]      - Unmount a directory from an instance (multipass umount)"
    echo "  mpua [args...]      - Remove aliases (multipass unalias)"
    echo "  mpv [args...]       - Show version details (multipass version)"
  else
    multipass "$@"
  fi
}

# Subcommands
function mpal() { multipass alias "$@"; }
function mpals() { multipass aliases "$@"; }
function mpau() { multipass authenticate "$@"; }
function mpcl() { multipass clone "$@"; }
function mpdel() { multipass delete "$@"; }
function mpex() { multipass exec "$@"; }
function mpf() { multipass find "$@"; }
function mpg() { multipass get "$@"; }
function mpi() { multipass info "$@"; }
function mpl() { multipass launch "$@"; }
function mpls() { multipass list "$@"; }
function mpmo() { multipass mount "$@"; }
function mpn() { multipass networks "$@"; }
function mppr() { multipass prefer "$@"; }
function mppu() { multipass purge "$@"; }
function mprec() { multipass recover "$@"; }
function mpres() { multipass restart "$@"; }
function mprst() { multipass restore "$@"; }
function mps() { multipass set "$@"; }
function mpsh() { multipass shell "$@"; }
function mpsn() { multipass snapshot "$@"; }
function mpst() { multipass start "$@"; }
function mpsp() { multipass stop "$@"; }
function mpsu() { multipass suspend "$@"; }
function mptr() { multipass transfer "$@"; }
function mpum() { multipass umount "$@"; }
function mpua() { multipass unalias "$@"; }
function mpv() { multipass version "$@"; }
