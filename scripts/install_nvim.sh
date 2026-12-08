#!/usr/bin/env bash
set -euo pipefail

VERSION="0.12.2"
TAG="v${VERSION}"
REPO="https://github.com/neovim/neovim.git"

if [[ ! -r /etc/os-release ]]; then
  echo "Cannot identify this operating system (/etc/os-release is missing)." >&2
  exit 1
fi

# shellcheck disable=SC1091
source /etc/os-release
if [[ "${ID:-}" != "ubuntu" && "${ID:-}" != "debian" ]]; then
  echo "This installer supports Ubuntu and Debian only; detected: ${ID:-unknown}." >&2
  exit 1
fi

echo "Checking Neovim installation..."

# Check installed version
if command -v nvim >/dev/null 2>&1; then
  CURRENT_VERSION="$(nvim --version | sed -n '1s/^NVIM v//p')"

  if [[ "$CURRENT_VERSION" == "$VERSION" ]]; then
    echo "Neovim $VERSION is already installed."
    exit 0
  fi
fi

echo "Installing Neovim $VERSION..."

# Install dependencies
sudo -A apt-get update
sudo -A apt-get install -y \
  ninja-build \
  gettext \
  cmake \
  curl \
  build-essential \
  git \
  pkg-config \
  unzip

# Create temporary build directory
BUILD_DIR=$(mktemp -d)
trap 'rm -rf "$BUILD_DIR"' EXIT

# Clone source code
git clone --depth 1 --branch "$TAG" "$REPO" "$BUILD_DIR"

# Build and install
cd "$BUILD_DIR"

make CMAKE_BUILD_TYPE=RelWithDebInfo
sudo -A make install

echo "Neovim $VERSION installed successfully."
