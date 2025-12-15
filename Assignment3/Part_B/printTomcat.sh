#!/bin/bash

num="$1"

usage() {
  echo "Usage: ./printTomcat.sh <integer>"
  echo
  echo "This script can only provide output for multiples of 3, 5, and 15."
  echo
  echo "Examples:"
  echo "  ./printTomcat.sh 6    → tom"
  echo "  ./printTomcat.sh 10   → cat"
  echo "  ./printTomcat.sh 30   → tomcat"
  exit 1
}
validation() {
  if [[ -z "$1" ]]; then
    usage
exit 1
  fi
if ! printf "%d" "$1" &>/dev/null; then
    echo "Valid integer is missing"
    exit 1
  fi
}

validation "$num"


if (( num % 15 == 0 )); then
    echo "tomcat"

elif (( num % 3 == 0 )); then
    echo "tom"

elif (( num % 5 == 0 )); then
    echo "cat"

else
    echo "Not a multiple of 3, 5 or 15"
fi

