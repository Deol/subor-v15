#!/bin/bash
mkdir -p "$HOME/Library/Application Support/MesenCE"
cat > "$HOME/Library/Application Support/MesenCE/settings.json" <<'JSON'
{"Version":"2.2.0","ConfigUpgrade":5,"Debug":{"ScriptWindow":{"AllowIoOsAccess":true,"AllowNetworkAccess":false,"ScriptTimeout":30}}}
JSON
echo "Mesen config preset (skips first-run wizard, enables Lua file IO)"
