#!/usr/bin/env bash
input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name // "Unknown"')
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // "?"')
dir=$(basename "$cwd")

used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
total_tokens=$(echo "$input" | jq -r '.context_window.total_input_tokens // empty')
ctx_size=$(echo "$input" | jq -r '.context_window.context_window_size // empty')
effort=$(echo "$input" | jq -r '.effort.level // empty')

# ANSI color codes
cyan='\033[0;36m'
yellow='\033[0;33m'
green='\033[0;32m'
red='\033[0;31m'
magenta='\033[0;35m'
reset='\033[0m'
dim='\033[2m'

# Determine context color and info string
ctx_info=""
ctx_color="$green"
if [ -n "$used_pct" ]; then
    used_pct_int=$(printf "%.0f" "$used_pct")
    if [ "$used_pct_int" -ge 80 ]; then
        ctx_color="$red"
    elif [ "$used_pct_int" -ge 50 ]; then
        ctx_color="$yellow"
    fi
    ctx_info="ctx:${used_pct_int}%"
    if [ -n "$total_tokens" ] && [ -n "$ctx_size" ] && [ "$ctx_size" -gt 0 ] 2>/dev/null; then
        used_k=$(awk "BEGIN {printf \"%.0fk\", $total_tokens/1000}")
        total_k=$(awk "BEGIN {printf \"%.0fk\", $ctx_size/1000}")
        ctx_info="ctx:${used_pct_int}% (${used_k}/${total_k})"
    fi
fi

# Compose status line
printf "${cyan}%s${reset} ${dim}|${reset} ${yellow}%s${reset}" "$model" "$dir"
if [ -n "$ctx_info" ]; then
    printf " ${dim}|${reset} ${ctx_color}%s${reset}" "$ctx_info"
fi
if [ -n "$effort" ]; then
    printf " ${dim}|${reset} ${magenta}eff:%s${reset}" "$effort"
fi
printf '\n'
