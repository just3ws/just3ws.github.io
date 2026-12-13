#!/usr/bin/env bash
# ==============================================================================
# Safe One-Command Pre-Stream Preparation for Live Screensharing
# Prepares macOS Presentation Mode, verifies OBS Live Screenshare + Studio
# Workbench configs, syncs stream key presence from The Sound Above if missing,
# and cues Studio Workbench overlay metadata.
# Does NOT launch OBS, start recording, or start streaming.
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
OBS_SUPPORT_DIR="${HOME}/Library/Application Support/obs-studio"

TITLE="Studio Workbench: Media Pipeline & Workstation Walkthrough"
SUBTITLE="Process Cinema & Live Engineering Exploration"
ACTION="up"

show_help() {
  cat << 'EOF'
Usage: obs/scripts/go-live-prep.sh [options]

Prepares the workstation for a safe, repeatable Live Screenshare broadcast.

Options:
  --up               Enable Presentation Mode, sync/verify OBS configs, cue overlays (default)
  --off, --down      Restore macOS preferences via presentation-mode.sh off
  -t, --title TITLE  Custom Studio Workbench overlay title
  -s, --subtitle SUB Custom Studio Workbench overlay subtitle
  -h, --help         Show this help message and exit
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --up)
      ACTION="up"
      shift
      ;;
    --off|--down)
      ACTION="off"
      shift
      ;;
    -t|--title)
      TITLE="$2"
      shift 2
      ;;
    -s|--subtitle)
      SUBTITLE="$2"
      shift 2
      ;;
    -h|--help)
      show_help
      exit 0
      ;;
    *)
      echo "Unknown option: $1"
      show_help
      exit 1
      ;;
  esac
done

if [[ "${ACTION}" == "off" ]]; then
  exec "${SCRIPT_DIR}/presentation-mode.sh" off
fi

echo "=================================================================="
echo " Live Screenshare Pre-Stream Preparation"
echo "=================================================================="

# 1. Verify OBS config installation and stream key availability
SCENE_DEST="${OBS_SUPPORT_DIR}/basic/scenes/Live Screenshare.json"
WB_PROFILE_DIR="${OBS_SUPPORT_DIR}/basic/profiles/Studio Workbench"
TSA_SERVICE_JSON="${OBS_SUPPORT_DIR}/basic/profiles/The Sound Above/service.json"
WB_SERVICE_JSON="${WB_PROFILE_DIR}/service.json"

if [[ ! -f "${SCENE_DEST}" || ! -d "${WB_PROFILE_DIR}" ]]; then
  if pgrep -x OBS >/dev/null 2>&1; then
    echo "! OBS is running and Live Screenshare/Studio Workbench templates are missing."
    echo "  Close OBS and run: ./obs/scripts/install-obs-config.sh"
    exit 1
  fi
  echo "Installing missing OBS Live Screenshare / Studio Workbench templates..."
  "${SCRIPT_DIR}/install-obs-config.sh"
else
  echo "✓ OBS Live Screenshare scene collection and Studio Workbench profile installed."
fi

# Copy existing YouTube stream service.json from The Sound Above if Studio Workbench has an empty key
if [[ -f "${TSA_SERVICE_JSON}" && -f "${WB_SERVICE_JSON}" ]]; then
  python3 - "${TSA_SERVICE_JSON}" "${WB_SERVICE_JSON}" << 'PYEOF'
import json, shutil, sys
src, dst = sys.argv[1], sys.argv[2]
dst_key = json.load(open(dst)).get("settings", {}).get("key", "")
src_key = json.load(open(src)).get("settings", {}).get("key", "")
if not dst_key and src_key:
    shutil.copy2(src, dst)
    print("✓ Synced YouTube stream service.json into Studio Workbench profile (key preserved).")
elif dst_key:
    print("✓ Studio Workbench profile already has YouTube stream key configured.")
else:
    print("! Warning: Neither The Sound Above nor Studio Workbench has a YouTube stream key in service.json.")
PYEOF
fi

# 2. Ensure staging directory exists and report free space
STAGED_DIR="${HOME}/ai/media-pipeline/just3ws-mike/studio-workbench/staged"
mkdir -p "${STAGED_DIR}"
FREE_SPACE="$(df -h "${HOME}" | awk 'NR==2 {print $4 " free (" $5 " used)"}')"
echo "✓ Staging directory ready: ${STAGED_DIR} (${FREE_SPACE})"

# 3. Cue Studio Workbench overlay metadata
"${REPO_ROOT}/bin/broadcast" --workbench -t "${TITLE}" -s "${SUBTITLE}" >/dev/null
echo "✓ Cued Studio Workbench overlay metadata: ${TITLE}"

# 4. Enable macOS Presentation Mode
"${SCRIPT_DIR}/presentation-mode.sh" on --hide-apps

echo "------------------------------------------------------------------"
echo "Next steps in OBS Studio:"
echo "  1. Open OBS Studio and select:"
echo "     - Scene Collection: Live Screenshare"
echo "     - Profile:          Studio Workbench"
echo "  2. Option-click the Clock/Date in the menu bar to enable Focus/DND."
echo "  3. Confirm External Monitor (Full Screen), Mic/Aux, and Browser Audio (Chrome)."
echo "  4. Click Start Recording, then Start Streaming."
echo "  5. When done, stop OBS and run: ./obs/scripts/go-live-prep.sh --off"
echo "=================================================================="
