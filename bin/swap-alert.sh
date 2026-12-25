#!/bin/sh
set -eu
url="${1:?http url required}"
out="${2:-swap.csv}"
tmp="$(mktemp "${out}.XXXXXX")"
curl -fsS "$url" | awk -F' ' '{print $1 "," $2}' | sort > "$tmp"
mv "$tmp" "$out"
printf "wrote %s\n" "$out"