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





# --- 4. Network Check ---
check_network() {
	echo "=== NETWORK CHECK ==="

	if ping -c 1 -W 2 8.8.8.8 > /dev/null 2>&1
	then
		echo "You are online"
	else
		echo "WARNING: No ping reply, you may be offline"
	fi
}

# --- GUI Menu ---
while true
do
	CHOICE=$(zenity --list --title="System Health" --height=350 --column="Option" "Check Memory" "Check Disk" "Archive Files" "Check Network" "Run Everything" "Exit")

	if [[ $CHOICE == "Check Memory" ]]
	then
		RESULT=$(check_memory)
	elif [[ $CHOICE == "Check Disk" ]]
	then
		RESULT=$(check_disk)
	elif [[ $CHOICE == "Archive Files" ]]
	then
		RESULT=$(archive_files)
	elif [[ $CHOICE == "Check Network" ]]
	then
		RESULT=$(check_network)
	elif [[ $CHOICE == "Run Everything" ]]
	then
		RESULT=$(check_memory; check_disk; archive_files; check_network)
	else
		break
	fi

	if [[ $RESULT == *WARNING* ]]
	then
		zenity --warning --width=400 --text="$RESULT"
	else
		zenity --info --width=400 --text="$RESULT"
	fi
done
