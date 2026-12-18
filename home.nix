{ pkgs, ... }:

{
    home.stateVersion = "25.11";

    programs.zsh = {
        enable = true;
        enableComplete = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;

        oh-my-zsh = {
            enable = true;
            plugins = [
                "git"
                "sudo"
                "docker"
                "colored-man-pages"
                "command-not-found"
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

    # ensure p10k
    programs.zsh.oh-my-zsh = {
        enable = true;
        theme = "powerlevel10k";
        plugins = [
            "git"
            "sudo"
            "docker"
        ];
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






















