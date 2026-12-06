#!/usr/bin/env bash
# ---
# name: voice_preview.sh
# domain: media
# purpose: Speak arbitrary text in Mike Hall's voice using cached Apple Silicon
#          Chatterbox Turbo (mlx-audio) conditioned on a reference WAV from the
#          voice corpus (optionally selected by mood/tone from dataset-v2).
# usage: bin/voice_preview.sh [--tone WARM] [--ref <wav>] "Text to speak"
# ---
set -euo pipefail

CORPUS_DIR="$HOME/ai/media-pipeline/just3ws-mike/the-sound-above/assets/voice-corpus"
REF_WAV="$CORPUS_DIR/h2n-calm-reflective-ref.wav"
MODEL="mlx-community/chatterbox-turbo-fp16"
TONE=""
OUT_DIR="/tmp/voice-preview"
mkdir -p "$OUT_DIR"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --tone)
      TONE="${2:-}"
      shift 2
      ;;
    --ref)
      REF_WAV="${2:-}"
      shift 2
      ;;
    --model)
      MODEL="${2:-}"
      shift 2
      ;;
    -h|--help)
      echo "Usage: bin/voice_preview.sh [--tone WARM|DEADPAN|...] [--ref <wav>] \"Text to speak\""
      exit 0
      ;;
    *)
      break
      ;;
  esac
done

if [[ -n "$TONE" ]]; then
  MATCHED="$(python3 - "$CORPUS_DIR/dataset-v2" "$TONE" <<'EOF'
import json, pathlib, sys
ds = pathlib.Path(sys.argv[1])
tone = sys.argv[2].lower()
m = json.loads((ds / "manifest.json").read_text(encoding="utf-8"))
for item in m:
    if item.get("tone") and tone in item["tone"].lower():
        print(ds / item["audio_path"])
        break
EOF
)"
  if [[ -n "$MATCHED" && -f "$MATCHED" ]]; then
    REF_WAV="$MATCHED"
  else
    echo "Warning: no clip found for tone '$TONE'; using default reference." >&2
  fi
fi

TEXT="${*:-}"
if [[ -z "$TEXT" ]]; then
  echo "Enter text to speak (Ctrl-D when done):"
  TEXT="$(cat)"
fi

echo "Reference: $REF_WAV"
uvx --from mlx-audio mlx_audio.tts.generate \
  --model "$MODEL" \
  --ref_audio "$REF_WAV" \
  --text "$TEXT" \
  --output_path "$OUT_DIR" \
  --file_prefix "preview" \
  --play
