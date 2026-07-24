# mac-terminal-setup

Reproduce my exact macOS terminal setup on any new Mac with a single command.

## What you get

- **[Homebrew](https://brew.sh)** — package manager
- **[Oh My Zsh](https://ohmyz.sh)** — zsh framework
- **[Powerlevel10k](https://github.com/romkatv/powerlevel10k)** — fast, informative prompt
- **[zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)** — fish-style ghost-text completion (press → to accept)
- **[zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)** — colors commands as you type
- **[fzf](https://github.com/junegunn/fzf)** — fuzzy finder (`Ctrl+R` history, `Ctrl+T` files, `Alt+C` cd)
- **[Meslo LG Nerd Font](https://github.com/ryanoasis/nerd-fonts)** — glyphs/icons for the prompt
- A curated `.zshrc` with sensible history, completion, and alias defaults

## Quick start

### On a brand-new Mac (no clone needed)

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/<your-username>/mac-terminal-setup/main/install.sh)"
```

### Or clone and run

```bash
git clone https://github.com/<your-username>/mac-terminal-setup.git ~/Documents/mac-terminal-setup
cd ~/Documents/mac-terminal-setup
./install.sh
```

The installer is **idempotent** — safe to run multiple times. It skips anything already installed and backs up any existing `~/.zshrc` (as `~/.zshrc.backup-<timestamp>`) before linking.

## After installing

1. **Set your terminal font** to `MesloLGS Nerd Font`, or the prompt icons will look like broken boxes:
   - Apple Terminal / iTerm2 / Warp → *Settings → Profile → Font*
   - VS Code → add to settings: `"terminal.integrated.fontFamily": "MesloLGS Nerd Font"`
2. **Restart your terminal** (or run `exec zsh`).
3. If `.p10k.zsh` isn't in this repo yet, the **Powerlevel10k wizard** launches automatically the first time. Run `p10k configure` anytime to redesign the prompt.

## Saving your prompt style across machines (optional)

After you run `p10k configure` and love your prompt, copy the generated config into this repo so future installs get the identical look:

```bash
cp ~/.p10k.zsh ~/Documents/mac-terminal-setup/.p10k.zsh
git -C ~/Documents/mac-terminal-setup add .p10k.zsh && git -C ~/Documents/mac-terminal-setup commit -m "Add p10k prompt config"
```

The installer automatically links `.p10k.zsh` if it's present in the repo.

## Files

| File | Purpose |
|---|---|
| `install.sh` | One-shot bootstrap: installs everything and links dotfiles |
| `.zshrc` | The shell config (symlinked to `~/.zshrc`) |
| `.p10k.zsh` | *(optional)* Powerlevel10k prompt style (symlinked to `~/.p10k.zsh`) |
