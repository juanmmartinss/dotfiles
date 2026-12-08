#!/usr/bin/env bash

# Encontra o ID do perfil padrão do GNOME Terminal
PROFILE_ID=$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")
PROFILE_PATH="/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/"

# --- Configurações Gerais ---
# Garante que o terminal não use cores do tema do sistema
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH use-theme-colors false
# Desativa o fundo transparente
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH use-transparent-background false

# --- Cores Principais do Tender ---
# Cor de fundo (cinza escuro base)
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH background-color '#282828'
# Cor do texto principal (branco/gelo)
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH foreground-color '#eeeeee'
# Cor para texto em negrito
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH bold-color '#eeeeee'
# Cor do cursor
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH cursor-background-color '#eeeeee'
# Cor do fundo do texto selecionado (cinza claro para contraste no visual mode)
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH highlight-background-color '#4c4c4c'
# Cor do texto selecionado
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH highlight-foreground-color '#eeeeee'

# --- Paleta de Cores Completa do Tender ---
# Garante as 16 cores (Normal e Bright) idênticas à paleta original do Neovim
gsettings set org.gnome.Terminal.Legacy.Profile:$PROFILE_PATH palette "['#282828', '#f43753', '#c9d05c', '#ffc24b', '#b3deef', '#d3b987', '#73cef4', '#eeeeee', '#4c4c4c', '#f43753', '#c9d05c', '#ffc24b', '#b3deef', '#d3b987', '#73cef4', '#feffff']"

echo "✅ Tema Tender aplicado com sucesso ao GNOME Terminal!"
echo "Abra uma nova aba ou janela para ver a sincronização perfeita com o Neovim."
