#!/bin/bash

if [ $# -lt 2 ]; then
    echo "Usage: $0 <template_file> key1=value1 [key2=value2 ...]"
    exit 1
fi

template_file="$1"

if [ ! -f "$template_file" ]; then
    echo "Error: Template '$template_file' not found."
    exit 1
fi

content=$(cat "$template_file")

shift

for pair in "$@"; do
    case "$pair" in
        *=*)
            key="${pair%%=*}"
            value="${pair#*=}"
            placeholder="{{${key}}}"
            content=${content//"$placeholder"/"$value"}
            ;;
        *)
            echo "Warning: '$pair' ignored (not key=value format)."
            ;;
    esac
done

echo "$content" > "$template_file"

echo "Updated template:"
echo "-----------------"
echo "$content"
echo "Template updated in-place: $template_file"
