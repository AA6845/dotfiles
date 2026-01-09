#!/bin/bash
# Python Global Packages für Sinerva Development

PACKAGES=(
    # FastAPI Stack
    "fastapi"
    "uvicorn[standard]"
    "pydantic"
    "python-multipart"
    "python-jose[cryptography]"
    "passlib[bcrypt]"
    "httpx"

    # Database
    "sqlalchemy"
    "asyncpg"
    "alembic"
    "prisma"

    # AI/ML
    "groq"
    "openai"

    # Document Processing
    "PyPDF2"
    "pikepdf"
    "python-docx"
    "openpyxl"
    "pillow"
    "lxml"

    # Dev Tools
    "pytest"
    "pytest-asyncio"
    "black"
    "ruff"
    "python-dotenv"
)

for pkg in "${PACKAGES[@]}"; do
    pkg_name=$(echo "$pkg" | sed 's/\[.*\]//')
    if pip3 show "$pkg_name" &>/dev/null; then
        echo "  ✓ $pkg_name bereits installiert"
    else
        echo "  → Installiere $pkg..."
        pip3 install "$pkg" 2>/dev/null || echo "  ⚠ Konnte $pkg nicht installieren"
    fi
done
