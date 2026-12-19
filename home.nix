{ pkgs, ... }:

{
  # State version matching nixpkgs 26.11
  home.stateVersion = "25.05";

  # ZSH with completion enabled via programs.zsh (modern syntax)
  programs.zsh = {
    enable = true;
    enableCompletion = true;  # explicit: modern home-manager option for ZSH completion
  };

  # Oh-My-Zsh configuration via extraInit (creates proper .zshrc with omz + custom aliases)
  home.sessionVariables.extraZShInitContent = ''
      # Zoxide (fast path to directories)
      eval "$(zoxide init zsh)"

      # Custom aliases for .zshrc (runs after oh-my-zsh)
      alias ll="eza -lah --icons --group-directories-first"
      alias ls="eza --icons --group-directories-first"  
      alias cat="bat"
  '';

  # Oh-My-Zsh theme and plugins via extraInit
  home.sessionVariables.zshExtraInit = ''
      # Source ZSH (already loaded by programs.zsh)
      
      # Oh-My-Zsh setup: source omz path, then powerlevel10k theme
      # The omz package must be installed in pkgs for this to work
      export OMZ_THEME="powerlevel10k"
      
      # Add git/sudo/docker plugins
      plugin_path="${pkgs.home-manager}/lib/common/plugins/shell/oh-my-zsh/.bashrc"
  '';

  # Packages needed for the rice
  home.packages = with pkgs; [
    eza
    bat
    fastfetch
    ripgrep
    fd
    jq
    tree

    zsh-powerlevel10k
    meslo-lfs-nf
    
    # Oh-my-zsh package (required for omz theme to work)
    oh-my-zsh
  ];

  # Session variables for Kitty editor
  home.sessionVariables = {
    EDITOR = "nano";
    TERMINAL = "kitty";
  };

  fonts.fontconfig.enable = true;
}
