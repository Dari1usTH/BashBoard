# BashBoard

An interactive Bash menu for everyday file, folder, web and network tasks, without having to remember each command.

## Features

| Menu | What you can do |
|---|---|
| **Files** | Open with `nano` or `micro`, delete, move, rename, change permissions, view owner, group and permissions |
| **Folders** | Show info, delete, move, rename, change permissions |
| **WebPages** | Fetch a page with `curl`, download it with `wget` |
| **Network** | Ping an IP, find the IPv4 addresses of a domain, find subdomains, show the routing table, list network neighbours |
| **Change path** | Move to another directory |

## Requirements

- Linux with Bash
- `apt` or `dnf` as the package manager
- `sudo` rights (only needed to install missing tools)
- `iproute2` (`iproute` on Fedora/RHEL) for the routing table and neighbour list

The script offers to install `nano`, `micro`, `curl` and `wget` if they are missing. You may need to install these manually:

| Command | apt | dnf |
|---|---|---|
| `ping` | `iputils-ping` | `iputils` |
| `host` | `bind9-host` | `bind-utils` |

`subfinder` is often not available in the default repositories. See the [official repository](https://github.com/projectdiscovery/subfinder) for installation instructions.

## Usage

```bash
chmod +x main.sh
./main.sh
```

1. Enter your package manager (`apt` or `dnf`).
2. Choose a category from the main menu by typing its number.
3. Follow the prompts. Enter `0` in the main menu to quit.

Example:

```text
Choose an option from below!
Curent path: /home/user
1. Files
2. Folders
3. WebPages
4. Network
5. Change path
0. Quit
```

## Notes

- Paths are relative to the current directory. You can also enter absolute paths.
- `~` is not expanded in typed paths, so use the full path instead.
- Deleting a folder removes **everything inside it** and cannot be undone.
- Only scan domains and hosts that you own or have permission to test.

## Author

Agapi Darius-Florin