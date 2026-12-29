# Linux Health Check CLI

A simple Bash script to check system health, built on WSL Ubuntu.

## Files

- `sys_health.sh` - main script
- `config.conf` - settings

## Features

- Memory check: shows free RAM in GB and warns if it is below the limit
- Disk check: shows C: drive usage and warns if it is above the limit

## Config

Set the limits in `config.conf`:

```bash
MEM_LIMIT=1      # minimum free RAM in GB
DISK_LIMIT=80    # maximum C: drive usage in %
```

## Run

Run from inside the project folder:

```bash
bash sys_health.sh
```
