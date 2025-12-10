#!/bin/bash
# --- hardening.sh: Seguridad ---

echo ">>> 1. Configurando Firewall (UFW)..."
sudo ufw default deny incoming
sudo ufw allow 22/tcp
sudo ufw allow 8080/tcp
echo "y" | sudo ufw enable

echo ">>> 2. Bloqueando Root en SSH..."
sudo sed -i 's/^PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
sudo sed -i 's/^#PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
sudo service ssh restart

echo ">>> 3. Restringiendo permisos..."
chmod 700 ../deploy/setup.sh
chmod 700 ../maintenance/backup.sh
chmod 600 ../deploy/docker-compose.yml

echo ">>> Hardening LISTO."
