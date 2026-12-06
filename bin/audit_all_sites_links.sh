#!/usr/bin/env bash
set -euo pipefail

# Audit internal and external links across all local websites using lychee (zero LLM tokens).
# Usage:
#   ./bin/audit_all_sites_links.sh [--internal | --full]

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_FILE="$ROOT_DIR/bin/lychee.toml"
REPORT_FILE="$ROOT_DIR/tmp/link-audit-report.md"
MODE="full"

for arg in "$@"; do
  case "$arg" in
    --internal) MODE="internal" ;;
    --full) MODE="full" ;;
    -h|--help)
      echo "Usage: $0 [--internal | --full]"
      echo "  --internal  Offline check of internal links and fragments across all sites (seconds)"
      echo "  --full      Full internal + external HTTP check using cache and gh auth token (default)"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 2
      ;;
  esac
done

if ! command -v lychee >/dev/null 2>&1; then
  echo "Error: lychee is not installed. Run: brew install lychee" >&2
  exit 1
fi

mkdir -p "$ROOT_DIR/tmp"
GH_TOKEN_VALUE=""
if [ "$MODE" = "full" ] && command -v gh >/dev/null 2>&1; then
  GH_TOKEN_VALUE="$(gh auth token 2>/dev/null || true)"
fi

SITES=(
  "just3ws.com|/Users/mike/github.com/just3ws/just3ws.github.io/_site"
  "phalanxduel.com|/Users/mike/github.com/phalanxduel/site/_site"
  "ccs-2012-static|/Users/mike/github.com/just3ws/ccs-2012-static"
)

: > "$REPORT_FILE"
{
  echo "# Multi-Site Link Audit Report ($MODE)"
  echo ""
  echo "Generated: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo ""
} >> "$REPORT_FILE"

OVERALL_STATUS=0

for entry in "${SITES[@]}"; do
  NAME="${entry%%|*}"
  TARGET_DIR="${entry#*|}"

  if [ ! -d "$TARGET_DIR" ]; then
    echo "⚠️  Skipping $NAME (directory not found: $TARGET_DIR)"
    continue
  fi

  echo "🔍 Auditing $NAME ($TARGET_DIR) [$MODE]..."
  CMD=(lychee --config "$CONFIG_FILE" --root-dir "$TARGET_DIR" --index-files index.html)
  if [ "$MODE" = "internal" ]; then
    CMD+=(--offline)
  elif [ -n "$GH_TOKEN_VALUE" ]; then
    CMD+=(--github-token "$GH_TOKEN_VALUE")
  fi
  CMD+=("$TARGET_DIR")

  SITE_OUT="$ROOT_DIR/tmp/lychee-$NAME.txt"
  if (cd "$ROOT_DIR/tmp" && "${CMD[@]}") >"$SITE_OUT" 2>&1; then
    echo "✅ $NAME: OK"
  else
    RC=$?
    echo "❌ $NAME: issues found (exit $RC)"
    OVERALL_STATUS=1
  fi

  {
    echo "## $NAME"
    echo ""
    echo '```text'
    tail -n 60 "$SITE_OUT"
    echo '```'
    echo ""
  } >> "$REPORT_FILE"
done

echo ""
echo "Report written to: $REPORT_FILE"
exit "$OVERALL_STATUS"
