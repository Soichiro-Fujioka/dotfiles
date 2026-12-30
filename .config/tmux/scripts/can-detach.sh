#!/usr/bin/env sh
# Return 0 when detaching the given tmux client PID leaves a parent shell or
# outer tmux alive (e.g. popup/nested attach), and 1 when detaching would
# exit the client process directly and close the terminal window.

pid="$1"
[ -n "$pid" ] || exit 1

ppid=$(ps -o ppid= -p "$pid" 2>/dev/null | tr -d ' ')
[ -n "$ppid" ] || exit 1

comm=$(ps -o comm= -p "$ppid" 2>/dev/null | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
comm=${comm##*/}
comm=${comm#-}

case "$comm" in
  fish|bash|zsh|sh|dash|ash|ksh|mksh|tcsh|csh|nu|elvish|pwsh|tmux|tmux:*)
    exit 0
    ;;
  *)
    exit 1
    ;;
esac
