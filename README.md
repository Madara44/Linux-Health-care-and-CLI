# Linux Health Check CLI

A simple Bash script to check system health, built on WSL Ubuntu.

## Files

- `sys_health.sh` - main script
- `config.conf` - settings
- `test_files/` - sample logs for testing

## Features

- Memory check: shows free RAM in GB and warns if it is below the limit
- Disk check: warns if C: drive usage is above the limit
- Archive: copies files over 200 bytes into `archive/` and skips ones already there

## Config

Set these in `config.conf`, using your own paths:

```bash
BASE=/home/your-name/projects/sys-health-cli/test_files
BASE1=/home/your-name/projects/sys-health-cli
DEPTH=1
MEM_LIMIT=1
DISK_LIMIT=80
```

## Run

Run from inside the project folder:

```bash
bash sys_health.sh
```

## Menu

1. Check Memory
2. Check Disk
3. Archive Files
4. Run Everything
5. Exit
