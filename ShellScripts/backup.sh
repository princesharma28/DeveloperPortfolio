#!/usr/bin/env bash
# Author: Prince Sharma
# Purpose: Create and log a timestamped compressed backup of one folder.

set -o pipefail

if [[ $# -lt 1 ]]; then
  printf '%s\n' 'Usage: ./backup.sh <folder>' >&2
  exit 1
fi

SOURCE_ARGUMENT="$1"
if [[ ! -d "$SOURCE_ARGUMENT" ]]; then
  printf 'Error: folder does not exist: %s\n' "$SOURCE_ARGUMENT" >&2
  exit 1
fi

SOURCE_DIRECTORY="$(cd -- "$SOURCE_ARGUMENT" && pwd)" || {
  printf '%s\n' 'Error: could not access the source folder.' >&2
  exit 1
}

BACKUP_DIRECTORY="$HOME/DeveloperPortfolio_Backups"
if ! mkdir -p -- "$BACKUP_DIRECTORY"; then
  printf 'Error: could not create backup directory: %s\n' "$BACKUP_DIRECTORY" >&2
  exit 1
fi

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE_PATH="$BACKUP_DIRECTORY/backup_${TIMESTAMP}.tar.gz"
FOLDER_NAME="$(basename -- "$SOURCE_DIRECTORY")"

if ! tar -czf "$ARCHIVE_PATH" -C "$(dirname -- "$SOURCE_DIRECTORY")" "$FOLDER_NAME"; then
  printf '%s\n' 'Error: backup archive could not be created.' >&2
  printf '%s FAILURE archive_creation_failed\n' "$TIMESTAMP" >> "$BACKUP_DIRECTORY/backup.log"
  exit 1
fi

ARCHIVE_SIZE="$(du -h "$ARCHIVE_PATH" | awk '{print $1}')"
printf 'Backup created successfully: %s (size: %s)\n' "$(basename -- "$ARCHIVE_PATH")" "$ARCHIVE_SIZE"
printf '%s SUCCESS %s size=%s\n' "$TIMESTAMP" "$(basename -- "$ARCHIVE_PATH")" "$ARCHIVE_SIZE" >> "$BACKUP_DIRECTORY/backup.log"
