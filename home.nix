{ pkgs, ... }:

{
  # State version matching nixpkgs 26.11
  home.stateVersion = "26.11";

  # ZSH with completion enabled via programs.zsh (modern syntax)
  programs.zsh = {
    enable = true;
    enableCompletion = true;  # explicit: modern home-manager option for ZSH completion
  };
  
  # Oh-My-Zsh configuration via home-manager's omz module (most reliable)
  programs.omz = {
    plugins = [ "git" "sudo" "docker" ];
    theme = "powerlevel10k";
  };

  # ZSH aliases in .zshrc (runs after omz module)
  home.sessionVariables.extraZShInitContent = ''
      # Zoxide (fast path to directories)
      eval "$(zoxide init zsh)"
      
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
