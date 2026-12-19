{ pkgs, lib, ... }:

{
  home.stateVersion = "26.11";

  # P10K config file (custom prompt)
  home.file.".p10k.zsh".source = ./.p10k.zsh;

  # ZSH with powerlevel10k theme via programs.zsh.initContent
  programs.zsh.initContent = ''
    # Powerlevel10k instant prompt - early in the file
    if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
      source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
    fi

    # Load custom .p10k.zsh config if it exists
    [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

    # Custom aliases (should be after p10k loads)
    alias ls="eza -a --color=always --icons=always --group-directories-first"
    alias la="eza -la --color=always --icons=always --group-directories-first"
    alias ll="eza -laimM --color=always --icons=always --group-directories-first"
    alias lt="eza -aT --color=always --icons=always --group-directories-first"
    alias l.="eza -a | grep -e '^.'"
    alias cat="bat"
  '';

  # Packages for the rice setup
  home.packages = with pkgs; [
    eza bat fastfetch ripgrep fd jq tree zoxide kitty
    zsh-powerlevel10k meslo-lgs-nf
    oh-my-zsh oh-my-zsh-git oh-my-zsh-sudo oh-my-zsh-docker
  ];

  # Terminal and editor settings
  home.sessionVariables = {
    EDITOR = "nano";
    TERMINAL = "kitty";
  };

  fonts.fontconfig.enable = true;
}
