# ------------------------------------------------------------------------------
# SHARED ENVIRONMENT & SECRETS (see ~/.config/shell)
# ------------------------------------------------------------------------------
source ~/.config/shell/env.sh
if test -r ~/.config/shell/secrets.sh
    source ~/.config/shell/secrets.sh
end

# Homebrew initialization (Apple Silicon)
if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv fish | source
end

# Canonical PATH hierarchy (.local/bin > pnpm > python > homebrew > system)
fish_add_path -g -P -p --move $HOME/.local/bin $PNPM_HOME /opt/homebrew/opt/python@3.15/libexec/bin

# ------------------------------------------------------------------------------
# INTERACTIVE ONLY (Prompt & Aliases)
# ------------------------------------------------------------------------------
if status is-interactive
    set -g fish_greeting

    function starship_transient_prompt_func
        echo -n -e "\e[1;37m \e[0m"
    end
    if type -q starship
        starship init fish | source
        enable_transience
    end

    source ~/.config/shell/aliases.sh
end
