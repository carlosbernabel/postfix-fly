#!/bin/bash

set -e

echo "===================================="
echo " Starting Postfix SMTP Relay"
echo "===================================="

# Comprobar configuración
postfix check

# Ajustar permisos
# postfix set-permissions

# Mostrar configuración principal
postconf -n

echo "Starting Postfix in foreground..."

# Ejecutar Postfix en primer plano
exec /usr/sbin/postfix start-fg
