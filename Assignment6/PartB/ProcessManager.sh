#!/bin/bash

DB="$HOME/.process_manager.db"
[ -f "$DB" ] || touch "$DB"

load_service() {
    local name="$1"
    local line
    line=$(grep "^$name|" "$DB") || return 1
    svc_alias=$(echo "$line" | cut -d'|' -f1)
    svc_script=$(echo "$line" | cut -d'|' -f2)
    svc_pid=$(echo "$line" | cut -d'|' -f3)
    svc_prio=$(echo "$line" | cut -d'|' -f4)
    return 0
}

update_service() {
    local a="$1"
    local s="$2"
    local p="$3"
    local pr="$4"
    tmp=$(mktemp)
    grep -v "^$a|" "$DB" > "$tmp"
    echo "${a}|${s}|${p}|${pr}" >> "$tmp"
    mv "$tmp" "$DB"
}

get_state() {
    local pid="$1"
    ps -p "$pid" -o stat= 2>/dev/null || echo "not-running"
}

while getopts "o:a:s:p:" opt; do
    case "$opt" in
        o) operation="$OPTARG" ;;
        a) alias="$OPTARG" ;;
        s) script="$OPTARG" ;;
        p) prio="$OPTARG" ;;
    esac
done

case "$operation" in

    register)
        update_service "$alias" "$script" "" "med"
        echo "Service registered:"
        echo "Alias  : $alias"
        echo "Script : $script"
        echo "PID    : (not started)"
        echo "Prio   : med"
        ;;

    start)
        if ! load_service "$alias"; then
        echo "Service '$alias' is not registered."
        exit 0
    fi

    if [ -f "$svc_script" ] && [ ! -x "$svc_script" ]; then
        echo "Adding execute permission to $svc_script"
        chmod +x "$svc_script"
    fi

    nohup "$svc_script" >/dev/null 2>&1 &
    new_pid=$!
    echo "Service started:"
    echo "Alias  : $svc_alias"
    echo "Script : $svc_script"
    echo "PID    : $new_pid"
    echo "Prio   : $svc_prio"
    update_service "$svc_alias" "$svc_script" "$new_pid" "$svc_prio"
        ;;

    status)
        if ! load_service "$alias"; then
            echo "Service '$alias' is not registered."
            exit 0
        fi
        if [ -n "$svc_pid" ] && ps -p "$svc_pid" >/dev/null 2>&1; then
            echo "Service '$svc_alias' is RUNNING"
            echo "  PID     : $svc_pid"
            echo "  Script  : $svc_script"
            echo "  Prio    : $svc_prio"
        else
            echo "Service '$svc_alias' is NOT running"
            echo "  Last PID: ${svc_pid:-N/A}"
            echo "  Script  : $svc_script"
            echo "  Prio    : $svc_prio"
        fi
        ;;

    kill)
        if ! load_service "$alias"; then
            echo "Service '$alias' is not registered."
            exit 0
        fi
        if [ -n "$svc_pid" ]; then
            echo "Killing service '$svc_alias' with PID $svc_pid ..."
            kill "$svc_pid" 2>/dev/null || echo "kill failed (maybe already stopped)"
        else
            echo "No PID stored for '$svc_alias'."
        fi
        update_service "$svc_alias" "$svc_script" "" "$svc_prio"
        echo "Service '$svc_alias' stopped."
        ;;

    priority)
        if ! load_service "$alias"; then
            echo "Service '$alias' is not registered."
            exit 0
        fi
        case "$prio" in
            low)  nice_val=10 ;;
            med)  nice_val=0 ;;
            high) nice_val=-10 ;;
            *)    nice_val=0 ;;
        esac
        echo "Changing priority of '$svc_alias' to '$prio' (nice=$nice_val)"
        if [ -n "$svc_pid" ] && ps -p "$svc_pid" >/dev/null 2>&1; then
            renice "$nice_val" -p "$svc_pid" >/dev/null 2>&1
        else
            echo "Service is not running, only DB updated."
        fi
        update_service "$svc_alias" "$svc_script" "$svc_pid" "$prio"
        echo "Priority updated."
        ;;

    list)
        cut -d'|' -f1 "$DB"
        ;;

    top)
    
    echo "alias, PID, State, Priority, Script"

    
    if [ -n "$alias" ]; then
        if ! load_service "$alias"; then
            echo "No such service: $alias"
            exit 0
        fi
        state=$(get_state "$svc_pid")
        echo "$svc_alias, ${svc_pid:-}, $state, $svc_prio, $svc_script"
        exit 0
    fi

   
    while IFS='|' read -r a s p pr; do
        [ -z "$a" ] && continue   
        svc_alias="$a"
        svc_script="$s"
        svc_pid="$p"
        svc_prio="$pr"
        state=$(get_state "$svc_pid")
        echo "$svc_alias, ${svc_pid:-}, $state, $svc_prio, $svc_script"
    done < "$DB"
    ;;


    *)
        echo "Unknown or missing -o operation"
        ;;
esac
