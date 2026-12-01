#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -n "${PYTHON:-}" ]; then
  PY="$PYTHON"
elif [ -x "/opt/homebrew/bin/python3" ]; then
  PY="/opt/homebrew/bin/python3"
else
  PY="$(command -v python3)"
fi

echo "Using Python: $PY ($("$PY" --version))"

echo ""
echo "=== [1/9] Erdős #170 (variational I*): verify_erdos_170_variational.py ==="
(cd "$ROOT_DIR/erdos-170-variational-24367" && "$PY" -I -S verify_erdos_170_variational.py)

echo ""
echo "=== [2/9] Erdős #170 (variational I*) negative control: --mutate (expect exit 1) ==="
set +e
(cd "$ROOT_DIR/erdos-170-variational-24367" && "$PY" -I -S verify_erdos_170_variational.py --mutate)
rc=$?
set -e
if [ "$rc" -ne 1 ]; then
  echo "FAIL: expected exit 1 from verify_erdos_170_variational.py --mutate, got $rc" >&2
  exit 1
fi
echo "Negative control passed (exit 1 as expected)."

echo ""
echo "=== [3/9] Erdős #170 (sub-2.90): verify_erdos_170_v2.py ==="
(cd "$ROOT_DIR/erdos-170-sub-290" && "$PY" -I -S verify_erdos_170_v2.py)

echo ""
echo "=== [4/9] Erdős #170 (sub-2.90) negative control: --mutate (expect exit 1) ==="
set +e
(cd "$ROOT_DIR/erdos-170-sub-290" && "$PY" -I -S verify_erdos_170_v2.py --mutate)
rc=$?
set -e
if [ "$rc" -ne 1 ]; then
  echo "FAIL: expected exit 1 from verify_erdos_170_v2.py --mutate, got $rc" >&2
  exit 1
fi
echo "Negative control passed (exit 1 as expected)."

echo ""
echo "=== [5/9] Erdős #170 (earlier 2.917307 milestone): verify_erdos_170.py ==="
(cd "$ROOT_DIR/erdos-170-sparse-ruler" && "$PY" -I -S verify_erdos_170.py)

echo ""
echo "=== [6/9] Erdős #170 (earlier milestone) negative control: --mutate (expect exit 1) ==="
set +e
(cd "$ROOT_DIR/erdos-170-sparse-ruler" && "$PY" -I -S verify_erdos_170.py --mutate)
rc=$?
set -e
if [ "$rc" -ne 1 ]; then
  echo "FAIL: expected exit 1 from verify_erdos_170.py --mutate, got $rc" >&2
  exit 1
fi
echo "Negative control passed (exit 1 as expected)."

echo ""
echo "=== [7/9] Erdős #19 (n=13): verify_plane_indices.py ==="
(cd "$ROOT_DIR/erdos-19-n13" && "$PY" -I -S verify_plane_indices.py | tail -n 5)

echo ""
echo "=== [8/9] Erdős #128 (2449/100000 sparse-half): hard_certificate_v2.py ==="
(cd "$ROOT_DIR/erdos-128-sparse-half" && "$PY" -I -S hard_certificate_v2.py)

echo ""
echo "=== [9/9] Erdős #128 negative control: --mutate (expect exit 1) ==="
set +e
(cd "$ROOT_DIR/erdos-128-sparse-half" && "$PY" -I -S hard_certificate_v2.py --mutate)
rc=$?
set -e
if [ "$rc" -ne 1 ]; then
  echo "FAIL: expected exit 1 from hard_certificate_v2.py --mutate, got $rc" >&2
  exit 1
fi
echo "Negative control passed (exit 1 as expected)."

echo ""
echo "ALL PYTHON VERIFIERS AND NEGATIVE CONTROLS PASSED."
