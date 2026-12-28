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

check_memory


