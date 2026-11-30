#!/bin/bash
# Renders the Hatchery 8-25-2026 reel (60 fps, no bitrate cap, 720p, Guaraldi-style track from cache) in the background.
# ANTHROPIC_API_KEY is unset so no API calls can be made.
# Log: ~/highlights/Hatchery 8-25-2026/render-60fps.log
OUT="$HOME/highlights/Hatchery 8-25-2026"
mkdir -p "$OUT"
cd "$HOME/video-highlights" || exit 1
env -u ANTHROPIC_API_KEY nohup .venv/bin/highlights-reel -i "$HOME/highlights" -o "$OUT" --folder 'Hatchery 8-25-2026' \
  --aspect 16:9 --title 'The Hatchery 8-25-2026' --outro \
  --credit 'Filmed by John Akagi edited by @billanu' --batch --verify --clip-names \
  --music \
  --music-style "Vince Guaraldi style jazz piano trio: warm, playful, singable piano melody in octaves, lush chords, upright bass, brushes, original" \
  --music-variety --sharpen 0.5 --fps 60 > "$OUT/render-60fps.log" 2>&1 < /dev/null &
echo "Started (pid $!). Follow it with: tail -f \"$OUT/render-60fps.log\""
