function notify-job \
    --description "Pick a running process and notify when it finishes"

    set pid (ps -eo pid,comm,args --sort=pid | fzf --prompt="Select process> " --height=20 --reverse | awk '{print $1}')

    if test -z "$pid"
        echo "No process selected."
        return 1
    end

    echo "Waiting for PID $pid to finish..."

    while kill -0 $pid 2>/dev/null
        sleep 5
    end

    notify-send -u critical "Process $pid finished"
end

