#!/bin/bash
set -e

DIR="${1:-/var/log/app}"
GROUP="${2:-www-data}"
DIR="${DIR%/}"

# Create the directory if it does not exist
mkdir -p "$DIR"

# Set ownership to root:$GROUP, enable SGID (2), restrict world access (0)
chown root:"$GROUP" "$DIR"
chmod 2750 "$DIR"

# Install the logrotate policy at /etc/logrotate.d/app
cat <<EOF > /etc/logrotate.d/app
${DIR}/*.log {
    daily
    missingok
    rotate 7
    compress
    delaycompress
    notifempty
    create 0640 root ${GROUP}
}
EOF

chown root:root /etc/logrotate.d/app
chmod 644 /etc/logrotate.d/app
