#!/bin/bash
# SPDX-FileCopyrightText: 2026 Yohei Sato
# SPDX-License-Identifier: BSD-3-Clause

set -u
set -o pipefail

tmp_out=$(mktemp)
trap 'rm -f "$tmp_out"' EXIT

ng () {
        echo "${1}行目のテスト失敗"
        res=1
}

res=0

### NORMAL INPUT ###
printf "1 2 3\n4 5\n" | ./extract_numbers >"$tmp_out"
status=$?
out=$(<"$tmp_out")
[ "$status" = 0 ]          || ng "$LINENO"
expected=$'1 2 3\n4 5'
[ "${out}" = "${expected}" ] || ng "$LINENO"

printf "温度: 23.5度, 補正: -1.5\n" | ./extract_numbers >"$tmp_out"
status=$?
out=$(<"$tmp_out")
[ "$status" = 0 ]       || ng "$LINENO"
[ "${out}" = "23.5 -1.5" ] || ng "$LINENO"

### NO NUMBER / EMPTY INPUT ###
printf "数値なし\n" | ./extract_numbers >"$tmp_out"
status=$?
out=$(<"$tmp_out")
[ "$status" = 0 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

printf "" | ./extract_numbers >"$tmp_out"
status=$?
out=$(<"$tmp_out")
[ "$status" = 0 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit "$res"
