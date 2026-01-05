# sysmonitor

A small, portable system-monitoring shell script (`sysmonitor.sh`) that
collects basic system metrics and prints a concise summary. Designed to be
run manually, from cron, or via system startup to capture lightweight snapshots
of CPU, memory, disk, and network usage.

## Features

- Quick snapshot of system health (CPU, memory, disk, uptime, load)
- Optional detailed process top list
- Simple, single-file Bash script with no external framework
- Easy to run interactively or schedule with `cron`/task scheduler

## Requirements

- POSIX-compatible shell (Bash recommended)
- Standard GNU/Linux utilities: `awk`, `sed`, `df`, `free`, `uptime`, `top`, `ps`, `date`
- On Windows, run via WSL, Git-Bash, or Cygwin

## Installation

1. Clone or copy the repository to your machine.
2. Ensure `sysmonitor.sh` is executable:

```bash
chmod +x sysmonitor.sh
```

## Usage

Run the script directly:

```bash
./sysmonitor.sh
```

Common options (if supported by the script):

- `-h`, `--help` : Show help and usage
- `-o FILE` : Write output to `FILE` instead of stdout
- `-i SECONDS` : Interval (seconds) for repeated sampling
- `--top N` : Include top N processes by CPU or memory

Example (write to a timestamped log file):

```bash
./sysmonitor.sh > "sysmonitor-$(date +%F_%T).log"
```

## Scheduling (cron)

Run every 15 minutes and append to a daily log:

```cron
*/15 * * * * /path/to/sysmonitor/sysmonitor.sh >> /var/log/sysmonitor/$(date +\%F).log 2>&1
```

Note: In cron entries, escape percent signs or use a wrapper script that computes filenames.

## Windows / WSL

To use on Windows, install WSL (recommended) or use Git-Bash/Cygwin. Run from a Linux-compatible shell.

## Troubleshooting

- If a command used by the script is missing, install the corresponding package (for example `procps` for `ps`/`top`).
- Permission errors: ensure `sysmonitor.sh` is executable and the user has write permission to any output path.

## Contributing

Contributions and improvements are welcome. Please open issues or submit pull requests with clear descriptions and small, focused changes.

## License

This project is provided under the MIT License — see LICENSE file or add one if needed.

#
