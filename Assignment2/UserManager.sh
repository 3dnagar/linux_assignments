#!/bin/bash
if [ "$(id -u)" -ne 0 ]; then
    echo "Need root privileges — re-running with sudo..."
    exec sudo "$0" "$@"
fi

action="$1"
value1="$2"
value2="$3"

# -------------- addTeam --------------
if [ "$action" = "addTeam" ]; then

    # validation
    if [ -z "$value1" ]; then
        echo "Usage: ./UserManager.sh addTeam <group>"
        exit 1
    fi

    group="$value1"

    # if the requested group already exists, stop
    if grep -q "^${group}:" /etc/group; then
        echo "Team '$group' already exists."
        exit 1
    fi

    # ensure NinjaTeam exists (create if needed)
    if grep -q "^NinjaTeam:" /etc/group; then
        echo "NinjaTeam already exists."
    else
        if groupadd NinjaTeam; then
            echo "NinjaTeam created."
        else
            echo "Failed to create NinjaTeam."
            exit 1
        fi
    fi

    # create the requested group
    if groupadd "$group"; then
        echo "Team created: $group"
    else
        echo "Failed to create team: $group"
        exit 1
    fi


# -------------- addUser --------------
elif [ "$action" = "addUser" ]; then

    user="$value1"
    team="$value2"

    # validation
    if [ -z "$user" ] || [ -z "$team" ]; then
        echo "Usage: ./UserManager.sh addUser <username> <team>"
        exit 1
    fi

    # check team exists
    if ! grep -q "^${team}:" /etc/group; then
        echo "Error: Team '$team' does not exist. Create it first with addTeam."
        exit 1
    fi

    # check user does not already exist
    if id "$user" >/dev/null 2>&1; then
        echo "User '$user' already exists."
        exit 1
    fi

    # create user (primary group = team, supplementary = NinjaTeam)
    if useradd -m -g "$team" -G NinjaTeam "$user"; then
        echo "User created: $user"
    else
        echo "Failed to create user: $user"
        exit 1
    fi
    # set directory permissions
    chmod 751 "/home/$user"

    mkdir -p "/home/$user/team"
    chown "$user":"$team" "/home/$user/team"
    chmod 770 "/home/$user/team"

    mkdir -p "/home/$user/ninja"
    chown "$user":NinjaTeam "/home/$user/ninja"
    chmod 770 "/home/$user/ninja"


# -------------- delTeam --------------
elif [ "$action" = "delTeam" ]; then

    if [ -z "$value1" ]; then
        echo "Usage: ./UserManager.sh delTeam <group>"
        exit 1
    fi

    group="$value1"

    # group must exist
    if ! grep -q "^${group}:" /etc/group; then
        echo "Error: Group '$group' not found."
        exit 1
    fi

    # try to delete; if it fails, inform user why it might fail
    if groupdel "$group"; then
        echo "Team deleted: $group"
    else
        echo "Failed to delete: $group"
        echo "Hint: group may be primary for some user. Reassign primary groups or delete affected users first."
        exit 1
    fi


# -------------- delUser --------------
elif [ "$action" = "delUser" ]; then

    if [ -z "$value1" ]; then
        echo "Usage: ./UserManager.sh delUser <username>"
        exit 1
    fi

    user="$value1"

    # user must exist
    if ! id "$user" >/dev/null 2>&1; then
        echo "Error: User '$user' not found."
        exit 1
    fi

    if userdel -r "$user"; then
        echo "User deleted: $user"
    else
        echo "Failed to delete user: $user"
        exit 1
    fi


# -------------- changePasswd --------------
elif [ "$action" = "changePasswd" ]; then

    if [ -z "$value1" ]; then
        echo "Usage: ./UserManager.sh changePasswd <username>"
        exit 1
    fi

    user="$value1"

    if ! id "$user" >/dev/null 2>&1; then
        echo "Error: User '$user' not found."
        exit 1
    fi

    passwd "$user"


# -------------- changeShell --------------
elif [ "$action" = "changeShell" ]; then

    if [ -z "$value1" ] || [ -z "$value2" ]; then
        echo "Usage: ./UserManager.sh changeShell <username> <shell-path>"
        exit 1
    fi

    user="$value1"
    shell="$value2"

    if ! id "$user" >/dev/null 2>&1; then
        echo "Error: User '$user' not found."
        exit 1
    fi

    if usermod -s "$shell" "$user"; then
        echo "Shell changed for $user to $shell"
    else
        echo "Failed to change shell for $user"
        exit 1
    fi


# -------------- ls (list) --------------
elif [ "$action" = "ls" ]; then

    if [ -z "$value1" ]; then
        echo "Usage:"
        echo "  ./UserManager.sh ls User"
        echo "  ./UserManager.sh ls Team"
        exit 1
    fi

    if [ "$value1" = "User" ]; then
        cut -d: -f1 /etc/passwd | tail -n 3
    elif [ "$value1" = "Team" ]; then
        cut -d: -f1 /etc/group | tail -n 3
    else
        echo "Usage:"
        echo "  ./UserManager.sh ls User"
        echo "  ./UserManager.sh ls Team"
        exit 1
    fi


else
    echo "invalid"

fi
