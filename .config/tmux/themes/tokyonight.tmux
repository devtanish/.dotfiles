# TokyoNight Tmux Theme

# Status bar
set -g status on
set -g status-interval 5
set -g status-justify centre
set -g status-left-length 40
set -g status-right-length 150
set -g status-style bg=colour235,fg=colour245

# Colors
set -g pane-border-style fg=colour239
set -g pane-active-border-style fg=colour110

set -g message-style bg=colour236,fg=colour110
set -g message-command-style bg=colour236,fg=colour110

# Window status
set -g window-status-format " #I:#W "
set -g window-status-current-format "#[bold]#I:#W#[default]"
set -g window-status-current-style bg=colour238,fg=colour110
set -g window-status-style bg=colour235,fg=colour245

# Left and right status
set -g status-left "#[fg=colour110,bold]#S #[fg=colour245]|"
set -g status-right "#[fg=colour245]%Y-%m-%d %H:%M #[fg=colour110]| #[fg=colour245]#H"

# Mode indicators
set -g mode-style bg=colour110,fg=colour235
