#!/usr/bin/env bash
# ==============================================================================
# Script Name   : backup.sh
# Description   : Automated directory backup with verification and logging
# Author        : param-art (Roll No: DEV-2024-001)
# Course Outcome: CO2 - Shell Scripting & Automation
# ==============================================================================

set -eo pipefail

# 1. Check if argument is provided
if [ "$#" -ne 1 ]; then
    echo "Usage: ./backup.sh <folder>" >&2
    exit 1
fi

SOURCE_FOLDER="$1"

# 2. Check if the provided folder exists
if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Directory '${SOURCE_FOLDER}' does not exist." >&2
    exit 1
fi

# Resolve absolute path
SOURCE_FOLDER=$(cd "$SOURCE_FOLDER" && pwd)
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="${BACKUP_DIR}/backup.log"

# Create backup directory
mkdir -p "$BACKUP_DIR"

# 3. Create compressed backup archive with current timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
DESTINATION="${BACKUP_DIR}/${ARCHIVE_NAME}"

tar -czf "$DESTINATION" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"

# 4. Print success message showing backup filename and size
if [ -f "$DESTINATION" ]; then
    ARCHIVE_SIZE=$(ls -lh "$DESTINATION" | awk '{print $5}')
    
    echo "================================================================="
    echo "Backup Successful!"
    echo "Backup File : ${ARCHIVE_NAME}"
    echo "Backup Size : ${ARCHIVE_SIZE}"
    echo "Saved At    : ${DESTINATION}"
    echo "================================================================="

    # 5. Append log line to backup.log
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS | Source: ${SOURCE_FOLDER} | File: ${ARCHIVE_NAME} | Size: ${ARCHIVE_SIZE}" >> "$LOG_FILE"
    exit 0
else
    echo "Error: Failed to create backup." >&2
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED  | Source: ${SOURCE_FOLDER}" >> "$LOG_FILE"
    exit 1
fi
