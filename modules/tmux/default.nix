{ ... }:

{
  programs.tmux = {
    enable = true;
    mouse = true;
    extraConfig = ''
      # Send modified keys such as Shift+Enter to OpenCode.
      set -s extended-keys always
      set -s extended-keys-format csi-u

      # Let Bash count shell nesting from the start of each pane.
      set-environment -gr SHLVL

      # Start new windows and splits in the active pane's working directory.
      bind-key c new-window -c '#{pane_current_path}'
      bind-key '"' split-window -v -c '#{pane_current_path}'
      bind-key % split-window -h -c '#{pane_current_path}'

      bind-key h select-pane -L
      bind-key j select-pane -D
      bind-key k select-pane -U
      bind-key l select-pane -R

      bind-key -r H resize-pane -L 5
      bind-key -r J resize-pane -D 5
      bind-key -r K resize-pane -U 5
      bind-key -r L resize-pane -R 5

      # Open the window and session trees with the larger preview.
      bind-key w choose-tree -NNZw
      bind-key s choose-tree -NNZs

      set -g status-style 'bg=colour237,fg=default'
      set -g status-left '#{?client_prefix,#[reverse] PREFIX #[default],[#S]} '
      set -g window-status-current-style 'fg=cyan,bold'
      set -g pane-active-border-style 'fg=cyan'

      set -gw tree-mode-selection-style 'fg=black,bg=cyan,bold'
      set -gw tree-mode-border-style 'fg=cyan,bg=default'
    '';
  };
}
