#!/bin/bash

source ./config.conf

# --- 1. Memory Check ---
check_memory() {
	echo "=== MEMORY CHECK ==="
						 	  
	FREE_MEM=$(free -g | grep "Mem" | awk '{print $4}')
	echo "Available RAM : ${FREE_MEM}"

	if [[ $FREE_MEM -lt MEM_LIMIT ]]
	then
		echo "WARNING: RAM is below ${MEM_LIMIT}"
	else
		echo "RAM is sufficient"
	fi
}

# --- 2. Disk Check ---
check_disk() {
	echo "=== Disk Check ==="
	DISK_SPC=$(df -h | egrep -v 'none | /dev | rootfs' | grep "/mnt/c" | awk '{print $5}' | tr -d %)

	if [[ $DISK_SPC -lt $DISK_LIMIT ]]
	then
		echo "WARNING: Disk usage is above $DISK_LIMIT"
	else
		echo "Disk space is sufficient"
	fi
}

check_memory
check_disk
