#!/usr/bin/env -S -- bash -Eeuo pipefail -O inherit_errexit -O dotglob -O nullglob -O extglob -O failglob -O globstar

set -o pipefail
shopt -s inherit_errexit

COLS="$(tput cols)"

pr() {
  local txt="$1"
  printf '%s' "$txt"
}

ret() {
  printf '\n'
}

rep() {
  local num="$1"
  local ch="$2"
  local acc=''
  for ((i = 0; i < num; i++)); do
    acc="$acc$ch"
  done
  pr "$acc"
}

rep $((COLS - 1)) '-'
pr '王'
ret

rep $((COLS - 1)) '-'
pr '王'
ret

rep $((COLS - 1)) '-'
pr '🏳️‍🌈'
ret
