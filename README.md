# multipass plugin

This plugin provides a comprehensive set of shell shortcuts and wrapper functions for the `multipass` command-line tool (Canonical's Ubuntu VM manager).

## Installation

Add `multipass` to the `plugins` array in your `~/.zshrc`:

```zsh
plugins=(... multipass)
```

If using a custom plugins directory, make sure `ZSH_CUSTOM` is configured before sourcing Oh My Zsh:

```zsh
ZSH_CUSTOM=/path/to/your/custom/plugins
```

## Shortcuts

### Main Wrapper

| Function | Command | Description |
|----------|---------|-------------|
| `mp [args...]` | `multipass [args...]` | Run `multipass` with the passed arguments. Shows shortcut help with `-h` or `--help`. |

### Instance Management

| Function | Command | Description |
|----------|---------|-------------|
| `mpl [args...]` | `multipass launch [args...]` | Create and start an Ubuntu instance |
| `mpls [args...]` | `multipass list [args...]` | List all available instances or snapshots |
| `mpi [args...]` | `multipass info [args...]` | Display information about instances or snapshots |
| `mpsh [args...]` | `multipass shell [args...]` | Open a shell on an instance |
| `mpex [args...]` | `multipass exec [args...]` | Run a command on an instance |
| `mpst [args...]` | `multipass start [args...]` | Start instances |
| `mpsp [args...]` | `multipass stop [args...]` | Stop running instances |
| `mpres [args...]` | `multipass restart [args...]` | Restart instances |
| `mpsu [args...]` | `multipass suspend [args...]` | Suspend running instances |
| `mpdel [args...]` | `multipass delete [args...]` | Delete instances and snapshots |
| `mprec [args...]` | `multipass recover [args...]` | Recover deleted instances |
| `mppu [args...]` | `multipass purge [args...]` | Purge all deleted instances permanently |
| `mpcl [args...]` | `multipass clone [args...]` | Clone an instance |

### Snapshots

| Function | Command | Description |
|----------|---------|-------------|
| `mpsn [args...]` | `multipass snapshot [args...]` | Take a snapshot of an instance |
| `mprst [args...]` | `multipass restore [args...]` | Restore an instance from a snapshot |

### Files and Networking

| Function | Command | Description |
|----------|---------|-------------|
| `mpmo [args...]` | `multipass mount [args...]` | Mount a local directory in the instance |
| `mpum [args...]` | `multipass umount [args...]` | Unmount a directory from an instance |
| `mptr [args...]` | `multipass transfer [args...]` | Transfer files between the host and instances |
| `mpn [args...]` | `multipass networks [args...]` | List available network interfaces |

### Images

| Function | Command | Description |
|----------|---------|-------------|
| `mpf [args...]` | `multipass find [args...]` | Display available images to create instances from |

### Configuration and Aliases

| Function | Command | Description |
|----------|---------|-------------|
| `mpg [args...]` | `multipass get [args...]` | Get a configuration setting |
| `mps [args...]` | `multipass set [args...]` | Set a configuration setting |
| `mpal [args...]` | `multipass alias [args...]` | Create an alias |
| `mpals [args...]` | `multipass aliases [args...]` | List available aliases |
| `mpua [args...]` | `multipass unalias [args...]` | Remove aliases |
| `mppr [args...]` | `multipass prefer [args...]` | Switch the current alias context |

### Other

| Function | Command | Description |
|----------|---------|-------------|
| `mpau [args...]` | `multipass authenticate [args...]` | Authenticate client |
| `mpv [args...]` | `multipass version [args...]` | Show version details |

## Usage Examples

```zsh
# List all instances
mpls

# Launch a new instance
mpl --name my-vm

# Open a shell on an instance
mpsh my-vm

# Stop an instance
mpsp my-vm

# Delete and purge an instance
mpdel my-vm
mppu
```
