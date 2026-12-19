{ pkgs, ... }:

{
  # State version matching nixpkgs 26.11
  home.stateVersion = "26.11";

  # ZSH with completion enabled via programs.zsh (modern syntax)
  programs.zsh = {
    enable = true;
    enableCompletion = true;  # explicit: modern home-manager option for ZSH completion

    # Create .zshrc with omz theme + plugins + aliases
    extraInit = ''
        # Zoxide (fast path to directories)
        eval "$(zoxide init zsh)"

        # Oh-My-Zsh setup: source omz path, then powerlevel10k theme
        # The omz package must be installed in pkgs for this to work
        export OMZ_THEME="powerlevel10k"

        # Enable git/sudo/docker plugins
        plugin_path="$ZSH/oh-my-zsh/custom/plugins"
    '';
  };

  # ZSH aliases in .zshrc (runs after omz module)
  home.sessionVariables.extraZShInitContent = ''
      # Custom aliases for .zshrc
      alias ll="eza -lah --icons --group-directories-first"
      alias ls="eza --icons --group-directories-first"  
      alias cat="bat"
  '';

  # Packages needed for the rice
  home.packages = with pkgs;
    [
      eza
      bat
      fastfetch
      ripgrep
      fd
      jq
      tree

      zsh-powerlevel10k
      meslo-lgs-nf

      # Oh-my-zsh package (required for omz theme to work)
      oh-my-zsh
      oh-my-zsh-git
      oh-my-zsh-sudo
      oh-my-zsh-docker
    ];

  # Session variables for Kitty editor
  home.sessionVariables = {
    EDITOR = "nano";
    TERMINAL = "kitty";
  };

  fonts.fontconfig.enable = true;
}
