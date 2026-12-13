set -g @thm_bg '#192330'
set -g @thm_fg "#ffffff"
set -g @thm_ac "#9d79d6"

set -g status-style "bg=#{@thm_bg},fg=#{@thm_fg}"
set -ag status-style "#{?client_prefix,bg=#{@thm_ac},}"
set -ag status-style "#{?client_prefix,fg=#{@thm_bg},}"

set -g status-left-style "\
bg=#{?client_prefix,#{@thm_ac},#{@thm_bg}},\
fg=#{?client_prefix,#{@thm_bg},#{@thm_ac}}\
"

set -g status-right-style "\
bg=#{?client_prefix,#{@thm_ac},#{@thm_bg}},\
fg=#{?client_prefix,#{@thm_bg},#{@thm_ac}}\
"

set -g window-status-current-style "\
fg=#{?client_prefix,#{@thm_fg},#{@thm_bg}},\
bg=#{?client_prefix,#{@thm_bg},#{@thm_ac}}\
"

set -g pane-border-style "fg=#45515f"
set -g pane-active-border-style "fg=#ffffff,bold"

set -g mode-style "fg=#{@thm_bg},bg=#{@thm_ac}"

set -g message-style "fg=#{@thm_bg},bg=#{@thm_fg}"

set -g popup-style "bg=#{@thm_bg},fg=#{@thm_fg}"
set -g popup-border-style "bg=#{@thm_bg},fg=#{@thm_ac}"
set -g popup-border-lines rounded

# vi:ft=tmux
