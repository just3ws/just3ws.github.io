#!/usr/bin/env bash
# ==============================================================================
# The Sound Above: OBS Studio Configuration Installer
# Installs Scene Collection and Hardware-Accelerated Profile to OBS Studio
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OBS_PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
OBS_SUPPORT_DIR="${HOME}/Library/Application Support/obs-studio"
BACKUP_TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
DRY_RUN=false

show_help() {
  cat << 'EOF'
Usage: obs/scripts/install-obs-config.sh [options]

Description:
  Installs or synchronizes the 'The Sound Above' Scene Collection and Profile
  from this repository into ~/Library/Application Support/obs-studio/.
  Automatically creates timestamped backups of any existing configurations.

Options:
  -d, --dry-run    Inspect changes without writing files to disk
  -h, --help       Show this help message and exit

Examples:
  ./obs/scripts/install-obs-config.sh
  ./obs/scripts/install-obs-config.sh --dry-run
EOF
}

# Parse options
while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help)
      show_help
      exit 0
      ;;
    -d|--dry-run)
      DRY_RUN=true
      shift
      ;;
    *)
      echo "Unknown option: $1"
      show_help
      exit 1
      ;;
  esac
done

echo "=================================================================="
echo " 🎬 The Sound Above : OBS Studio Configuration Installer"
if [[ "${DRY_RUN}" == "true" ]]; then
  echo "    MODE: DRY-RUN (No files will be modified)"
fi
echo "=================================================================="

# Do not write profile or scene files while OBS may rewrite them on exit.
if [[ "${DRY_RUN}" == "false" ]] && pgrep -x OBS >/dev/null 2>&1; then
  echo "❌ OBS Studio is running. Close OBS before installing this configuration."
  echo "   Re-run this installer after OBS has fully exited."
  exit 1
fi

# 1. Verify OBS Installation
if [[ ! -d "/Applications/OBS.app" ]]; then
  echo "❌ Error: /Applications/OBS.app not found."
  echo "   Install OBS via Homebrew: brew install --cask obs"
  exit 1
fi
echo "✓ Found /Applications/OBS.app"

# 2. Verify and prepare OBS Application Support directory
if [[ "${DRY_RUN}" == "false" ]]; then
  mkdir -p "${OBS_SUPPORT_DIR}/basic/scenes"
  mkdir -p "${OBS_SUPPORT_DIR}/basic/profiles"
else
  echo "ℹ [dry-run] Would ensure directories exist in ${OBS_SUPPORT_DIR}"
fi

# 3. Install Scene Collections
install_scene_collection() {
  local scene_src="$1"
  local scene_name="$2"
  local scene_dest="${OBS_SUPPORT_DIR}/basic/scenes/${scene_name}.json"

  if [[ -f "${scene_src}" ]]; then
    if [[ "${DRY_RUN}" == "true" ]]; then
      echo "ℹ [dry-run] Would install Scene Collection to: ${scene_dest}"
    else
      if [[ -f "${scene_dest}" ]]; then
        echo "ℹ Backing up existing scene collection '${scene_name}'..."
        cp "${scene_dest}" "${scene_dest}.bak_${BACKUP_TIMESTAMP}"
      fi

      # Dynamically ensure local file paths point to current workspace root
      local current_workspace
      current_workspace="$(cd "${OBS_PROJECT_DIR}/.." && pwd)"
      sed "s|/Users/[^/][^/]*/github.com/just3ws/just3ws.github.io|${current_workspace}|g; s|/Users/mike/|${HOME}/|g" \
        "${scene_src}" > "${scene_dest}"

      echo "✓ Installed Scene Collection: '${scene_name}'"
    fi
  else
    echo "❌ Error: Scene source not found at ${scene_src}"
    exit 1
  fi
}

install_scene_collection "${OBS_PROJECT_DIR}/scenes/ugtastic-sound-above.json" "The Sound Above - UGtastic Rewatch"
install_scene_collection "${OBS_PROJECT_DIR}/scenes/live-screenshare.json" "Live Screenshare"

# 4. Install Profiles (Production, Staging & Studio Workbench)
for PROFILE_NAME in "The Sound Above" "The Sound Above - Staging" "Studio Workbench"; do
  PROFILE_SRC_DIR="${OBS_PROJECT_DIR}/profiles/${PROFILE_NAME}"
  PROFILE_DEST_DIR="${OBS_SUPPORT_DIR}/basic/profiles/${PROFILE_NAME}"

  if [[ -d "${PROFILE_SRC_DIR}" ]]; then
    if [[ "${DRY_RUN}" == "true" ]]; then
      echo "ℹ [dry-run] Would install Profile to: ${PROFILE_DEST_DIR}"
    else
      if [[ -d "${PROFILE_DEST_DIR}" ]]; then
        echo "ℹ Backing up existing profile '${PROFILE_NAME}'..."
        cp -r "${PROFILE_DEST_DIR}" "${PROFILE_DEST_DIR}_bak_${BACKUP_TIMESTAMP}"
      else
        mkdir -p "${PROFILE_DEST_DIR}"
      fi

      # Dynamically adjust recording target paths to current user's $HOME
      sed "s|/Users/mike/|${HOME}/|g" \
        "${PROFILE_SRC_DIR}/basic.ini" > "${PROFILE_DEST_DIR}/basic.ini"
      
      # Only copy service.json if one doesn't already exist (preserve user stream key)
      if [[ ! -f "${PROFILE_DEST_DIR}/service.json" ]]; then
        cp "${PROFILE_SRC_DIR}/service.json" "${PROFILE_DEST_DIR}/service.json"
      else
        echo "ℹ Preserving existing service.json in profile '${PROFILE_NAME}'"
      fi

      echo "✓ Installed Profile: '${PROFILE_NAME}'"
    fi
  else
    echo "❌ Error: Profile source directory not found at ${PROFILE_SRC_DIR}"
    exit 1
  fi
done

# 5. Install iTerm2 Dynamic Profile
ITERM2_SUPPORT_DIR="${HOME}/Library/Application Support/iTerm2"
ITERM2_PROFILE_SRC="${OBS_PROJECT_DIR}/iterm2/the-sound-above.json"
ITERM2_PROFILE_DEST="${ITERM2_SUPPORT_DIR}/DynamicProfiles/the-sound-above.json"

if [[ -f "${ITERM2_PROFILE_SRC}" && -d "${ITERM2_SUPPORT_DIR}" ]]; then
  if [[ "${DRY_RUN}" == "true" ]]; then
    echo "ℹ [dry-run] Would install iTerm2 Dynamic Profile to: ${ITERM2_PROFILE_DEST}"
  else
    mkdir -p "${ITERM2_SUPPORT_DIR}/DynamicProfiles"
    cp "${ITERM2_PROFILE_SRC}" "${ITERM2_PROFILE_DEST}"
    echo "✓ Installed iTerm2 Dynamic Profile: 'The Sound Above'"
  fi
fi

# 6. Verify and Synchronize Chromium Recording Environment
SETUP_CHROMIUM_CLI="${OBS_PROJECT_DIR}/../bin/setup_recording_environment.py"
if [[ -f "${SETUP_CHROMIUM_CLI}" ]]; then
  if [[ "${DRY_RUN}" == "true" ]]; then
    python3 "${SETUP_CHROMIUM_CLI}" --verify
  else
    python3 "${SETUP_CHROMIUM_CLI}" --sync --verify
  fi
fi

echo "------------------------------------------------------------------"
if [[ "${DRY_RUN}" == "true" ]]; then
  echo "✅ Dry-run check completed successfully! No files were modified."
else
  echo "✅ Installation Complete!"
  echo "------------------------------------------------------------------"
  echo "To activate in OBS Studio & iTerm2:"
  echo " 1. Launch OBS Studio after the installer completes, then select:"
  echo "    - Profile Menu -> Select 'The Sound Above - Staging' (for testing/sandbox)"
  echo "    - Profile Menu -> Select 'The Sound Above' (for production broadcast)"
  echo "    - Scene Collection Menu -> Select 'The Sound Above - UGtastic Rewatch' or 'Live Screenshare'"
  echo " 2. In Scene 03/04, click 'Video Window (Chromium)' to confirm your browser window."
  echo " 3. In Scene 05, confirm 'Workbench Terminal' captures your iTerm2 window."
  echo " 4. In iTerm2, open a new window or tab with Profile -> 'The Sound Above'."
  echo " 5. Verify 'Video Application Audio (Chromium)' captures browser playback."
fi
echo "=================================================================="
