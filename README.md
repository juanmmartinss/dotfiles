# Dotfiles

Configuracoes pessoais de shell, Git, Neovim e tmux.

## Instalacao

Clone este repositorio e execute:

```bash
./install.sh
```

## Docker (opcional)

Para instalar o Docker no Ubuntu:

```bash
./scripts/install_docker.sh
```

Por padrao, o script nao altera o acesso do usuario ao Docker. Para adicionar o usuario atual ao grupo `docker`:

```bash
./scripts/install_docker.sh --add-user-to-docker-group
```