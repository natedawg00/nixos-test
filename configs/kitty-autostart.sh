#!/bin/bash
# Kitty autostart script - launches kitty with ZSH rice

export SHELLCMD=$ZSHELLCMD
exec $ZSHELLCMD \
  --init=${config.programs.zsh.initScript} \
  --env=$(which zoxide) \
  --shell=/bin/bash
