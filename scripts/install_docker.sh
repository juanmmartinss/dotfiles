# Rodar antes para dar permissão de execução
# chmod +x scripts/install_docker.sh
# Depois fazer apenas
# ./scripts/install_docker.sh
#!/usr/bin/env bash
set -e

echo "🐳 Installing Docker..."

# Remove versões antigas/conflitantes, se existirem
sudo apt remove -y \
  docker.io \
  docker-doc \
  docker-compose \
  docker-compose-v2 \
  podman-docker \
  containerd \
  runc 2>/dev/null || true

# Dependências
sudo apt update
sudo apt install -y ca-certificates curl

# Chave GPG do Docker
sudo install -m 0755 -d /etc/apt/keyrings

sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  -o /etc/apt/keyrings/docker.asc

sudo chmod a+r /etc/apt/keyrings/docker.asc

# Repositório oficial
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Instala Docker
sudo apt update

sudo apt install -y \
  docker-ce \
  docker-ce-cli \
  containerd.io \
  docker-buildx-plugin \
  docker-compose-plugin

# Inicia Docker e configura para iniciar com o sistema
sudo systemctl enable --now docker

# Permite usar Docker sem sudo
sudo usermod -aG docker "$USER"

echo
echo "✅ Docker installed successfully."
echo
echo "Docker version:"
sudo docker --version

echo
echo "⚠️ Log out and log back in for the docker group to take effect."
echo "Then test with:"
echo "    docker run hello-world"
