#!/bin/bash

size="$1"
type="$2"

validation() {

  if (( $1 <= 0 )); then
    echo "Size must be greater than 0"
    exit 1
  fi
}

t1() {
  local size=$1
  validation "$size"

  for ((i=1; i<=size; i++)); do
      for ((s=size-i; s>0; s--)); do echo -n " "; done
      for ((j=1; j<=i; j++)); do echo -n "*"; done
      echo
  done
}

t2() {
  local size=$1
  validation "$size"

  for ((i=1; i<=size; i++)); do
      for ((j=1; j<=i; j++)); do echo -n "*"; done
      echo
  done
}

t3() {
  local size=$1
  validation "$size"

  for ((i=1; i<=size; i++)); do
      for ((s=size-i; s>0; s--)); do echo -n " "; done
      stars=$((2*i-1))
      for ((j=1; j<=stars; j++)); do echo -n "*"; done
      echo
  done
}

t4() {
  local size=$1
  validation "$size"

  for ((i=size; i>=1; i--)); do
      for ((j=1; j<=i; j++)); do echo -n "*"; done
      echo
  done
}

t5() {
  local size=$1
  validation "$size"

  for ((i=size; i>=1; i--)); do
      for ((s=size-i; s>0; s--)); do echo -n " "; done
      for ((j=1; j<=i; j++)); do echo -n "*"; done
      echo
  done
}

t6() {
  local size=$1
  validation "$size"

  for ((i=size; i>=1; i--)); do
      for ((s=size-i; s>0; s--)); do echo -n " "; done
      stars=$((2*i-1))
      for ((j=1; j<=stars; j++)); do echo -n "*"; done
      echo
  done
}

t7() {
  local size=$1
  validation "$size"

  t3 "$size"

  for ((i=size-1; i>=1; i--)); do
      for ((s=size-i; s>0; s--)); do echo -n " "; done
      stars=$((2*i-1))
      for ((j=1; j<=stars; j++)); do echo -n "*"; done
      echo
  done
}



star_help() {
  echo "Usage: ./drawStar.sh <size> <type>"
  echo "Types: t1 t2 t3 t4 t5 t6 t7"
  echo "Example: ./drawStar.sh 5 t3"
}

if [[ -z "$size" || -z "$type" ]]; then
  echo "Error: missing arguments."
  star_help
  exit 1
fi

case "$type" in
    t1) t1 "$size" ;;
    t2) t2 "$size" ;;
    t3) t3 "$size" ;;
    t4) t4 "$size" ;;
    t5) t5 "$size" ;;
    t6) t6 "$size" ;;
    t7) t7 "$size" ;;
    *)  star_help ;;
esac
