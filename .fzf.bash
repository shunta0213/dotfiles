# Setup fzf (macOS / Linux)
# ---------
if [[ -d /opt/homebrew/opt/fzf/bin && ! "$PATH" == */opt/homebrew/opt/fzf/bin* ]]; then
  PATH="${PATH:+${PATH}:}/opt/homebrew/opt/fzf/bin"
fi

if [[ $- == *i* ]] && command -v fzf >/dev/null; then
  if fzf --bash >/dev/null 2>&1; then
    # fzf >= 0.48: completion + key bindings
    eval "$(fzf --bash)"
  else
    # older fzf: look for the files shipped by the package
    for _d in /opt/homebrew/opt/fzf/shell /usr/share/fzf /usr/share/doc/fzf/examples; do
      [[ -f $_d/completion.bash ]] && source $_d/completion.bash
      if [[ -f $_d/key-bindings.bash ]]; then
        source $_d/key-bindings.bash
        break
      fi
    done
    unset _d
  fi
fi
