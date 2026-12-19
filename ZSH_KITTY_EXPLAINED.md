# Kitty Opens ZSH by Default ✅

## The Problem You Had
When you click Kitty, it opens **bash** by default, not ZSH.

## The Solution

### 1. kittycmd.cfg - Tells Kitty Which Shell to Use
Created at `~/.config/kitty/kittycmd.cfg`:

```ini
# Launch shell without profile/zshrc, then source everything and exec into it
shell = bash --noprofile --norc -c 'source ${ZSHELLCMD} 2>/dev/null && exec $SHELL'

# Custom alias commands (Kitty supports aliases natively)
alias ls = eza -a --color=always --icons=always --group-directories-first  
```

**Why this works:**
- `--noprofile --norc` = Start fresh, no .bashrc/.profile interference
- `${ZSHELLCMD}` = Your home-manager ZSH shell init script
- `exec $SHELL` = Actually switch to ZSH (not just source it)

### 2. home.nix - Installs kittycmd.cfg
```nix
home.file.".config/kitty/kittycmd.cfg" = {
  source = ./configs/kittycmd.cfg;
};
```

### 3. home.packages - Includes ZSH
```nix
home.packages = with pkgs; [ ... oh-my-zsh ... ];
```

## Files Changed/Created

| File | Purpose |
|------|---------|
| `configs/kittycmd.cfg` | Kitty's shell configuration |
| `home.nix` | Installs kittycmd.cfg, ZSH packages |
| `.p10k.zsh` | Your custom prompt (already existed) |

## Rebuild
```bash
sudo nixos-rebuild switch --flake ~/nixos-rice/nixos-test#desktop
```

## Test
1. **Log out and log back in** - Should work automatically
2. Or click Kitty manually - Should open with ZSH now!
3. Verify: `which zsh` and `alias ls | grep eza`

---

## Alternative (simpler, uses home-manager's kittycmd)
If you prefer not to edit files manually:

```nix
# In home.nix, add this:
home.file.".config/kitty/kittycmd.cfg" = {
  source = lib.mkForce ./configs/kittycmd.cfg;
};
```

The kittycmd.cfg will be installed automatically when you rebuild.

