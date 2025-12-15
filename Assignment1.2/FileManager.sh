#!/bin/bash

action="$1"

if [ "$action" = "addDir" ]; then

    parent="$2"
    name="$3"

    if [ -z "$parent" ] || [ -z "$name" ]; then
        echo "Usage: ./FileManager.sh addDir <path> <dirname>"
        exit 1
    fi

    mkdir -p "$parent/$name"
    echo "Directory created: $parent/$name"


elif [ "$action" = "deleteDir" ]; then
    parent="$2"
    name="$3"

    if [ -z "$parent" ] || [ -z "$name" ]; then
        echo "Usage: ./FileManager.sh deleteDir <path> <dirname>"
        exit 1
    fi

    rm -r "$parent/$name"
    echo "Directory deleted: $parent/$name"

elif [ "$action" = "listFiles" ]; then
    dir="$2"

    if [ -z "$dir" ]; then
        echo "Usage: ./FileManager.sh listFiles <dir>"
        exit 1
    fi

    ls -p "$dir" | grep -v /

elif [ "$action" = "listDirs" ]; then
    dir="$2"

    if [ -z "$dir" ]; then
        echo "Usage: ./FileManager.sh listDirs <dir>"
        exit 1
    fi

    ls -d "$dir"/*/

elif [ "$action" = "listAll" ]; then
    dir="$2"

    if [ -z "$dir" ]; then
        echo "Usage: ./FileManager.sh listAll <dir>"
        exit 1
    fi

    ls -a "$dir"

elif [ "$action" = "addFile" ]; then
    dir="$2"
    file="$3"

    if [ -z "$dir" ] || [ -z "$file" ]; then
        echo "Usage: ./FileManager.sh addFile <dir> <file> [\"content\"]"
        exit 1
    fi

    if [ -z "$4" ]; then
        touch "$dir/$file"
        echo "File created empty: $dir/$file"
    else
        echo "$4" > "$dir/$file"
        echo "File created with content: $dir/$file"
    fi

elif [ "$action" = "addContentToFile" ]; then
    dir="$2"
    file="$3"

    if [ -z "$dir" ] || [ -z "$file" ] || [ -z "$4" ]; then
        echo "Usage: ./FileManager.sh addContentToFile <dir> <file> \"content\""
        exit 1
    fi

    echo "$4" >> "$dir/$file"
    echo "Content added: $dir/$file"

elif [ "$action" = "addContentToFileBegining" ]; then
    parent="$2"
    name="$3"
    content="$4"

    if [ -z "$parent" ] || [ -z "$name" ] || [ -z "$content" ]; then
        echo "Usage: ./FileManager.sh addContentToFileBegining <dir> <file> \"content\""
        exit 1
    fi

   echo "$content" | cat - "$parent/$name" > temp && mv temp "$parent/$name"

    echo "Added at beginning"

elif [ "$action" = "showFileBeginingContent" ]; then
    dir="$2"
    file="$3"
    n="$4"

    if [ -z "$dir" ] || [ -z "$file" ] || [ -z "$n" ]; then
        echo "Usage: ./FileManager.sh showFileBeginingContent <dir> <file> <n>"
        exit 1
    fi

    head -n "$n" "$dir/$file"

elif [ "$action" = "showFileEndContent" ]; then
    dir="$2"
    file="$3"
    n="$4"

    if [ -z "$dir" ] || [ -z "$file" ] || [ -z "$n" ]; then
        echo "Usage: ./FileManager.sh showFileEndContent <dir> <file> <n>"
        exit 1
    fi

    tail -n "$n" "$dir/$file"

elif [ "$action" = "showFileContentAtLine" ]; then
    dir="$2"
    file="$3"
    line="$4"

    if [ -z "$dir" ] || [ -z "$file" ] || [ -z "$line" ]; then
        echo "Usage: ./FileManager.sh showFileContentAtLine <dir> <file> <line>"
        exit 1
    fi

    head -n "$line" "$dir/$file" | tail -n 1


elif [ "$action" = "showFileContentForLineRange" ]; then
    dir="$2"
    file="$3"
    start="$4"
    end="$5"

    if [ -z "$dir" ] || [ -z "$file" ] || [ -z "$start" ] || [ -z "$end" ]; then
        echo "Usage: ./FileManager.sh showFileContentForLineRange <dir> <file> <start> <end>"
        exit 1
    fi

    count=$((end - start + 1))
    head -n "$end" "$dir/$file" | tail -n "$count"

elif [ "$action" = "moveFile" ]; then
    src="$2"
    dest="$3"

    if [ -z "$src" ] || [ -z "$dest" ]; then
        echo "Usage: ./FileManager.sh moveFile <src> <dest>"
        exit 1
    fi

    mv "$src" "$dest"
    echo "Moved: $src to $dest"

elif [ "$action" = "copyFile" ]; then
    src="$2"
    dest="$3"

    if [ -z "$src" ] || [ -z "$dest" ]; then
        echo "Usage: ./FileManager.sh copyFile <src> <dest>"
        exit 1
    fi

    cp "$src" "$dest"
    echo "Copied: $src to $dest"

elif [ "$action" = "clearFileContent" ]; then
    dir="$2"
    file="$3"

    if [ -z "$dir" ] || [ -z "$file" ]; then
        echo "Usage: ./FileManager.sh clearFileContent <dir> <file>"
        exit 1
    fi

    > "$dir/$file"
    echo "Cleared: $dir/$file"

elif [ "$action" = "deleteFile" ]; then
    dir="$2"
    file="$3"

    if [ -z "$dir" ] || [ -z "$file" ]; then
        echo "Usage: ./FileManager.sh deleteFile <dir> <file>"
        exit 1
    fi

    rm "$dir/$file"
    echo "Deleted: $dir/$file"

else
    echo "Usage: ./FileManager.sh <command> [arguments]"
    echo "Example commands:"
    echo "  ./FileManager.sh addDir /tmp dir1"
    echo "  ./FileManager.sh listFiles /tmp"
    echo "  ./FileManager.sh addFile /tmp file1.txt \"content\""

fi
