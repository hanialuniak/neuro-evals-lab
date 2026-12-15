#!/bin/bash
# Runs once when a new codespace is created. Takes 2-4 minutes.
set -e
pip install --upgrade pip
pip install uv
pip install -r requirements.txt
uv tool install harbor
grep -q 'HOME/.local/bin' ~/.bashrc || echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
mkdir -p data results notebooks sim tasks
[ -f LEARNING_LOG.md ] || printf "# Learning log\n\n" > LEARNING_LOG.md
echo "Done. Open a new terminal and check:"
echo "  python --version && inspect --version && harbor --help | head -3 && docker --version"
