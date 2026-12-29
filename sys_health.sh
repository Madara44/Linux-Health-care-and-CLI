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



# --- GUI Menu ---
while true
do
	CHOICE=$(zenity --list --title="System Health" --height=300 --column="Option" "Check Memory" "Check Disk" "Archive Files" "Run Everything" "Exit")

	if [[ $CHOICE == "Check Memory" ]]
	then
		RESULT=$(check_memory)
	elif [[ $CHOICE == "Check Disk" ]]
	then
		RESULT=$(check_disk)
	elif [[ $CHOICE == "Archive Files" ]]
	then
		RESULT=$(archive_files)
	elif [[ $CHOICE == "Run Everything" ]]
	then
		RESULT=$(check_memory; check_disk; archive_files)
	else
		break
	fi

	zenity --info --width=400 --text="$RESULT"
done
