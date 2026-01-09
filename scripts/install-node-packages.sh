#!/bin/bash
# Node.js Global Packages

PACKAGES=(
    "@anthropic-ai/claude-code"
)

for pkg in "${PACKAGES[@]}"; do
    if npm list -g "$pkg" &>/dev/null; then
        echo "  ✓ $pkg bereits installiert"
    else
        echo "  → Installiere $pkg..."
        npm install -g "$pkg" 2>/dev/null || echo "  ⚠ Konnte $pkg nicht installieren"
    fi
done
