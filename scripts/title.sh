#!/usr/bin/env bash
# title.sh <text>: file name for a release title, punctuation becomes a dash
printf '%s' "$1" | tr -cs "[:alnum:]" "-"
echo
