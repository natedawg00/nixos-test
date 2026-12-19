# Kitty with ZSH autostart
{ config, pkgs, lib, ... }:

{
  # Launch kitty + zsh via systemd user service on login
  systemd.user.services.kitty-zsh-login = {
    enabled = true;
    description = "Launch Kitty with ZSH rice";
    type = "oneshot";
    path = [ pkgs.coreutils/bin/bash ];
    serviceConfig = {
      TimeoutStartSec = 10;
      ExecStart = ''\
        bash --noprofile --norc -c '\
          source ${config.programs.zsh.shellInitScript} 2>/dev/null && \
          exec kitty --enable-socket'
      '';
    };
  };

  # Alternative XDG autostart entry (if systemd isn't ideal)
  xdg.desktopEntries.kitty-zsh-autostart = {
    enable = true;
    package = lib.mkIf (pkgs.writeDesktopEntry {
      name = "Kitty ZSH Autostart";
      categories = [ "TerminalEmulator" ];
      executable = ''\
        bash -c '\
          source ${config.programs.zsh.shellInitScript} 2>/dev/null && \
          exec $SHELL'
      '';
    });
  };
}
