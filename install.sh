#!/bin/bash
# Install autoresearch skill for OpenClaw
echo "Installing autoresearch skill..."
pip install autoevolve 2>/dev/null || pip3 install autoevolve
echo "✅ autoresearch skill installed"
echo "Tell your agent: 'Read the autoresearch skill and start experimenting'"
