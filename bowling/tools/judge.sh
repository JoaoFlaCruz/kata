#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Uso: $0 \"<cmd>\" <cases.tsv>"
  echo "Ex:  $0 \"./bowling\" tests/cases.tsv"
  exit 2
fi

CMD="$1"
CASES="$2"

pass=0
fail=0
line_no=0

trim() {
  # remove \r e espaços nas pontas
  echo -n "$1" | tr -d '\r' | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//'
}

while IFS= read -r line || [[ -n "$line" ]]; do
  line_no=$((line_no + 1))

  # ignora comentários e linhas vazias
  [[ -z "$(trim "$line")" ]] && continue
  [[ "$(trim "$line")" == \#* ]] && continue

  # split por TAB em 3 campos
  IFS=$'\t' read -r name input expected <<< "$line"

  name="$(trim "${name:-}")"
  input="${input:-}"
  expected="$(trim "${expected:-}")"

  if [[ -z "$name" || -z "$expected" ]]; then
    echo "[ERROR] Linha $line_no malformada (precisa: name<TAB>input<TAB>expected)"
    echo "  Linha: $line"
    exit 2
  fi

  # executa solução (stdin = input)
  set +e
  got_raw="$(printf "%s\n" "$input" | bash -lc "$CMD" 2>&1)"
  status=$?
  set -e

  if [[ $status -ne 0 ]]; then
    echo "[FAIL] $name (runtime error, exit=$status)"
    echo "  Input:    $input"
    echo "  Stderr/Out:"
    echo "$got_raw"
    echo "----------------------------------------"
    fail=$((fail + 1))
    continue
  fi

  got="$(trim "$got_raw")"

  if [[ "$got" == "$expected" ]]; then
    echo "[PASS] $name"
    pass=$((pass + 1))
  else
    echo "[FAIL] $name"
    echo "  Input:    $input"
    echo "  Expected: $expected"
    echo "  Got:      $got"
    echo "----------------------------------------"
    fail=$((fail + 1))
  fi
done < "$CASES"

echo
echo "Resumo: PASS=$pass FAIL=$fail"

if [[ $fail -ne 0 ]]; then
  exit 1
fi
