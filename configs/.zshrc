# ==========================================
# Sinerva Dev Environment - .zshrc
# ==========================================

# Homebrew (Apple Silicon)
if [[ $(uname -m) == "arm64" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# ==========================================
# Aliases
# ==========================================

# General
alias ll='ls -la'
alias la='ls -A'
alias ..='cd ..'
alias ...='cd ../..'
alias c='clear'

# Python
alias python=python3
alias pip=pip3

# Git
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline -10'
alias gd='git diff'

# Docker
alias dc='docker-compose'
alias dps='docker ps'
alias dlog='docker logs -f'
alias dprune='docker system prune -af'

# ==========================================
# Sinerva Shortcuts
# ==========================================

alias sinerva='cd ~/Desktop/sinerva-clean'
alias sinerva-web='cd ~/Desktop/sinerva-clean/web && npm run dev'
alias sinerva-api='cd ~/Desktop/sinerva-clean/api && source venv/bin/activate && uvicorn app.main:app --reload'
alias sinerva-deploy='cd ~/Desktop/sinerva-server-backup && git add . && git commit -m "Update" && git push'

# ==========================================
# Functions
# ==========================================

# Schnell neues Python venv erstellen
mkvenv() {
    python3 -m venv venv
    source venv/bin/activate
    pip install --upgrade pip
    [[ -f requirements.txt ]] && pip install -r requirements.txt
    echo "Virtual environment erstellt und aktiviert"
}

# Git add, commit, push in einem
gacp() {
    git add .
    git commit -m "$1"
    git push
}

# Docker Container Shell
dsh() {
    docker exec -it "$1" /bin/sh
}

# ==========================================
# Path
# ==========================================

export PATH="$HOME/.local/bin:$PATH"

# ==========================================
# Editor
# ==========================================

export EDITOR="code"
export VISUAL="code"
