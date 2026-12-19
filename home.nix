{ pkgs, lib, ... }:

{
  # state version matching nixpkgs 26.11
  home.stateVersion = "26.11";

  # declare p10k config
  home.file.".p10k.zsh".source = ./.p10k.zsh;

  # declare fastfetch config
  xdg.configFile."fastfetch/preset-10-aperture.jsonc".source = ./preset-10-aperture.jsonc;

  # ZSH with completion enabled via programs.zsh (modern syntax)
  programs.zsh = {
    enable = true;
    enableCompletion = true;  # explicit: modern home-manager option for ZSH completion
    
    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "sudo"
        "docker"
      ];
    };

    # content to be added to ~/.zshrc
    initContent = lib.mkMerge [
      # make sure p10k instant prompt is loaded first
      (lib.mkBefore ''
        # fastfetch on interactive terminal startup (MUST be above p10k instant prompt)
        if [[ -o interactive ]] && command -v fastfetch >/dev/null 2>&1; then
          fastfetch -c ~/.config/fastfetch/preset-10-aperture.jsonc
        fi

        if [[ -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
          source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
        fi
      '')

      # NOW we load the p10k cfg
      ''
        # p10k source
        source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme

        # zoxide (fast path to directories)
        eval "$(zoxide init zsh)"
        
        # custom aliases for .zshrc
        alias ls="eza -a --color=always --icons=always --group-directories-first"
        alias la="eza -la --color=always --icons=always --group-directories-first"
        alias ll="eza -laimM --color=always --icons=always --group-directories-first"
        alias lt="eza -aT --color=always --icons=always --group-directories-first"
        alias l.="eza -a | grep -e '^\.'"
        alias cat="bat"
      ''
    ];
  };

  # packages needed for the rice
  home.packages = with pkgs;
    [
      eza
      bat
      fastfetch
      ripgrep
      fd
      jq
      tree

      # idk mister pi said this was good rice
      zoxide
      kitty

      zsh-powerlevel10k
      meslo-lgs-nf

      ### omz package (required for omz theme to work)
      ## nvm
      # oh-my-zsh

      ## why in the hell are these here
      # oh-my-zsh-git
      # oh-my-zsh-sudo
      # oh-my-zsh-docker
    ];

  # session variables for Kitty editor
  home.sessionVariables = {
    EDITOR = "nano";
    TERMINAL = "kitty";
  };

  fonts.fontconfig.enable = true;
}
