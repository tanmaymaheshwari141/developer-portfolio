
#!/bin/bash
# Author: Tanmay Maheshwari
# Purpose: Create a compressed folder backup

# Check whether folder argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check whether folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Generate backup filename
FILENAME="backup_${TIMESTAMP}.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_DIR/$FILENAME" -C "$(dirname "$1")" "$(basename "$1")"; then
    SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)

    echo "Backup created successfully!"
    echo "Filename: $FILENAME"
    echo "Size: $SIZE"

    echo "$TIMESTAMP - SUCCESS - $FILENAME" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "$TIMESTAMP - FAILED" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
