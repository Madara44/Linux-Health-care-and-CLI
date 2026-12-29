# Linux Health Check

A simple Bash script with a GUI menu to check system health, built on WSL Ubuntu.

## Features

- Memory check: warns if free RAM is below the limit
- Disk check: warns if C: drive usage is above the limit
- Archive: copies files over 200 bytes into `archive/` and skips ones already there
- Network check: pings `8.8.8.8` to see if you are online
- Warning pop-up when a check finds a problem
- GUI menu made with `zenity`

## Requirements

```bash
sudo apt update && sudo apt install zenity
```

The GUI needs WSL with GUI support (WSLg).

## Config

Create a `config.conf` file in the project folder, using your own paths:

```bash
BASE=/home/your-name/projects/sys-health-cli/test_files
BASE1=/home/your-name/projects/sys-health-cli
DEPTH=1
MEM_LIMIT=1
DISK_LIMIT=80
```

`BASE` is the folder to search. Create it and put your files there.

## Run

```bash
bash sys_health.sh
```

## Menu

- Check Memory
- Check Disk
- Archive Files
- Check Network
- Run Everything
- Exit
