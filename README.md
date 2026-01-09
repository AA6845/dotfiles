# Dotfiles - Sinerva Dev Mac

Idempotentes Setup für einen neuen Mac mit allen Tools für die Sinerva-Entwicklung.

## Quick Start

```bash
git clone https://github.com/AA6845/dotfiles
cd dotfiles
./setup.sh
```

## Was wird installiert?

### Homebrew Pakete
- **CLI:** git, gh, jq, wget, curl, sshpass
- **Dev:** node, python@3.13, docker, docker-compose
- **DB:** mongodb-community
- **Apps:** VS Code, iTerm2, Docker Desktop, LibreOffice

### Konfigurationen
- `.zshrc` - Shell mit Aliases und Funktionen
- `.gitconfig` - Git mit LFS und nützlichen Aliases

### Python Pakete
FastAPI, SQLAlchemy, Pydantic, Document Processing Tools, etc.

### Node Pakete
- Claude Code CLI

## Struktur

```
dotfiles/
├── setup.sh              # Hauptscript
├── Brewfile              # Homebrew Pakete
├── configs/
│   ├── .zshrc            # Shell Config
│   └── .gitconfig        # Git Config
└── scripts/
    ├── install-node-packages.sh
    └── install-python-packages.sh
```

## Nützliche Aliases

| Alias | Beschreibung |
|-------|--------------|
| `sinerva` | cd zu ~/Desktop/sinerva-clean |
| `sinerva-web` | Frontend starten |
| `sinerva-api` | Backend starten |
| `sinerva-deploy` | Deploy zum Server |
| `gacp "msg"` | git add, commit, push |
| `mkvenv` | Python venv erstellen |

## Nach dem Setup

1. Terminal neu starten
2. `gh auth login` - GitHub authentifizieren
3. Docker Desktop starten
4. Sinerva Repo klonen
