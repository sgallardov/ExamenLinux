#!/bin/bash
# --- backup.sh: Respaldos ---

TIMESTAMP=$(date +%Y-%m-%d_%H%M)
BACKUP_NAME="backup_web_${TIMESTAMP}.tar.gz"
SOURCE_DIR="/opt/webapp/html"
LOCAL_DEST="/var/backups/webapp"

# Crear carpeta destino
sudo mkdir -p $LOCAL_DEST

echo ">>> 1. Comprimiendo archivos..."
sudo tar -czf "$BACKUP_NAME" "$SOURCE_DIR"

echo ">>> 2. Guardando copia local..."
sudo rsync -av "$BACKUP_NAME" "$LOCAL_DEST/"

echo ">>> 3. Enviando a remoto (simulado)..."
scp -o StrictHostKeyChecking=no "$BACKUP_NAME" sysadmin@localhost:/tmp/

# Borrar el archivo temporal
rm "$BACKUP_NAME"
echo ">>> Backup LISTO."
