#!/bin/bash
# Renders the Hatchery 8-25-2026 reel (30 fps, 2 Mb/s, Guaraldi-style track from cache) in the background.
# Log: ~/highlights/Hatchery 8-25-2026/render-2M.log
OUT="$HOME/highlights/Hatchery 8-25-2026"
mkdir -p "$OUT"
cd "$HOME/video-highlights" || exit 1
nohup .venv/bin/highlights-reel -i "$HOME/highlights" -o "$OUT" --folder 'Hatchery 8-25-2026' \
  --aspect 16:9 --title 'The Hatchery 8-25-2026' --outro \
  --credit 'Filmed by John Akagi edited by @billanu' --batch --verify --clip-names \
  --music \
  --music-style "Vince Guaraldi style jazz piano trio: warm, playful, singable piano melody in octaves, lush chords, upright bass, brushes, original" \
  --music-variety --sharpen 0.5 --maxrate > "$OUT/render-2M.log" 2>&1 < /dev/null &
echo "Started (pid $!). Follow it with: tail -f \"$OUT/render-2M.log\""
