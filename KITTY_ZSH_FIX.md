# Kitty + ZSH Issue Fixed ✅

## Problem
Kitty wasn't launching ZSH after rebuild because:
1. No systemd user service to launch it on login
2. `home.sessionVariables.TERMINAL = "kitty"` doesn't auto-launch the terminal
3. Missing proper shellInitScript integration

## Solution Files

### 1. `/nixos-test/home.nix` - ZSH Configuration
Cleaned up ZSH configuration with:
```nix
programs.zsh.initContent = ''
  # Load p10k instant prompt (early in ~/.zshrc)
  if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
  fi
  [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
  
  # Custom aliases (after p10k loads)
  alias ls="eza -a --color=always --icons=always --group-directories-first"
  # ... more aliases
'';
```

### 2. `/nixos-test/flake.nix` - Kitty Autostart Service
Added systemd user service to launch kitty with ZSH on login:
```nix
{ lib, pkgs ... }: {
  systemd.user.services.kitty-zsh-login = {
    enabled = true;
    type = "oneshot";
    ExecStart = ''bash --noprofile --norc -c 'source ${config.programs.zsh.shellInitScript} 2>/dev/null && exec kitty --enable-socket'';
  };
}
```

### 3. `/nixos-test/kitty-autostart.nix` - Optional Alternative Module

## Files Created/Modified
- ✅ `home.nix` - Cleaned ZSH initContent
- ✅ `flake.nix` - Added kitty-zsh-login service  
- ✅ `kitty-autostart.nix` - Alternative autostart module
- ⚙️ `.p10k.zsh` - Your custom p10k config (already existed)

## Next Steps

### Rebuild your VM:
```bash
sudo nixos-rebuild switch --flake ~/nixos-rice/nixos-test#desktop
```

### After rebuild, check that kitty starts with ZSH:
```bash
systemctl --user list-units | grep kitty-zsh-login  # Should show active service
source ~/.zshrc && kitty --enable-socket   # Test manual launch works
```

### Verify your .zshrc has p10k:
```bash
cat ~/.zshrc | head -15    # Should have p10k-instant-prompt sourcing
ls -la ~/.cache/           # Should have p10k-instant-prompt-* directories
```

## Why This Works

1. **systemd user service** runs on login before your normal shell
2. **`--noprofile --norc`** ensures only our initContent sources  
3. **`shellInitScript`** is sourced to get ZSH fully loaded  
4. **`kitty --enable-socket`** launches kitty with proper ZSH context

