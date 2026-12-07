#!/usr/bin/env bash
set -euo pipefail

VERSION="0.12.2"
TAG="v${VERSION}"
REPO="https://github.com/neovim/neovim.git"

echo "Checking Neovim installation..."

# Check installed version
if command -v nvim >/dev/null 2>&1; then
  CURRENT_VERSION=$(nvim --version | head -n 1 | sed 's/^NVIM v//')

  if [ "$CURRENT_VERSION" = "$VERSION" ]; then
    echo "Neovim $VERSION is already installed."
    exit 0
  fi
fi

echo "Installing Neovim $VERSION..."

# Install dependencies
sudo apt-get update
sudo apt-get install -y \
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
sudo make install

echo "Neovim $VERSION installed successfully."
