function up
  cd (set current_dir $PWD; while [ "$current_dir" != "/" ]; echo $current_dir; set current_dir (dirname $current_dir); end | fzf --height 20% --reverse)
end

function mvdl
  ls -t ~/Downloads/ | fzf | xargs -I {} mv ~/Downloads/{} ./
end
