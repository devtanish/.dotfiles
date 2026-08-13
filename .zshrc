
# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load.
ZSH_THEME="robbyrussell"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[0;37m'
BOLD='\033[1m'
DIM='\033[2m'
BLINK='\033[5m'
RESET='\033[0m'

# System Information Functions (changed from aliases to functions for proper execution)
get_user() { whoami; }
get_hostname() { hostname; }
get_kernel() { uname -r; }
get_uptime() { uptime -p | sed "s/up //g"; }
get_shell_name() { basename "$SHELL"; }
get_local_ip() { hostname -I | awk '{print $1}'; }
get_packages() {
  if command -v dpkg >/dev/null 2>&1; then
    dpkg -l | grep "^ii" | wc -l
  else
    echo "N/A"
  fi
}
get_memory() { free -h | awk "/^Mem:/ {print \$3 \" / \" \$2}"; }
get_cpu() { lscpu | awk -F: "/Model name/ {print \$2}" | xargs; }

# IP Address Aliases (keep these for manual use)
alias IPV4='echo "🌐 IPv4 Address: $(ip -4 addr show scope global | awk '\''/inet / {print $2}'\'' | cut -d/ -f1 | head -n 1)"'
alias IPV6='echo "🌐 IPv6 Address: $(ip -6 addr show scope global | awk '\''/inet6 / {print $2}'\'' | cut -d/ -f1 | head -n 1)"'
alias ALLIPV4='echo "🌐 All IPv4 Addresses:"; ip -4 addr show scope global | awk '\''/inet / {print "  " $2}'\'' | cut -d/ -f1'
alias ALLIPV6='echo "🌐 All IPv6 Addresses:"; ip -6 addr show scope global | awk '\''/inet6 / {print "  " $2}'\'' | cut -d/ -f1'
alias IP='echo "🌐 All IP Addresses:"; echo "IPv4:"; ip -4 addr show scope global | awk '\''/inet / {print "  " $2}'\'' | cut -d/ -f1; echo "IPv6:"; ip -6 addr show scope global | awk '\''/inet6 / {print "  " $2}'\'' | cut -d/ -f1'
alias LOCALIP='echo "🏠 Local IP: $(hostname -I | awk '\''{print $1}'\'')"'
alias PUBLICIP='echo "🌍 Public IP: $(curl -s ifconfig.me)"'
alias GPU='radeontop'
alias RAM='free -h'
alias CPU='lscpu'
alias obsidian='./Downloads/Obsidian-1.12.7.AppImage --no-sandbox'
alias ubanto='lsb_release -a'
alias python='python3'
alias pip='pip3'
``
# Typing effect function
type_text() {
    text="$1"
    delay=${2:-0.02}
    for ((i=0; i<${#text}; i++)); do
        echo -n "${text:$i:1}"
        sleep $delay
    done
    echo
}

# --- Make Ctrl+Backspace delete the previous word ---
bindkey '^H' backward-kill-word

# Clear screen
clear

# Skull ASCII Art with glitch effect
echo -e "${GREEN}${BOLD}"
echo -e "${RESET}"

# Get system information
USER_VAR=$(get_user)
HOSTNAME_VAR=$(get_hostname)
LOCAL_IP=$(get_local_ip)
SHELL_VAR=$(get_shell_name)
KERNEL_VAR=$(get_kernel)
UPTIME_VAR=$(get_uptime)
PACKAGES_VAR=$(get_packages)
MEMORY_VAR=$(get_memory)

# Glitch effect banner
echo -e "${RED}${BOLD}    ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓${RESET}"
echo -e "${GREEN}${BOLD}    ███████╗███████╗ ██████╗  ██████╗██╗████████╗██╗   ██╗${RESET}"
echo -e "${GREEN}${BOLD}    ██╔════╝██╔════╝██╔═══██╗██╔════╝██║╚══██╔══╝╚██╗ ██╔╝${RESET}"
echo -e "${GREEN}${BOLD}    █████╗  ███████╗██║   ██║██║     ██║   ██║    ╚████╔╝ ${RESET}"
echo -e "${GREEN}${BOLD}    ██╔══╝  ╚════██║██║   ██║██║     ██║   ██║     ╚██╔╝  ${RESET}"
echo -e "${GREEN}${BOLD}    ██║     ███████║╚██████╔╝╚██████╗██║   ██║      ██║   ${RESET}"
echo -e "${GREEN}${BOLD}    ╚═╝     ╚══════╝ ╚═════╝  ╚═════╝╚═╝   ╚═╝      ╚═╝   ${RESET}"
echo -e "${RED}${BOLD}    ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓${RESET}"
echo ""

printf "${CYAN}%-13s${RESET}: ${DIM}%-40s${RESET}${RESET}\n" "IP Address" "$LOCAL_IP"
printf "${CYAN}%-13s${RESET}: ${DIM}%-40s${RESET}${RESET}\n" "Memory" "$MEMORY_VAR"

# Animated loading messages
echo -e "${DIM}${GREEN}[${RESET}${BLINK}${GREEN}*${RESET}${DIM}${GREEN}]${RESET} ${CYAN}Initializing neural interface...${RESET}"
sleep 0.1
echo -e "${DIM}${GREEN}[${RESET}${GREEN}✓${RESET}${DIM}${GREEN}]${RESET} ${GREEN}Connection established${RESET}"
sleep 0.1
echo -e "${DIM}${GREEN}[${RESET}${BLINK}${GREEN}*${RESET}${DIM}${GREEN}]${RESET} ${CYAN}Loading encryption keys...${RESET}"
sleep 0.1
echo -e "${DIM}${GREEN}[${RESET}${GREEN}✓${RESET}${DIM}${GREEN}]${RESET} ${GREEN}Security protocols activated${RESET}"
sleep 0.1
echo -e "${DIM}${GREEN}[${RESET}${BLINK}${GREEN}*${RESET}${DIM}${GREEN}]${RESET} ${CYAN}Bypassing firewall...${RESET}"
sleep 0.1
echo -e "${DIM}${GREEN}[${RESET}${GREEN}✓${RESET}${DIM}${GREEN}]${RESET} ${GREEN}Access granted${RESET}"
echo ""

# # System info in hacker style with proper alignment
# echo -e "${RED}${BOLD}    ╔══════════════════════════════════════════════════════════════╗${RESET}"
# echo -e "${RED}${BOLD}    ║${RESET}  ${YELLOW}${BOLD}>>> SYSTEM INFILTRATION REPORT <<<${RESET}                          ${RED}${BOLD}║${RESET}"
# echo -e "${RED}${BOLD}    ╠══════════════════════════════════════════════════════════════╣${RESET}"
# echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}┌─[${RESET}${GREEN}${BOLD}TARGET INFO${RESET}${DIM}]${RESET}                                             ${RED}${BOLD}║${RESET}"

# # Properly formatted lines with fixed width
# printf "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}%-13s${RESET}: ${WHITE}${BOLD}%-40s${RESET}${RED}${BOLD}║${RESET}\n" "User ID" "$USER_VAR"
# printf "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}%-13s${RESET}: ${WHITE}${BOLD}%-40s${RESET}${RED}${BOLD}║${RESET}\n" "Hostname" "$HOSTNAME_VAR"
# printf "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}%-13s${RESET}: ${WHITE}${BOLD}%-40s${RESET}${RED}${BOLD}║${RESET}\n" "IP Address" "$LOCAL_IP"
# printf "${RED}${BOLD}    ║${RESET}  ${DIM}└──>${RESET} ${CYAN}%-13s${RESET}: ${WHITE}${BOLD}%-40s${RESET}${RED}${BOLD}║${RESET}\n" "Shell" "$SHELL_VAR"

# echo -e "${RED}${BOLD}    ║${RESET}                                                              ${RED}${BOLD}║${RESET}"
# echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}┌─[${RESET}${GREEN}${BOLD}SYSTEM STATUS${RESET}${DIM}]${RESET}                                           ${RED}${BOLD}║${RESET}"

# printf "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}%-13s${RESET}: ${WHITE}%-40s${RESET}${RED}${BOLD}║${RESET}\n" "Kernel" "$KERNEL_VAR"
# printf "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}%-13s${RESET}: ${WHITE}%-40s${RESET}${RED}${BOLD}║${RESET}\n" "Uptime" "$UPTIME_VAR"
# printf "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}%-13s${RESET}: ${WHITE}%-40s${RESET}${RED}${BOLD}║${RESET}\n" "Packages" "$PACKAGES_VAR"
# printf "${RED}${BOLD}    ║${RESET}  ${DIM}└──>${RESET} ${CYAN}%-13s${RESET}: ${WHITE}%-40s${RESET}${RED}${BOLD}║${RESET}\n" "Memory" "$MEMORY_VAR"

# echo -e "${RED}${BOLD}    ╠══════════════════════════════════════════════════════════════╣${RESET}"
# echo -e "${RED}${BOLD}    ║${RESET}  ${GREEN}${BOLD}[✓]${RESET} ${GREEN}STATUS: ${BOLD}ONLINE${RESET} ${DIM}|${RESET} ${GREEN}SECURE${RESET} ${DIM}|${RESET} ${GREEN}READY FOR COMMANDS${RESET}            ${RED}${BOLD}║${RESET}"
# echo -e "${RED}${BOLD}    ╚══════════════════════════════════════════════════════════════╝${RESET}"
# echo ""

# Random hacker quote
# quotes=(
#     "The only truly secure system is one that is powered off."
#     "In a world of locked doors, the man with the key is king."
#     "Hack the planet!"
#     "Access granted. Welcome to the machine."
#     "The quieter you become, the more you are able to hear."
#     "There is no security on this earth. Only opportunity."
# )
# random_quote=${quotes[$RANDOM % ${#quotes[@]}]}
# echo -e "${DIM}${YELLOW}    「${RESET}${YELLOW} $random_quote ${RESET}${DIM}${YELLOW}」${RESET}"
# echo ""

# # Blinking prompt indicator
# echo -e "${GREEN}${BOLD}    [${RESET}${BLINK}${RED}●${RESET}${GREEN}${BOLD}]${RESET} ${WHITE}Awaiting commands...${RESET}"
# echo ""

# Environment Variables
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools

# Nvim
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"

# Enable plugins
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# Set up autosuggestions highlight color
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=240'

# Preferred editor for local and remote sessions
export EDITOR='nano'

# Add your custom aliases here
alias tx='tmux -f /home/frost/.config/tmux/tmux.conf'
alias ll='ls -la'
alias gs='git status'
alias c='clear'
alias nd='bun run dev'
alias gp='git push origin'
alias gl='git log'
alias raya='code client/client-souvik/ && cd client/client-souvik/'
alias vim-raya='nvim client/client-souvik/ '
alias cd-raya='cd client/client-souvik/'
alias pinokio='/opt/Pinokio/pinokio'

# Tmux aliases here
alias e='exit'
alias tkill='tmux kill-session -t'
alias tkill-all='tmux kill-session -a -t '
alias ta='tmux attach -t'
alias tl='tmux list-sessions'
alias tn='tmux new -s'
alias anaconda='conda activate base && anaconda-navigator'

# Use modern ls with color
export CLICOLOR=1

# Fix PATH if needed
export PATH="$HOME/bin:/usr/local/bin:$PATH"

# Load syntax highlighting if installed
if [[ -r ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# zsh-autosuggestions (should already be loaded via plugin, but double check)
if [[ -r ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# bun completions
[ -s "/home/frost/.bun/_bun" ] && source "/home/frost/.bun/_bun"

# pnpm
export PNPM_HOME="/home/frost/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
# Created by `pipx` on 2025-10-26 06:17:24
export PATH="$PATH:/home/frost/.local/bin"

# opencode
export PATH=/home/frost/.opencode/bin:$PATH
. "/home/frost/.deno/env"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/frost/.lmstudio/bin"
# End of LM Studio CLI section


# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/frost/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/frost/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/home/frost/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/home/frost/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Added by Helix CLI installer
export PATH="$HOME/.local/bin:$PATH"
