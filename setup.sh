#!/bin/bash
# --- setup.sh: Aprovisionamiento ---

echo ">>> 1. Actualizando e instalando dependencias..."
sudo apt-get update
sudo apt-get install -y git curl ufw docker.io docker-compose

echo ">>> 2. Creando directorios..."
sudo mkdir -p /opt/webapp/html

echo ">>> 3. Descargando docker-compose.yml..."
cd "$(dirname "$0")" || exit
curl -o docker-compose.yml https://gist.githubusercontent.com/DarkestAbed/0clcee748bb9e3b22f89efe1933bf125/raw/5801164c0a6e4df7d8ced00122c76895997127a2/docker-compose.yml

echo ">>> 4. Generando index.html..."
echo "<h1>Servidor Seguro Propiedad de Santiago - Acceso Restringido</h1>" | sudo tee /opt/webapp/html/index.html

echo ">>> 5. Configurando usuario sysadmin..."
sudo useradd -m -s /bin/bash sysadmin || true
sudo usermod -aG docker sysadmin

echo ">>> Aprovisionamiento LISTO."
