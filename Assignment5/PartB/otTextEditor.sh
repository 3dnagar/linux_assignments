#!/bin/bash

cmd="$1"     
file="$2"    
usage() {
    echo ""
    echo "Usage: ./otTextEditor <command> <file> [arguments]"
    echo ""
    echo "Available Commands:"
    echo ""
    echo "  addLineTop <file> <line...>"
    echo "        Add a line at the TOP of the file."
    echo ""
    echo "  addLineBottom <file> <line...>"
    echo "        Add a line at the BOTTOM of the file."
    echo ""
    echo "  addLineAt <file> <line_no> <line...>"
    echo "        Insert a line BEFORE the given line number."
    echo ""
    echo "  updateFirstWord <file> <word> <new_word>"
    echo "        Replace ONLY the FIRST occurrence of the word in entire file."
    echo ""
    echo "  updateAllWords <file> <word> <new_word>"
    echo "        Replace ALL occurrences of the word."
    echo ""
    echo "  insertWord <file> <word1> <word2> <insert_word>"
    echo "        Insert <insert_word> BETWEEN word1 and word2."
    echo ""
    echo "  deleteLine <file> <line_no>"
    echo "        Delete the line at the given line number."
    echo ""
    echo "  deleteLine <file> <line_no> <word>"
    echo "        Delete line number ONLY IF it contains <word>."
    echo ""
    echo "  deleteLineWithWord <file> <word>"
    echo "        Delete ALL lines that contain <word>."
    echo ""
    echo "  deleteWord <file> <word>"
    echo "        Delete the given word everywhere in file."
    echo ""
    echo "  deleteEmptyLines <file>"
    echo "        Remove all blank/empty lines."
    echo ""
    echo "Examples:"
    echo "  ./otTextEditor addLineTop notes.txt This is a new line"
    echo "  ./otTextEditor addLineAt notes.txt 3 Inserted before line 3"
    echo ""
    exit 1
}


if [ -z "$cmd" ] || [ -z "$file" ]; then
    usage

    exit 1
fi

if [ ! -f "$file" ]; then
     usage
    exit 1
fi

shift 2
line="$*"

case "$cmd" in

    addLineTop)
        sed -i "1i$line" "$file"
        ;;

    addLineBottom)
    echo "$line" >> "$file"
    ;;


    addLineAt)
        lineno="$1"
        shift
        text="$*"
        sed -i "${lineno}i$text" "$file"
        ;;

    updateFirstWord)
    old="$1"
    new="$2"
    sed -i "0,/$old/{s/$old/$new/}" "$file"
    ;;


    updateAllWords)
        old="$1"
        new="$2"
        sed -i "s/$old/$new/g" "$file"
        ;;

    insertWord)
        w1="$1"
        w2="$2"
        winsert="$3"
        sed -i "s/$w1 $w2/$w1 $winsert $w2/g" "$file"
        ;;

    deleteLine)
        lineno="$1"
        word="$2"

        if [ -z "$word" ]; then
            sed -i "${lineno}d" "$file"
        else
            sed -i "${lineno}{/$word/d;}" "$file"
        fi
        ;;

    deleteLineWithWord)
        word="$1"
        sed -i "/$word/d" "$file"
        ;;

    deleteWord)
        word="$1"
        sed -i "s/$word//g" "$file"
        ;;

    deleteEmptyLines)
        sed -i '/^$/d' "$file"
        ;;

    *)
        usage
        exit 1
        ;;
esac
