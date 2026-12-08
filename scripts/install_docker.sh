#!/usr/bin/env bash
set -euo pipefail

ADD_USER_TO_DOCKER_GROUP=false

if [[ $# -gt 1 ]] || { [[ $# -eq 1 ]] && [[ "$1" != "--add-user-to-docker-group" ]]; }; then
  echo "Usage: $0 [--add-user-to-docker-group]" >&2
  exit 2
fi

if [[ $# -eq 1 ]]; then
  ADD_USER_TO_DOCKER_GROUP=true
fi

if [[ ! -r /etc/os-release ]]; then
  echo "Cannot identify this operating system (/etc/os-release is missing)." >&2
  exit 1
fi

# shellcheck disable=SC1091
source /etc/os-release
if [[ "${ID:-}" != "ubuntu" ]]; then
  echo "This installer supports Ubuntu only; detected: ${ID:-unknown}." >&2
  exit 1
fi

CODENAME="${UBUNTU_CODENAME:-${VERSION_CODENAME:-}}"
if [[ -z "$CODENAME" ]]; then
  echo "Could not determine the Ubuntu release codename." >&2
  exit 1
fi

TARGET_USER="${SUDO_USER:-${USER:-}}"
if [[ -z "$TARGET_USER" ]]; then
  echo "Could not determine which user should receive Docker access." >&2
  exit 1
fi

echo "Installing Docker for Ubuntu $CODENAME..."

# Remove conflicting packages from older Docker installations.
sudo -A apt-get remove -y \
  docker.io \
  docker-doc \
  docker-compose \
  docker-compose-v2 \
  podman-docker \
  containerd \
  runc

sudo -A apt-get update
sudo -A apt-get install -y ca-certificates curl

sudo -A install -m 0755 -d /etc/apt/keyrings

KEY_FILE="$(mktemp)"
trap 'rm -f "$KEY_FILE"' EXIT
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o "$KEY_FILE"
sudo -A install -m 0644 "$KEY_FILE" /etc/apt/keyrings/docker.asc

ARCH="$(dpkg --print-architecture)"
echo "deb [arch=$ARCH signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $CODENAME stable" |
  sudo -A tee /etc/apt/sources.list.d/docker.list >/dev/null

sudo -A apt-get update

sudo -A apt-get install -y \
  docker-ce \
  docker-ce-cli \
  containerd.io \
  docker-buildx-plugin \
  docker-compose-plugin

sudo -A systemctl enable --now docker

if [[ "$ADD_USER_TO_DOCKER_GROUP" == true ]]; then
  echo "Warning: membership in the docker group grants root-equivalent privileges."
  sudo -A usermod -aG docker "$TARGET_USER"
fi

echo
echo "Docker installed successfully."
echo
echo "Docker version:"
sudo -A docker --version

echo
if [[ "$ADD_USER_TO_DOCKER_GROUP" == true ]]; then
  echo "Log out and back in for the docker group change to take effect."
else
  echo "Docker group access was not enabled (it grants root-equivalent privileges)."
  echo "If you explicitly want that access, rerun with --add-user-to-docker-group."
fi
echo "To test Docker, run:"
echo "    docker run hello-world"
