# Greeting when start
set -g -x fish_greeting ''

# fish git prompt
set __fish_git_prompt_showdirtystate yes
set __fish_git_prompt_showstashstate yes
set __fish_git_prompt_showupstream yes
set __fish_git_prompt_color_branch yellow

# Status Chars
set __fish_git_prompt_char_dirtystate '⚡'
set __fish_git_prompt_char_stagedstate '→'
set __fish_git_prompt_char_stashstate '↩'
set __fish_git_prompt_char_upstream_ahead '↑'
set __fish_git_prompt_char_upstream_behind '↓'

set fish_color_error c35359

function fish_prompt
    set_color 18974e
    printf (date "+$c2%H$c0:$c2%M$c0 ")
    set_color f2777a
    printf '%s%s%s> ' \
        (set_color $fish_color_cwd) (prompt_pwd)
    set_color $fish_color_error
    printf '%s ' (__fish_git_prompt)
    set_color normal
end

# fnm (Fast Node Manager)
set -gx FNM_PATH "$HOME/.local/share/fnm"
if test -d "$FNM_PATH"
    set -gx PATH "$FNM_PATH" $PATH
    fnm env | source
end

# Add Rust to PATH
set -gx PATH "$HOME/.cargo/bin" $PATH

status --is-interactive; and rbenv init - fish | source

set -U fish_key_bindings fish_default_key_bindings
chmod 0700 /mnt/wslg/runtime-dir

# pnpm
set -gx PNPM_HOME "/home/conglt/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
    set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

function storePathForWindowsTerminal --on-variable PWD
    if test -n "$WT_SESSION"
        printf "\e]9;9;%s\e\\" (wslpath -w "$PWD")
    end
end

set -U fish_user_paths $HOME/.cargo/bin $fish_user_paths

# opencode
fish_add_path /home/conglt/.opencode/bin

function google
    xdg-open 'https://google.com' $argv
end

set -gx XCURSOR_THEME Adwaita
set -gx XCURSOR_SIZE 24
set -gx DISPLAY :0
set -gx WAYLAND_DISPLAY wayland-0
# if status is-interactive
#     eval (zellij setup --generate-auto-start fish | string collect)
# end

function __save_pwd --on-variable PWD
    echo $PWD > ~/.cache/wsl_last_dir
end
