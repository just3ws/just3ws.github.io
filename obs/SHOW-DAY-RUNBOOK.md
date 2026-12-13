# Studio Workbench Show-Day Runbook (Frozen Baseline)

This rig is frozen for the next 5 streams. Do not refactor scripts, OBS scenes, or pipeline code on show day.

## 1. Pre-Flight (60 Seconds)

1. Run the one-command workstation prep:
   ```bash
   ./obs/scripts/go-live-prep.sh -t "Studio Workbench: <Topic>" -s "<Subtitle>"
   ```
2. Option-click the macOS Clock/Date in the menu bar to turn on **Focus / Do Not Disturb**.
3. *(Optional, only if you want a brand-new titled broadcast instead of the persistent `DwM2hv9GB4I` stream):*
   ```bash
   mp live create \
     --title "Studio Workbench: <Topic>" \
     --privacy public \
     --playlist PLHsdpV47tSqk \
     --replace-bound \
     --apply
   ```
   `--replace-bound` ensures `Default stream key` maps 1:1 to a single broadcast with `autoStart=true` and `autoStop=true`.

## 2. In OBS Studio

1. Confirm **Scene Collection**: `Live Screenshare` and **Profile**: `Studio Workbench`.
2. Pre-stage any media files or browser tabs you plan to play *before* going live.
3. Confirm audio meters: **Mic/Aux** (Track 1) and **Browser Audio** (Track 2). Do a 5-second local test recording if you changed mic distance.
4. Click **Start Recording** first (local `.mov`/multi-track safety net), then **Start Streaming**.

## 3. Wrap-Up (30 Seconds)

1. Click **Stop Streaming**, wait 5 seconds, then click **Stop Recording**.
2. Close OBS, then restore your Mac:
   ```bash
   ./obs/scripts/go-live-prep.sh --off
   ```
3. Option-click the Clock/Date to turn off Focus/DND.
4. Your local recording lands in `~/Movies/` and can be archived or staged into `~/ai/media-pipeline/just3ws-mike/studio-workbench/staged/` when ready.
