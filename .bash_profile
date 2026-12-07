#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc
. "$HOME/.cargo/env"

# mise activation has to live here rather than in ~/.bashrc: ~/.bashrc returns
# early for non-interactive shells, and /etc/profile assigns PATH outright
# instead of appending, so any login shell (editors, cron, `bash -lc` spawners
# like pi's process tool) starts from the system baseline and loses an
# inherited, fish-only PATH. mise is referenced by absolute path because
# ~/.local/bin is not part of that baseline. Kept last so mise precedes the
# cargo bin dir it prepends above.
eval "$("$HOME/.local/bin/mise" activate bash)"

# dotnet global tools; set in fish by conf.d/dotnet-tools.fish, which no bash
# startup file mirrors.
case ":$PATH:" in
  *":$HOME/.dotnet/tools:"*) ;;
  *) PATH="$PATH:$HOME/.dotnet/tools" ;;
esac
export PATH
