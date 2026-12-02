#!/usr/bin/env bash

set -e

# Encontra o ID do perfil padrão do GNOME Terminal
PROFILE_ID=$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")
PROFILE_PATH="/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/"

# --- Configurações Gerais ---
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH use-theme-colors false
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH use-transparent-background false

# --- Cores Principais do Luna ---
# Background
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH background-color '#060606'

# Foreground
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH foreground-color '#e4e4e8'

# Texto em negrito
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH bold-color '#f0f0f0'

# Cursor (keyword)
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH cursor-background-color '#e19067'
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH cursor-foreground-color '#060606'

# Seleção
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH highlight-background-color '#384048'
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH highlight-foreground-color '#e4e4e8'

# --- Paleta ANSI de 16 cores ---
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH palette "[
  '#060606',
  '#e08585',
  '#6fbe80',
  '#e19067',
  '#75a1c7',
  '#c4a8d6',
  '#9eb38e',
  '#e4e4e8',
  '#605958',
  '#e08585',
  '#6fbe80',
  '#d9a35a',
  '#75a1c7',
  '#c4a8d6',
  '#9eb38e',
  '#f0f0f0'
]"

echo "Tema Luna aplicado com sucesso ao GNOME Terminal!"
echo "Abra uma nova aba ou janela para visualizar o tema."

