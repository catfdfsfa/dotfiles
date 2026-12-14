set -U fish_color_autosuggestion 777777
set -g fish_greeting
set -gx EDITOR nvim
set -gx MANPAGER "nvim +Man!"
if status is-interactive
    alias ffc "fastfetch -c"
	alias ff "fastfetch"
	alias c "clear"
    alias yz "yazi"
    alias nv "nvim"
    alias ls "eza -F --group-directories-first --smart-group --icons=always"
    alias l "ls -l"
    alias la "ls -a"
    alias lla "ls -la"
    alias lt "ls --tree"
	alias df "df -h"
	zoxide init fish | source
    function take
        mkdir -p $argv
        cd $argv
    end
end
