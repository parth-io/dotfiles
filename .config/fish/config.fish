if status is-interactive
    # nvm use
    # Commands to run in interactive sessions can go here
end

# alias pushtonus='bash -c "rclone sync /media/parth/Dual/ NUS-Onedrive:/Acads -i --exclude=/Archive/**"'
# alias pushtonusforce='bash -c "rclone sync /media/parth/Dual/ NUS-Onedrive:/Acads --exclude=/Archive/**"'
# alias canvas='canvas-downloader -c /media/parth/Dual/credentials.json -n -t 237 -d /media/parth/Dual/ && pushtonus'
alias maxbrightness='sud brightnessctl -d "intel_backlight" set 100%'
alias minbrightness='sud brightnessctl -d "intel_backlight" set 3%'
alias 2brightness='sud brightnessctl -d "intel_backlight" set 6%'
alias 3brightness='sud brightnessctl -d "intel_backlight" set 10%'
# alias singapore='sud timedatectl set-timezone Singapore'
# alias atlantic='sud timedatectl set-timezone Atlantic/Reykjavik'
alias fuck-off="shutdown now"
# alias vpn-up="sudo wg-quick up wg0"
# alias vpn-down="sudo wg-quick down wg0"
alias up="sud apt update -y && sudo apt full-upgrade -y && sudo apt autoremove -y && sudo apt clean -y && sudo apt autoclean -y"
# alias forti="sud -i; echo -n 'password' | xsel -ib && sudo openfortivpn webvpn.comp.nus.edu.sg:443 --username=E0727354 --pinentry=pinentry-qt"

# for file in ~/.config/fish/.{functions*,exports*,aliases*}
#   if test -r $file
#     source "$file"
#   end
# end

# https://github.com/fish-shell/fish-shell/issues/2788
# https://github.com/fish-shell/fish-shell/issues/5924
# function ignorehistory --on-event fish_prompt # or maybe fish_preexec, see function --help
#     history --delete reboot exit shutdown
# end
#
# function fish_should_add_history
#     for cmd in mplayer cd ls
#        string match -qr "^$cmd" -- $argv; and return 1
#     end
#     return 0
# end

# mkdir -p ~/.config/environment.d && echo -e "EDITOR=nvim\nVISUAL=nvim" > ~/.config/environment.d/editor.conf    # for sudo -e

# fish_add_path /usr/local/go/bin
# fish_add_path $HOME/.cargo/bin
# fish_add_path $HOME/.local/bin

# export PS1='\[\e]0;\u@\h: \w\a\]${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\t on \d, \!@\u\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '

# Opera, Vivaldi, Brave
# zsh vs fish

# Deno
# PNPM
# Kafka
# TexLive
# fzf, fzy, rg, https://github.com/mptre/pick, FZF + ripgrep, https://www.reddit.com/r/vim/comments/5w05yt/best_fuzzy_finder/
# suckless software

# export NVM_DIR="$HOME/.nvm"
# [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
# [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
#
# if [ -f /etc/bash.command-not-found ]; then
#     . /etc/bash.command-not-found
# fi
# if (( "$LINES" > 20 )); then
#     randomNumber=$(shuf -i 1-10 -n 1)
#     if [ $randomNumber -ge 6 ]; then
#         echo "You bastard, you got lucky!"
#         echo
#         fortune -o
#         echo
#     elif [ $randomNumber -ge 5 ]; then
#         sl -e
#     else
#         fortune
#         echo
#     fi
# fi
#

# It is true that until recently, see issues #102 and #1504, there wasn't a viable alternative to not storing sensitive information in the command history. But as of the upcoming fish 2.7.0 release we have the FISH_HISTORY variable which you can change on the fly, or before launching a fish shell, to control where command history is written. If you're going to be running commands you don't want saved in the history just launch a fish subshell with it set to the empty string to not save any commands you type in that shell or a special prefix to use a history file that contains only sensitive command history. Then exit that subshell to get back to normal command history.
#
#
# Also, you might be wondering how to know if you're not using the normal command history. After all, if I do something to enter that special history logging subshell I might forget that I have done so and find that non-sensitive commands are no longer being retrieved from, or saved to, my usual history. Much to my annoyance.
#
# The answer is simple, use a custom fish_prompt function which provides an indication when FISH_HISTORY is not set to the default (fish) value. Then you'll be reminded when you're in a special subshell that isn't logging commands to your normal history file. This might even be something we want to do by default. Like we do for the fish Vi mode indicator via the fish_mode_prompt function to let the user know whether they are in Vi insert or command mode.
#
#
# Just to add some info here, I typically use (cat) to i our sensitive data into a command. You can use it like this: foo --token=(cat) enter token goes here enter ^D
#


# Grafana
# Tableau

