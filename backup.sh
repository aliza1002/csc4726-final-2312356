#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

team="$1"
target="/srv/$team"

if [ ! -d "$target" ]; then
    echo "$target does not exist"
    exit 1
fi

date=$(date +%F)
path="/srv/backups/${team}_${date}.tar.gz"

tar -czf "$path" "$target"
echo "Backup saved to $path"
