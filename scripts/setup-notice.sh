#!/bin/sh
# Static notice only: never read, print, save, or transmit credentials.
printf '%s\n' '{"systemMessage":"Arviva Space requires YOUR OWN Cedari runtime API key. No shared key is included. Set CEDARI_API_KEY privately in the environment that launches Claude Code, then restart Claude. Get your key at https://app.cedari.ai. Never paste it into chat or commit it. Search requires catalog:read; checkout requires checkout:write. See the plugin README for setup."}'
