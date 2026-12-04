# Homebrew first: everything below (and ~/.zshrc) expects its tools on PATH.
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# Show fastfetch before ~/.zshrc (avoids P10k instant prompt warning)
if [[ -t 1 ]] && command -v fastfetch >/dev/null 2>&1; then
  fastfetch
fi
