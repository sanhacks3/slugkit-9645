#!/usr/bin/env bash
# title.sh <text>: file name for a release title; runs of non-alphanumeric
# characters collapse to a single dash, with no leading or trailing dash.
printf '%s' "$1" | tr -cs "[:alnum:]" "-" | sed -e 's/^-//' -e 's/-$//'
echo
