#!/bin/bash
path="$HOME/.obsidian/Vault/.obsidian/appearance.json"

sed -i "s/.*cssTheme.*/  \"cssTheme\": \"$1 $2 $3\",/" $path
