abbr -a gco git checkout
abbr -a gst git status
abbr -a grbi git rebase -i
abbr -a ga "git status -s | fzf -m | sed 's/ *.* //g' | xargs git add"
abbr -a gsh git show
abbr -a gcp git cherry-pick

abbr -a tt tar xzf

abbr k kubectl
abbr kpod kubectl get pods
abbr klog kubectl logs

abbr --set-cursor prcol "awk '{print \$%}'"
abbr zz "cd (zoxide query -l | fzf)"

if status is-interactive
    set -g fish_key_bindings fish_vi_key_bindings
end

for f in ~/.config/fish/functions/collections/*.fish
    source $f
end

# Load private config if present
if test -f ~/.config/fish/config.private.fish
    source ~/.config/fish/config.private.fish
end

zoxide init fish | source

