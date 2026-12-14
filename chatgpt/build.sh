#!/bin/sh
# Builds the ZIP to upload at platform.openai.com/plugins.
# Usage: DEMO_URL=https://... ./build.sh   (the demo video link is required by review)
set -eu
cd "$(dirname "$0")"
: "${DEMO_URL:?set DEMO_URL to the demo video link}"
rm -rf ../dist/chatgpt && mkdir -p ../dist/chatgpt
cp -R mcp.json skills assets ../dist/chatgpt/
sed "s#__DEMO_URL__#$DEMO_URL#" plugin.json > ../dist/chatgpt/plugin.json
(cd ../dist/chatgpt && rm -f ../myymi-chatgpt.zip && zip -qr ../myymi-chatgpt.zip plugin.json mcp.json skills assets)
echo "built dist/myymi-chatgpt.zip"
