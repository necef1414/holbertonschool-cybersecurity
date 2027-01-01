#!/bin/bash
WRAPPER="/usr/local/bin/audit-read-secret"
SUDOERS_FILE="/etc/sudoers.d/audit-read-secret"

cat > "$WRAPPER" <<'EOF'
#!/bin/sh

if [ "$#" -ne 0 ]; then
    echo "Arguments are not allowed." >&2
    exit 1
fi

exec /usr/bin/cat -- /var/www/html/secret_config.php
EOF

chown root:root "$WRAPPER"
chmod 755 "$WRAPPER"

TMP_FILE=$(mktemp /etc/sudoers.d/audit-read-secret.XXXXXX)

printf '%s ALL=(root) NOPASSWD: %s ""\n' \
    "$AUDITOR" "$WRAPPER" > "$TMP_FILE"

chown root:root "$TMP_FILE"
chmod 440 "$TMP_FILE"

if ! visudo -cf "$TMP_FILE"; then
    rm -f "$TMP_FILE"
    echo "Error: Invalid sudoers configuration." >&2
    exit 1
fi

mv -f "$TMP_FILE" "$SUDOERS_FILE"

chown root:root "$SUDOERS_FILE"
chmod 440 "$SUDOERS_FILE"

visudo -c
