#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <file_path> <expected_128_char_sha512_seal>"
  exit 1
fi

FILE="$1"
EXPECTED=$(echo "$2" | tr '[:upper:]' '[:lower:]' | tr -d '[:space:]')

if [ ! -f "$FILE" ]; then
  echo "Error: File not found -> $FILE"
  exit 1
fi

if command -v sha512sum >/dev/null 2>&1; then
  ACTUAL=$(sha512sum "$FILE" | awk '{print $1}')
elif command -v shasum >/dev/null 2>&1; then
  ACTUAL=$(shasum -a 512 "$FILE" | awk '{print $1}')
else
  echo "Error: Neither sha512sum nor shasum is available on this system."
  exit 1
fi

if [ "$ACTUAL" = "$EXPECTED" ]; then
  echo "MATCH: File integrity verified bit-for-bit (SHA-512)."
  exit 0
else
  echo "MISMATCH: File has been altered or does not match the expected seal."
  echo "Expected: $EXPECTED"
  echo "Actual:   $ACTUAL"
  exit 1
fi
