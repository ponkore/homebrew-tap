#!/bin/bash
# インストールした syake を tmux の中で動かし、編集、保存、色付け（文法のライブラリ）を確かめる
set -euo pipefail
syake=$(command -v syake)
dir=$(mktemp -d /tmp/smoke.XXXXXX) # ソケットのパスの長さに上限があるので、短い場所に作る
export HOME=$dir/home LANG=en_US.UTF-8 TMUX_TMPDIR=$dir
[[ $(uname) = Linux ]] && export LANG=C.UTF-8
# ふだん使っている syake のバックエンドや設定には触らない
export SYAKE_RUNTIME_DIR=$dir/run SYAKE_STATE_DIR=$dir/state SYAKE_CONFIG_DIR=$dir/conf
mkdir -m 700 "$HOME" "$dir/w" "$SYAKE_RUNTIME_DIR" "$SYAKE_STATE_DIR" "$SYAKE_CONFIG_DIR"
cd "$dir/w"
touch .syake-project
printf 'fn main() {\n    let s = "text"; // comment\n}\n' >a.rs
t() { tmux -L smoke -f /dev/null "$@"; }
t new-session -d -x 90 -y 16 "$syake a.rs"
colors=0
for _ in $(seq 30); do
  sleep 1
  colors=$(t capture-pane -ep | { grep -oE '38;[0-9;]+m' || true; } | sort -u | wc -l)
  [[ $colors -ge 3 ]] && break
done
t capture-pane -p
echo "色の数: $colors"
[[ $colors -ge 3 ]] || { echo "色が付かない（文法のライブラリを読めない）" >&2; exit 1; }
t send-keys x
t send-keys C-x C-s
sleep 2
grep -q '^xfn main' a.rs || { echo "編集と保存ができない" >&2; exit 1; }
"$syake" kill-all
t kill-server 2>/dev/null || true
