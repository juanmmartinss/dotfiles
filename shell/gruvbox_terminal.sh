#!/usr/bin/env bash

# Encontra o ID do perfil padrão do GNOME Terminal
PROFILE_ID=$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")
PROFILE_PATH="/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/"

# --- Configurações Gerais ---
# Não utiliza as cores do tema do sistema
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH use-theme-colors false

# Desativa transparência
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH use-transparent-background false

# --- Cores Principais do Gruvbox Dark Hard ---
# Fundo (bg0_hard)
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH background-color '#1d2021'

# Texto principal (fg1)
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH foreground-color '#ebdbb2'

# Texto em negrito
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH bold-color '#ebdbb2'

# Cursor (yellow)
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH cursor-background-color '#fabd2f'

# Fundo da seleção
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH highlight-background-color '#504945'

# Texto selecionado
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH highlight-foreground-color '#ebdbb2'

# --- Paleta de Cores Completa do Gruvbox Dark Hard ---
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH palette "['#1d2021', '#cc241d', '#98971a', '#d79921', '#458588', '#b16286', '#689d6a', '#a89984', '#928374', '#fb4934', '#b8bb26', '#fabd2f', '#83a598', '#d3869b', '#8ec07c', '#ebdbb2']"

echo "Tema Gruvbox Dark Hard aplicado com sucesso ao GNOME Terminal!"
echo "Abra uma nova aba ou janela para visualizar o tema."
