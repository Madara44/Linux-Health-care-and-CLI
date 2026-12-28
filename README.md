# Linux Health Check CLI

A simple Bash script to check system health, built on WSL Ubuntu.

## Files

- `sys_health.sh` - main script
- `config.conf` - settings

## Features

- Memory check: shows free RAM in GB and warns if it is below the limit

## Config

Set the RAM limit (in GB) in `config.conf`:

```bash
MEM_LIMIT=1
```

## Run

Run from inside the project folder:

```bash
bash sys_health.sh
```
