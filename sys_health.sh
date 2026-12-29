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

	if [[ $DISK_SPC -gt $DISK_LIMIT ]]
	then
		echo "WARNING: Disk usage is above $DISK_LIMIT"
	else
		echo "Disk space is sufficient"
	fi
}

# --- 3. Archive Files ---
archive_files() {
	echo === "ARCHIVING FILES ==="

	mkdir -p $BASE1/archive

	for i in $(find $BASE -maxdepth $DEPTH -type f -size +200c)
	do
		if [[ -f $BASE1/archive/$(basename $i) ]]
		then
			echo "Already copied: $i"
		else
			cp $i $BASE1/archive
			echo "copied $i"
		fi
	done
} 


# --- Main Menu ---
echo "1. Check Memory"
echo "2. Check Disk"
echo "3. Archive Files"
echo "4. Run Everything"
echo "5. Exit"

read -p "Enter choice [1-5]: " CHOICE

if [[ $CHOICE == 1 ]]
then
	check_memory
elif [[ $CHOICE == 2 ]]
then
	check_disk
elif [[ $CHOICE == 3 ]]
then
	archive_files
elif [[ $CHOICE == 4 ]]
then
	check_memory
	check_disk
	archive_files
elif [[ $CHOICE == 5 ]]
then
	echo "Exiting..."
else
	echo "Invalid choice"
fi
