#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N="$1"

groupadd "sales$N"
groupadd "hr$N"

for n in "ali$N" "sara$N"; do
    if ! id "$n" >/dev/null 2>&1; then
        useradd -m "$n"
    else
        echo "User $n already exists"
    fi
    usermod -aG "sales$N" "$n"
done

for n in "omar$N" "zara$N"; do
    if ! id "$n" >/dev/null 2>&1; then
        useradd -m "$n"
    else
        echo "User $n already exists"
    fi
    usermod -aG "hr$N" "$n"
done

mkdir -p "/srv/sales$N" "/srv/hr$N"
chown "root:sales$N" "/srv/sales$N"
chown "root:hr$N" "/srv/hr$N"
chmod 2770 "/srv/sales$N" "/srv/hr$N"

mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups
