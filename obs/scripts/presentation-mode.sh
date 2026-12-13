#!/usr/bin/env bash
# ==============================================================================
# macOS Presentation Mode Toggle for Live Screensharing
# Saves original preferences before applying safe screenshare defaults, and
# restores them cleanly when finished.
# ==============================================================================
set -euo pipefail

STATE_DIR="${XDG_STATE_HOME:-${HOME}/.local/state}/presentation-mode"
STATE_FILE="${STATE_DIR}/state.json"
FOCUS_ON_SHORTCUT="${PRESENTATION_FOCUS_ON_SHORTCUT:-Presentation Focus On}"
FOCUS_OFF_SHORTCUT="${PRESENTATION_FOCUS_OFF_SHORTCUT:-Presentation Focus Off}"
HIDE_APPS=false

SENSITIVE_APPS=(
  "Messages"
  "Mail"
  "Slack"
  "Discord"
  "1Password"
  "Calendar"
  "Notes"
  "WhatsApp"
  "Signal"
  "Telegram"
)

show_help() {
  cat << 'EOF'
Usage: obs/scripts/presentation-mode.sh <command> [options]

Commands:
  on          Save current macOS preferences and enable presentation mode
  off         Restore original macOS preferences and disable presentation mode
  status      Show current presentation mode state and display/app checks
  preflight   Run privacy and display readiness checks without changing state

Options:
  --hide-apps Hide sensitive personal/messaging apps via AppleScript on 'on'
  -h, --help  Show this help message and exit

Environment:
  PRESENTATION_FOCUS_ON_SHORTCUT   Shortcut name for enabling Focus/DND
                                   (default: "Presentation Focus On")
  PRESENTATION_FOCUS_OFF_SHORTCUT  Shortcut name for disabling Focus/DND
                                   (default: "Presentation Focus Off")
EOF
}

read_default() {
  local domain="$1"
  local key="$2"
  local val
  if val="$(defaults read "${domain}" "${key}" 2>/dev/null)"; then
    printf '%s' "${val}"
  else
    printf '__UNSET__'
  fi
}

write_or_delete_default() {
  local domain="$1"
  local key="$2"
  local val_type="$3"
  local val="$4"
  if [[ "${val}" == "__UNSET__" ]]; then
    defaults delete "${domain}" "${key}" 2>/dev/null || true
  else
    case "${val_type}" in
      bool)
        if [[ "${val}" == "1" || "${val}" == "true" || "${val}" == "YES" ]]; then
          defaults write "${domain}" "${key}" -bool true
        else
          defaults write "${domain}" "${key}" -bool false
        fi
        ;;
      int)
        defaults write "${domain}" "${key}" -int "${val}"
        ;;
      *)
        defaults write "${domain}" "${key}" "${val}"
        ;;
    esac
  fi
}

shortcut_exists() {
  local target="$1"
  command -v shortcuts >/dev/null 2>&1 || return 1
  shortcuts list 2>/dev/null | grep -Fxq "${target}"
}

check_sensitive_apps() {
  local action="${1:-warn}"
  local running=()
  local app
  for app in "${SENSITIVE_APPS[@]}"; do
    if pgrep -xq "${app}" 2>/dev/null; then
      running+=("${app}")
      if [[ "${action}" == "hide" ]]; then
        osascript -e "tell application \"System Events\" to set visible of process \"${app}\" to false" 2>/dev/null || true
      fi
    fi
  done

  if [[ ${#running[@]} -gt 0 ]]; then
    if [[ "${action}" == "hide" ]]; then
      echo "  ✓ Hid sensitive apps: ${running[*]}"
    else
      echo "  ! Sensitive apps currently running: ${running[*]}"
      echo "    Consider hiding/quitting them or re-running with --hide-apps."
    fi
  else
    echo "  ✓ No common messaging/mail/password apps detected running."
  fi
}

check_displays() {
  local display_summary
  display_summary="$(swift -e '
import CoreGraphics
var count: UInt32 = 0
CGGetActiveDisplayList(0, nil, &count)
var displays = [CGDirectDisplayID](repeating: 0, count: Int(count))
CGGetActiveDisplayList(count, &displays, &count)
for d in displays {
    let b = CGDisplayBounds(d)
    let kind = CGDisplayIsBuiltin(d) != 0 ? "builtin" : "external"
    let mainTag = CGDisplayIsMain(d) != 0 ? "main" : "secondary"
    print("  - Display \(d) (\(kind), \(mainTag)): \(Int(b.size.width))x\(Int(b.size.height))")
}
' 2>/dev/null || true)"
  if [[ -n "${display_summary}" ]]; then
    echo "Displays:"
    echo "${display_summary}"
  fi
}

cmd_on() {
  mkdir -p "${STATE_DIR}"
  if [[ -f "${STATE_FILE}" ]]; then
    echo "Presentation mode is already active (state: ${STATE_FILE})."
    echo "Run '$0 off' first if you want to restore and re-capture baseline preferences."
    cmd_status
    return 0
  fi

  local orig_create_desktop orig_dock_autohide orig_dock_recents orig_ss_thumb
  orig_create_desktop="$(read_default com.apple.finder CreateDesktop)"
  orig_dock_autohide="$(read_default com.apple.dock autohide)"
  orig_dock_recents="$(read_default com.apple.dock show-recents)"
  orig_ss_thumb="$(read_default com.apple.screencapture show-thumbnail)"

  # Keep display and system awake during live stream
  nohup caffeinate -d -i -m >/dev/null 2>&1 &
  local caffeinate_pid=$!

  python3 - "${STATE_FILE}" "${orig_create_desktop}" "${orig_dock_autohide}" "${orig_dock_recents}" "${orig_ss_thumb}" "${caffeinate_pid}" << 'PYEOF'
import json, sys, datetime
state_file, cd, da, dr, st, cpid = sys.argv[1:7]
data = {
    "activated_at": datetime.datetime.now().isoformat(),
    "caffeinate_pid": int(cpid),
    "defaults": {
        "com.apple.finder:CreateDesktop": cd,
        "com.apple.dock:autohide": da,
        "com.apple.dock:show-recents": dr,
        "com.apple.screencapture:show-thumbnail": st,
    }
}
with open(state_file, "w") as f:
    json.dump(data, f, indent=2)
PYEOF

  echo "Enabling macOS Presentation Mode..."

  if [[ "${orig_create_desktop}" != "0" && "${orig_create_desktop}" != "false" ]]; then
    defaults write com.apple.finder CreateDesktop -bool false
    killall Finder 2>/dev/null || true
  fi
  echo "  ✓ Desktop icons hidden"

  local restart_dock=false
  if [[ "${orig_dock_autohide}" != "1" && "${orig_dock_autohide}" != "true" ]]; then
    defaults write com.apple.dock autohide -bool true
    restart_dock=true
  fi
  if [[ "${orig_dock_recents}" != "0" && "${orig_dock_recents}" != "false" ]]; then
    defaults write com.apple.dock show-recents -bool false
    restart_dock=true
  fi
  if [[ "${restart_dock}" == "true" ]]; then
    killall Dock 2>/dev/null || true
  fi
  echo "  ✓ Dock set to auto-hide with recent apps hidden"

  defaults write com.apple.screencapture show-thumbnail -bool false
  echo "  ✓ Floating screenshot thumbnails disabled"
  echo "  ✓ Display/system sleep prevented (caffeinate pid ${caffeinate_pid})"

  if shortcut_exists "${FOCUS_ON_SHORTCUT}"; then
    shortcuts run "${FOCUS_ON_SHORTCUT}"
    echo "  ✓ Focus/DND enabled via Shortcut '${FOCUS_ON_SHORTCUT}'"
  else
    echo "  ! Focus/DND: macOS requires a Shortcut or menu bar toggle for Focus."
    echo "    Quick toggle now: Option-click the Clock/Date in the top-right menu bar."
    echo "    Optional 1-time setup: create Shortcuts '${FOCUS_ON_SHORTCUT}' and '${FOCUS_OFF_SHORTCUT}'."
  fi

  if [[ "${HIDE_APPS}" == "true" ]]; then
    check_sensitive_apps hide
  else
    check_sensitive_apps warn
  fi

  check_displays
  echo "Presentation mode ON. Run '$0 off' when finished to restore all preferences."
}

cmd_off() {
  if [[ ! -f "${STATE_FILE}" ]]; then
    echo "Presentation mode is not active (no state file at ${STATE_FILE})."
    return 0
  fi

  echo "Restoring original macOS preferences..."

  local parsed
  parsed="$(python3 - "${STATE_FILE}" << 'PYEOF'
import json, sys
with open(sys.argv[1]) as f:
    d = json.load(f)
defs = d.get("defaults", {})
print(d.get("caffeinate_pid", ""))
print(defs.get("com.apple.finder:CreateDesktop", "__UNSET__"))
print(defs.get("com.apple.dock:autohide", "__UNSET__"))
print(defs.get("com.apple.dock:show-recents", "__UNSET__"))
print(defs.get("com.apple.screencapture:show-thumbnail", "__UNSET__"))
PYEOF
)"

  local cpid orig_cd orig_da orig_dr orig_st
  cpid="$(printf '%s\n' "${parsed}" | sed -n '1p')"
  orig_cd="$(printf '%s\n' "${parsed}" | sed -n '2p')"
  orig_da="$(printf '%s\n' "${parsed}" | sed -n '3p')"
  orig_dr="$(printf '%s\n' "${parsed}" | sed -n '4p')"
  orig_st="$(printf '%s\n' "${parsed}" | sed -n '5p')"

  if [[ -n "${cpid}" ]] && kill -0 "${cpid}" 2>/dev/null; then
    kill "${cpid}" 2>/dev/null || true
    echo "  ✓ Stopped caffeinate (pid ${cpid})"
  fi

  local cur_cd cur_da cur_dr
  cur_cd="$(read_default com.apple.finder CreateDesktop)"
  cur_da="$(read_default com.apple.dock autohide)"
  cur_dr="$(read_default com.apple.dock show-recents)"

  write_or_delete_default com.apple.finder CreateDesktop bool "${orig_cd}"
  if [[ "${cur_cd}" != "${orig_cd}" ]]; then
    killall Finder 2>/dev/null || true
  fi
  echo "  ✓ Restored Finder CreateDesktop (${orig_cd})"

  write_or_delete_default com.apple.dock autohide bool "${orig_da}"
  write_or_delete_default com.apple.dock show-recents bool "${orig_dr}"
  if [[ "${cur_da}" != "${orig_da}" || "${cur_dr}" != "${orig_dr}" ]]; then
    killall Dock 2>/dev/null || true
  fi
  echo "  ✓ Restored Dock autohide (${orig_da}) and show-recents (${orig_dr})"

  write_or_delete_default com.apple.screencapture show-thumbnail bool "${orig_st}"
  echo "  ✓ Restored screencapture show-thumbnail (${orig_st})"

  if shortcut_exists "${FOCUS_OFF_SHORTCUT}"; then
    shortcuts run "${FOCUS_OFF_SHORTCUT}"
    echo "  ✓ Focus/DND restored via Shortcut '${FOCUS_OFF_SHORTCUT}'"
  else
    echo "  ! If you turned on Do Not Disturb manually, Option-click the Clock/Date to turn it off."
  fi

  rm -f "${STATE_FILE}"
  echo "Presentation mode OFF."
}

cmd_status() {
  if [[ -f "${STATE_FILE}" ]]; then
    echo "Presentation mode: ACTIVE"
    cat "${STATE_FILE}"
  else
    echo "Presentation mode: INACTIVE"
  fi
  echo "Current macOS settings:"
  echo "  Finder CreateDesktop:          $(read_default com.apple.finder CreateDesktop)"
  echo "  Dock autohide:                 $(read_default com.apple.dock autohide)"
  echo "  Dock show-recents:             $(read_default com.apple.dock show-recents)"
  echo "  Screencapture show-thumbnail:  $(read_default com.apple.screencapture show-thumbnail)"
  check_sensitive_apps warn
  check_displays
}

if [[ $# -eq 0 ]]; then
  show_help
  exit 1
fi

COMMAND="$1"
shift

while [[ $# -gt 0 ]]; do
  case "$1" in
    --hide-apps)
      HIDE_APPS=true
      shift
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

case "${COMMAND}" in
  on)
    cmd_on
    ;;
  off)
    cmd_off
    ;;
  status|preflight)
    cmd_status
    ;;
  -h|--help|help)
    show_help
    ;;
  *)
    echo "Unknown command: ${COMMAND}"
    show_help
    exit 1
    ;;
esac
