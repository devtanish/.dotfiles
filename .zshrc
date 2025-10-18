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

# Get system info
USER=$(whoami)
HOSTNAME=$(hostname)
KERNEL=$(uname -r)
UPTIME=$(uptime -p | sed 's/up //')
SHELL_NAME=$(basename "$SHELL")
IP=$(hostname -I | awk '{print $1}')
PACKAGES=$(pacman -Q 2>/dev/null | wc -l || dpkg -l 2>/dev/null | wc -l || echo "N/A")
MEMORY=$(free -h | awk '/^Mem:/ {print $3 " / " $2}')
CPU=$(lscpu | grep "Model name" | cut -d ':' -f2 | xargs)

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

# Clear screen
clear

# Skull ASCII Art with glitch effect
echo -e "${GREEN}${BOLD}"
echo -e "${RESET}"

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

# Animated loading messages
echo -e "${DIM}${GREEN}[${RESET}${BLINK}${GREEN}*${RESET}${DIM}${GREEN}]${RESET} ${CYAN}Initializing neural interface...${RESET}"
sleep 0.3
echo -e "${DIM}${GREEN}[${RESET}${GREEN}✓${RESET}${DIM}${GREEN}]${RESET} ${GREEN}Connection established${RESET}"
sleep 0.2
echo -e "${DIM}${GREEN}[${RESET}${BLINK}${GREEN}*${RESET}${DIM}${GREEN}]${RESET} ${CYAN}Loading encryption keys...${RESET}"
sleep 0.3
echo -e "${DIM}${GREEN}[${RESET}${GREEN}✓${RESET}${DIM}${GREEN}]${RESET} ${GREEN}Security protocols activated${RESET}"
sleep 0.2
echo -e "${DIM}${GREEN}[${RESET}${BLINK}${GREEN}*${RESET}${DIM}${GREEN}]${RESET} ${CYAN}Bypassing firewall...${RESET}"
sleep 0.3
echo -e "${DIM}${GREEN}[${RESET}${GREEN}✓${RESET}${DIM}${GREEN}]${RESET} ${GREEN}Access granted${RESET}"
echo ""

# System info in hacker style
echo -e "${RED}${BOLD}    ╔══════════════════════════════════════════════════════════════╗${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${YELLOW}${BOLD}>>> SYSTEM INFILTRATION REPORT <<<${RESET}                          ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ╠══════════════════════════════════════════════════════════════╣${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}┌─[${RESET}${GREEN}${BOLD}TARGET INFO${RESET}${DIM}]${RESET}                                             ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}User ID${RESET}      : ${WHITE}${BOLD}$USER${RESET}                                   ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}Hostname${RESET}     : ${WHITE}${BOLD}$HOSTNAME${RESET}                                ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}IP Address${RESET}   : ${WHITE}${BOLD}$IP${RESET}                           ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}└──>${RESET} ${CYAN}Shell${RESET}        : ${WHITE}${BOLD}$SHELL_NAME${RESET}                                     ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}                                                              ${RED}${BOLD}║${RESET}"          
echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}┌─[${RESET}${GREEN}${BOLD}SYSTEM STATUS${RESET}${DIM}]${RESET}                                           ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}Kernel${RESET}       : ${WHITE}$KERNEL${RESET}                       ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}Uptime${RESET}       : ${WHITE}$UPTIME${RESET}                    ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}├──>${RESET} ${CYAN}Packages${RESET}     : ${WHITE}$PACKAGES${RESET}                                       ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${DIM}└──>${RESET} ${CYAN}Memory${RESET}       : ${WHITE}$MEMORY${RESET}                            ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ╠══════════════════════════════════════════════════════════════╣${RESET}"
echo -e "${RED}${BOLD}    ║${RESET}  ${GREEN}${BOLD}[✓]${RESET} ${GREEN}STATUS: ${BOLD}ONLINE${RESET} ${DIM}|${RESET} ${GREEN}SECURE${RESET} ${DIM}|${RESET} ${GREEN}READY FOR COMMANDS${RESET}            ${RED}${BOLD}║${RESET}"
echo -e "${RED}${BOLD}    ╚══════════════════════════════════════════════════════════════╝${RESET}"
echo ""

# Random hacker quote
quotes=(
    "The only truly secure system is one that is powered off."
    "In a world of locked doors, the man with the key is king."
    "Hack the planet!"
    "Access granted. Welcome to the machine."
    "The quieter you become, the more you are able to hear."
    "There is no security on this earth. Only opportunity."
)
random_quote=${quotes[$RANDOM % ${#quotes[@]}]}
echo -e "${DIM}${YELLOW}    「${RESET}${YELLOW} $random_quote ${RESET}${DIM}${YELLOW}」${RESET}"
echo ""

# Blinking prompt indicator
echo -e "${GREEN}${BOLD}    [${RESET}${BLINK}${RED}●${RESET}${GREEN}${BOLD} ]${RESET} ${WHITE}Awaiting commands...${RESET}"
echo ""


# Uncomment to disable automatic updates
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools

# DISABLE_AUTO_UPDATE="true"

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

# used to open Client Project in vscode and cd into it
# alias raya='code client/client-souvik/ && cd client/client-souvik/'
# alias vim-raya='nvim client/client-souvik/ '
# alias cd-raya='cd client/client-souvik/'


#Tmux aliases here
alias e='exit'
alias tkill='tmux kill-session -t'
alias tkill-all='tmux kill-session -a -t '
alias ta='tmux attach -t'
alias tl='tmux list-sessions'
alias tn='tmux new -s'

# Use modern ls with color
export CLICOLOR=1

# Fix PATH if needed
export PATH="$HOME/bin:/usr/local/bin:$PATH"
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools

# Load syntax highlighting if installed
# Make sure this plugin is cloned: ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
if [[ -r ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# zsh-autosuggestions (should already be loaded via plugin, but double check)
if [[ -r ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi


# bun completions
[ -s "/home/frost/.bun/_bun" ] && source "/home/frost/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# pnpm
export PNPM_HOME="/home/frost/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
