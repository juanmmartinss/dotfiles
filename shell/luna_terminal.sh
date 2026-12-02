#!/usr/bin/env bash

set -e

# Encontra o ID do perfil padrão do GNOME Terminal
PROFILE_ID=$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")
PROFILE_PATH="/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/"

# --- Configurações Gerais ---
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH use-theme-colors false
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH use-transparent-background false

# --- Cores Principais ---
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH background-color '#060606'
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH foreground-color '#e4e4e8'
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH bold-color '#f0f0f0'

# Cursor
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH cursor-background-color '#d0977a'
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH cursor-foreground-color '#060606'

# Seleção
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH highlight-background-color '#384048'
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH highlight-foreground-color '#e4e4e8'

# --- Paleta ANSI ---
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH palette "[
  '#060606',
  '#e08585',
  '#a1b096',
  '#d0977a',
  '#84a3be',
  '#bca8c8',
  '#a1b096',
  '#e4e4e8',
  '#605958',
  '#e08585',
  '#6fbe80',
  '#ba987d',
  '#84a3be',
  '#bca8c8',
  '#a1b096',
  '#f0f0f0'
]"

echo "Tema Luna (accent 0.7) aplicado com sucesso!"
echo "Abra uma nova aba para visualizar as alterações."
