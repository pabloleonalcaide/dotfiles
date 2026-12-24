# dotfiles

Configuración personal de macOS (Apple Silicon).

## Contenido

- `zsh/`: configuración de zsh sobre [oh-my-zsh](https://ohmyz.sh/).
  - `.zshrc`: Homebrew, oh-my-zsh, nvm y PATH; carga el resto.
  - `aliases.zsh`, `functions.zsh`, `exports.zsh`.
- `vscode/`: `settings.json`, `keybindings.json` y snippets de VS Code (copia de
  `~/Library/Application Support/Code/User`; no se enlaza, para no chocar con Settings Sync).

## Requisitos

Homebrew en `/opt/homebrew`, oh-my-zsh con el plugin `zsh-autosuggestions`, nvm, fzf y jq.

## Instalación

```sh
git clone https://github.com/pabloleonalcaide/dotfiles.git ~/dev/dotfiles
~/dev/dotfiles/install.sh   # enlaza ~/.zshrc y guarda una copia del anterior
```

Para la config de VS Code, copia los archivos de `vscode/` a `~/Library/Application Support/Code/User/`.
