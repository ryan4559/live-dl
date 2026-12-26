#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
eval "$(sed -n '/^function func_limit_filename()/,/^function func_finalize_vars()/p' live-dl | sed '$d')"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
short='20261218 (DZdy3nA2qyw)'
normal='20261218 短標題 (DZdy3nA2qyw)'
long="20261218 $(printf '冬季歌枠%.0s' {1..30}) (DZdy3nA2qyw)"
[[ $(func_limit_filename "$normal" "$short" "$dir") == "$normal" ]]
[[ $(func_limit_filename "$long" "$short" "$dir") == "$short" ]]
EXTENSION=.mp4
touch "$dir/$short.mp4"
result=$(func_create_file_name "$(func_limit_filename "$long" "$short" "$dir")" "$dir")
[[ "$result" == "$short.1" ]]
touch "$dir/$result.f299.mp4.ytdl"
touch "$dir/$short.1.log"
[[ $(func_create_file_name "$short" "$dir") == "$short.2" ]]
printf 'Filename length and collision checks passed\n'
