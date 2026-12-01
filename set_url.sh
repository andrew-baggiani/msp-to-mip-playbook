#!/usr/bin/env bash
# Replace the __SITE_URL__ placeholder in index.html with a real base URL.
# Usage: ./set_url.sh https://your-domain.example
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 https://your-domain.example" >&2
  exit 1
fi

ROOT="$(cd "$(dirname "$0")" && pwd)"
FILE="$ROOT/index.html"
BASE="$1"

python3 - "$FILE" "$BASE" << 'PY'
import sys
from pathlib import Path

path = Path(sys.argv[1])
base = sys.argv[2].rstrip("/")
text = path.read_text(encoding="utf-8")
if "__SITE_URL__" not in text:
    print("No __SITE_URL__ token found in index.html (already replaced?).", file=sys.stderr)
    sys.exit(1)
path.write_text(text.replace("__SITE_URL__", base), encoding="utf-8")
print(f"Set site URL to {base}")
PY
