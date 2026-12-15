# Dotfiles

Configurações pessoais de shell, Git, Neovim e tmux.

## Instalação

Clone este repositorio e execute:

```bash
./install.sh
```

## Docker (opcional)

Para instalar o Docker no Ubuntu:

```bash
./scripts/install_docker.sh
```

Por padrão, o script não altera o acesso do usuário ao Docker. Para adicionar o usuario atual ao grupo `docker`:

```bash
./scripts/install_docker.sh --add-user-to-docker-group
```
