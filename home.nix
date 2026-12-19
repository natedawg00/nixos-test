{ pkgs, ... }:

{
    home.stateVersion = "25.11";

    programs.zsh = {
        enable = true;
        options.enable-complete = true;  # explicit: enable ZSH completion
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;

        # ensure omz/p10k
        oh-my-zsh = {
            enable = true;
            theme = "powerlevel10k";
            plugins = [
                "git"
                "sudo"
                "docker"
            ];
        };

        initContent = ''
            eval "$(zoxide init zsh)"
        '';

        shellAliases = {
            ll = "eza -lah --icons --group-directories-first";
            ls = "eza --icons --group-directories-first";
            cat = "bat";
            rebuild = "sudo nixos-rebuild switch --flake ~/nixos#desktop";
            update = "nix flake update ~/nixos";
        };
    };

    programs.git.enable = true;
    programs.fzf.enable = true;
    programs.zoxide.enable = true;

    home.packages = with pkgs; [
        eza
        bat
        fastfetch
        ripgrep
        fd
        jq
        tree

        zsh-powerlevel10k
        meslo-lgs-nf
    ];

    home.sessionVariables = {
        EDITOR = "nano";
        TERMINAL = "kitty";
    };

    fonts.fontconfig.enable = true;

}






















