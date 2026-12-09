source /usr/share/cachyos-fish-config/cachyos-config.fish

# opencode
fish_add_path /home/thierry/.opencode/bin

# Aliases
alias vim='nvim'
abbr -a ytdl 'yt-dlp -f bestaudio -x --audio-format flac --embed-thumbnail --embed-metadata -o "%(title)s.%(ext)s"'
abbr -a proton-sync 'rclone sync protondrive: /home/thierry/ProtonDrive --progress --exclude "/Backups/**"'

# SSH
if status is-interactive
    set -q SSH_AUTH_SOCK; or set -gx SSH_AUTH_SOCK $XDG_RUNTIME_DIR/ssh-agent.socket
    ssh-add -l >/dev/null 2>&1
    or ssh-add ~/.ssh/id_ed25519 ~/.ssh/server_default
end
