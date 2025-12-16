#!/bin/bash

action="$1"   

case "$action" in

    topProcess)
        n="$2"       
        metric="$3"   

        if [ -z "$n" ] || [ -z "$metric" ]; then
            echo "Error: topProcess needs N and metric"
            exit 1
        fi

        if [[ ! "$n" =~ ^[0-9]+$ ]]; then
            echo "Error: N must be number"
            exit 1
        fi

        if [ "$metric" = "memory" ]; then
            ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n "$((n+1))"
        elif [ "$metric" = "cpu" ]; then
            ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n "$((n+1))"
        else
            echo "Error: metric must be memory or cpu"
        fi
        ;;

    killLeastPriorityProcess)
    pid=$(ps -eo pid=,ni= | sort -k2 -n | tail -n 1 | awk '{print $1}')

if [ -z "$pid" ]; then
    echo "No process found"
    exit 1
fi

if ps -p "$pid" >/dev/null 2>&1; then
    kill "$pid"
    echo "Killed least priority PID: $pid"
else
    echo "Process $pid already exited"
fi

    ;;



    RunningDurationProcess)
        target="$2"   

        [ -z "$target" ] && echo "Error: Provide name or PID" && exit 1

        if [[ "$target" =~ ^[0-9]+$ ]]; then
            ps -p "$target" -o pid=,comm=,etime=
        else
            ps -C "$target" -o pid=,comm=,etime=
        fi
        ;;

    listOrphanProcess)
    ps -eo pid,ppid,comm | awk '$2==1'
    ;;


    listZoombieProcess)
        ps -eo pid,ppid,stat,comm | awk '$3 ~ /Z/'
        ;;

    killProcess)
        target="$2"   

        [ -z "$target" ] && echo "Error: Provide process name or PID" && exit 1

        if [[ "$target" =~ ^[0-9]+$ ]]; then
            kill "$target" && echo "Killed PID: $target"
        else
            pkill -x "$target" && echo "Killed process: $target"
        fi
        ;;

    ListWaitingProcess)
        ps -eo pid,stat,comm | awk '$2 ~ /D/'
        ;;

    *)
        echo "Invalid command"
        ;;
esac
