#!/bin/bash
#
# Dotfiles Setup - Idempotentes Mac Setup für Sinerva Development
#
# Verwendung:
#   git clone https://github.com/AA6845/dotfiles
#   cd dotfiles
#   ./setup.sh
#

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Farben
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[OK]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

echo ""
echo "╔════════════════════════════════════════╗"
echo "║   Dotfiles Setup - Sinerva Dev Mac     ║"
echo "╚════════════════════════════════════════╝"
echo ""

# ============================================
# 1. Xcode Command Line Tools
# ============================================
log_info "Prüfe Xcode Command Line Tools..."
if ! xcode-select -p &>/dev/null; then
    log_info "Installiere Xcode Command Line Tools..."
    xcode-select --install
    echo ""
    log_warn "Bitte warte bis die Installation abgeschlossen ist."
    log_warn "Danach erneut ausführen: ./setup.sh"
    exit 0
fi
log_success "Xcode Command Line Tools installiert"

# ============================================
# 2. Homebrew
# ============================================
log_info "Prüfe Homebrew..."
if ! command -v brew &>/dev/null; then
    log_info "Installiere Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Apple Silicon PATH
    if [[ $(uname -m) == "arm64" ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
fi
log_success "Homebrew installiert"

# ============================================
# 3. Brewfile
# ============================================
log_info "Installiere Homebrew Pakete..."
brew bundle --file="$DOTFILES_DIR/Brewfile" || true
log_success "Homebrew Pakete installiert"

# ============================================
# 4. Symlink Configs
# ============================================
log_info "Verlinke Konfigurationsdateien..."

link_file() {
    local src="$1"
    local dest="$2"

    if [[ -L "$dest" ]]; then
        rm "$dest"
    elif [[ -f "$dest" ]]; then
        mv "$dest" "${dest}.backup.$(date +%Y%m%d)"
        log_warn "Backup erstellt: ${dest}.backup"
    fi

    ln -s "$src" "$dest"
    log_success "Verlinkt: $dest -> $src"
}

link_file "$DOTFILES_DIR/configs/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/configs/.gitconfig" "$HOME/.gitconfig"

# ============================================
# 5. Git LFS
# ============================================
log_info "Initialisiere Git LFS..."
git lfs install &>/dev/null || true
log_success "Git LFS initialisiert"

# ============================================
# 6. Node.js Global Packages
# ============================================
log_info "Installiere globale npm Pakete..."
source "$DOTFILES_DIR/scripts/install-node-packages.sh"

# ============================================
# 7. Python Packages
# ============================================
log_info "Installiere Python Pakete..."
source "$DOTFILES_DIR/scripts/install-python-packages.sh"

# ============================================
# 8. Projektverzeichnisse
# ============================================
log_info "Erstelle Projektverzeichnisse..."
mkdir -p "$HOME/Desktop/sinerva-clean"/{web,api}
mkdir -p "$HOME/Desktop/sinerva-server-backup"
log_success "Verzeichnisse erstellt"

# ============================================
# 9. Services starten
# ============================================
log_info "Starte Services..."

# MongoDB
if brew services list | grep -q "mongodb-community"; then
    brew services start mongodb/brew/mongodb-community 2>/dev/null || true
    log_success "MongoDB gestartet"
fi

# ============================================
# Zusammenfassung
# ============================================
echo ""
echo "╔════════════════════════════════════════╗"
echo "║         Setup abgeschlossen!           ║"
echo "╚════════════════════════════════════════╝"
echo ""
echo "Installiert:"
echo "  • Homebrew Pakete: $(brew list --formula | wc -l | tr -d ' ') formulas, $(brew list --cask | wc -l | tr -d ' ') casks"
echo "  • Node.js: $(node -v 2>/dev/null || echo 'n/a')"
echo "  • Python: $(python3 --version 2>&1 | cut -d' ' -f2)"
echo ""
echo "Nächste Schritte:"
echo "  1. Terminal neu starten oder: source ~/.zshrc"
echo "  2. GitHub CLI: gh auth login"
echo "  3. Docker Desktop starten"
echo ""
log_success "Fertig!"
