#!/bin/bash
# System Snapshot Script
# Created: Today, 14th July 2026
# Purpose: Gather system stats and backup a directory
echo "Welcome to Snapshot tool!"
echo "Please enter the full path to the directory you want to backup"
read TARGET_DIR
echo "You selected $TARGET_DIR"
USER_NAME=$(whoami)
CURRENT_DATE=$(date +"%Y-%m-%d_%H-%M-%S")
if [ -d "$TARGET_DIR" ]; then
    echo "Directory Found. Proceeding...."
else
    echo "Error: Directory $TARGET_DIR does not exist "
    exit 1
fi
check_disk_usage() {
        echo "Disk usage for $TARGET_DIR"
        du -sh "$TARGET_DIR"| awk  '{print "Size : " $1}'
        echo "-----------------------" 
}
check_disk_usage
BACKUP_NAME="backups/backup_$CURRENT_DATE.tar.gz"
echo "Creating archive: $BACKUP_NAME"
tar -czf "$BACKUP_NAME" "$TARGET_DIR"
echo "First 3 items in the directory:"
ls "$TARGET_DIR"| head -3 | while read item; do
    echo "-Found: $item"
done
if [ $? -eq 0 ]; then
     echo "Snapshot successful!"
else
     echo "Snapshot failed during compression"
     exit 2
fi
echo "$CURRENT_DATE - Backup of $TARGET_DIR by $USER_NAME - Success" >> logs/snapshot_log.txt
echo "Event logged to snapshot_log.txt"

