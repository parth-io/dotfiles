# Automatically add ~/.local/bin and ~/.cargo/bin if they exist
for dir in $HOME/.local/bin $HOME/.cargo/bin
    if test -d $dir
        set -gx PATH $dir $PATH
    end
end

set -gx PATH $HOME/.local/share/lvim/mason/bin $PATH
