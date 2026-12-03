#!/bin/bash
input=$(cat)

cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // empty')
model=$(echo "$input" | jq -r '.model.display_name // empty')
remaining=$(echo "$input" | jq -r '.context_window.remaining_percentage // empty')
tokens_used=$(echo "$input" | jq -r '.context_window.used_tokens // empty')
tokens_total=$(echo "$input" | jq -r '.context_window.total_tokens // empty')

# ANSI color codes ($'...' syntax for proper escape expansion in printf arguments)
green=$'\033[0;32m'
blue=$'\033[1;34m'
cyan=$'\033[0;36m'
red=$'\033[1;31m'
yellow=$'\033[1;33m'
reset=$'\033[0m'

user=$(whoami)

# Shorten home directory to ~
home="$HOME"
display_dir="${cwd/#$home/~}"

# Git branch info (skip optional locks)
branch=""
if git -C "$cwd" rev-parse --is-inside-work-tree > /dev/null 2>&1; then
    branch=$(git -C "$cwd" symbolic-ref --short HEAD 2>/dev/null || git -C "$cwd" rev-parse --short HEAD 2>/dev/null)
    if [ -n "$branch" ]; then
        has_changes=""
        if git -C "$cwd" ls-files --error-unmatch -m --directory --no-empty-directory -o --exclude-standard ":/*" > /dev/null 2>&1; then
            has_changes=" ${yellow}✗${reset}"
        fi
        branch_part=" ${cyan}(${red}${branch}${has_changes}${cyan})${reset}"
    fi
fi

# Context usage indicator
context_part=""
if [ -n "$remaining" ]; then
    remaining_int=${remaining%.*}
    used_int=$((100 - remaining_int))
    if [ "$used_int" -ge 90 ]; then
        ctx_color="$red"
    elif [ "$used_int" -ge 70 ]; then
        ctx_color="$yellow"
    else
        ctx_color="$cyan"
    fi
    context_part=" ${ctx_color}[ctx using:${used_int}%]${reset}"
fi

# Model part
model_part=""
if [ -n "$model" ]; then
    model_part=" ${cyan}[${model}]${reset}"
fi

printf "${green}%s${reset} ${blue}%s${reset}%s%s%s" \
    "$user" \
    "$display_dir" \
    "$branch_part" \
    "$model_part" \
    "$context_part"
