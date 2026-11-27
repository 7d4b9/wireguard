#!/bin/sh
set -eu

echo "[$(date)] Initializing TUN device..."

# Charger le module TUN si nécessaire
if ! grep -qE '^[[:space:]]*200[[:space:]]+tun$' /proc/misc; then
    echo "Loading TUN kernel module..."
    modprobe tun
fi

# Vérifier que le pilote est enregistré
if ! grep -qE '^[[:space:]]*200[[:space:]]+tun$' /proc/misc; then
    echo "ERROR: TUN kernel module unavailable" >&2
    exit 1
fi

# Créer le répertoire
mkdir -p /dev/net

# Créer le périphérique s'il n'existe pas
if [ ! -e /dev/net/tun ]; then
    echo "Creating /dev/net/tun..."
    mknod /dev/net/tun c 10 200
fi

# Permissions
chmod 600 /dev/net/tun

# Vérification
if [ ! -c /dev/net/tun ]; then
    echo "ERROR: /dev/net/tun is not a character device" >&2
    exit 1
fi

echo "[$(date)] TUN device initialized successfully"

ls -l /dev/net/tun
