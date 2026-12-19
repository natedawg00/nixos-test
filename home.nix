{ pkgs, lib, ... }:

{
  home.stateVersion = "26.11";

  # P10K config file (custom prompt)
  home.file.".p10k.zsh".source = ./.p10k.zsh;

  # ZSH setup - Kitty handles sourcing via kittycmd.cfg
  programs.zsh.initContent = ''
    source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
    [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
  '';

  # Configure Kitty to launch with ZSH
  home.file.".config/kitty/kittycmd.cfg" = {
    source = ./configs/kittycmd.cfg;
  };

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
