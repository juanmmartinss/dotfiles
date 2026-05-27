#!/usr/bin/env bash

# Encontra o ID do perfil padrão do GNOME Terminal
PROFILE_ID=$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")
PROFILE_PATH="/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/"

# --- Configurações Gerais ---
# Garante que o terminal não use cores do tema do sistema
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH use-theme-colors false
# Desativa o fundo transparente
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH use-transparent-background false

# --- Cores Principais do Kanagawa Dragon ---
# Cor de fundo escuro/terroso do Dragon (sumiInk0)
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH background-color '#181616'
# Cor do texto principal levemente mais suave (dragonWhite)
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH foreground-color '#c5c9c5'
# Cor para texto em negrito
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH bold-color '#c5c9c5'
# Cor do cursor
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH cursor-background-color '#c8c093'
# Cor do fundo do texto selecionado ajustado para o visual mode do Dragon
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH highlight-background-color '#282727'
# Cor do texto selecionado
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH highlight-foreground-color '#c5c9c5'

# --- Paleta de Cores Completa do Kanagawa Dragon ---
# Garante as 16 cores (Normal e Bright) idênticas à paleta Dragon do Neovim
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH palette "['#0d0c0c', '#c4746e', '#8a9a7b', '#c4b28a', '#8ba4b0', '#a292a3', '#8ea4a2', '#c5c9c5', '#727169', '#e46876', '#87a987', '#e6c384', '#7fb4ca', '#938aa9', '#7aa89f', '#c8c093']"

echo "Tema Kanagawa Dragon aplicado com sucesso ao GNOME Terminal!"
echo "Abra uma nova aba ou janela para ver a sincronização perfeita com o Neovim."
