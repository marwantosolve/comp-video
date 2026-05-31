#!/bin/bash
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
#  comp Installer
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

set -euo pipefail

BIN_DIR="$HOME/.local/bin"
SCRIPT_SRC="$(dirname "$(readlink -f "$0")")/comp"

echo ""
echo "  ╔═══════════════════════════════════════════════════════╗"
echo "  ║                comp installer tool                    ║"
echo "  ╚═══════════════════════════════════════════════════════╝"
echo ""

# Ensure directory exists
mkdir -p "$BIN_DIR"

# Copy or symlink the script
echo "  📦 Copying comp to $BIN_DIR/comp..."
cp "$SCRIPT_SRC" "$BIN_DIR/comp"
chmod +x "$BIN_DIR/comp"

echo "  ✅ comp has been successfully installed!"
echo ""

# Verify if PATH includes BIN_DIR
if [[ ":$PATH:" == *":$BIN_DIR:"* ]]; then
    echo "  🎉 Success! $BIN_DIR is already in your PATH."
    echo "  🚀 You can now run 'comp --help' anywhere!"
else
    echo "  ⚠️  Note: $BIN_DIR is not yet in your PATH."
    echo "     To run 'comp' from anywhere, add this to your ~/.bashrc or ~/.zshrc:"
    echo ""
    echo "     export PATH=\"\$HOME/.local/bin:\$PATH\""
    echo ""
    echo "     Then run 'source ~/.bashrc' or 'source ~/.zshrc' to apply it."
fi
echo ""
