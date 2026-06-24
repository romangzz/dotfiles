if status is-interactive
# Commands to run in interactive sessions can go here
end

# Homebrew
if test -d /opt/homebrew
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    eval "$(/usr/local/bin/brew shellenv)"
end

# Starship
starship init fish | source

# Env variables
set -gx GOPRIVATE "gitlab.com/iobuilders/*"
set -gx PNPM_HOME "/Users/roman/Library/pnpm"
fish_add_path "$PNPM_HOME"
fish_add_path "$HOME/.local/share/solana/install/active_release/bin"
set -gx SDKMAN_DIR "$HOME/.sdkman"
set -gx NVM_DIR "$HOME/.nvm"

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

# opencode
fish_add_path /Users/roman/.opencode/bin

# pnpm
set -gx PNPM_HOME "/Users/roman/Library/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end
/Users/roman/.local/bin/mise activate fish | source
/Users/roman/.local/bin/mise activate fish | source
/Users/roman/.local/bin/mise activate fish | source
export PATH="$HOME/.local/bin:$PATH"

set -gx ASSETO_KMS_ACCESS_KEY "test"
set -gx ASSETO_KMS_SECRET_KEY "test"

alias ...="cd ../.."
alias gs="git status"
alias gc="git commit"
alias gr="git rebase"
alias ga="git add"
alias gpf="git push --force-with-lease"

