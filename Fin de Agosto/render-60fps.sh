#!/bin/bash
# Fin de Agosto combo reel: 8-23, 8-25, 8-26, 8-27; one title/outro; each day's saved music; 60 fps, no cap.
# ANTHROPIC_API_KEY is unset so no API calls can be made (all clip checks, Haiku crops and compositions are cached).
OUT="$HOME/highlights/Fin de Agosto"
cd "$HOME/video-highlights" || exit 1
env -u ANTHROPIC_API_KEY nohup .venv/bin/highlights-reel -i "$HOME/highlights" -o "$OUT" \
  --folder 'Hatchery 8-23-2026' --folder 'Hatchery 8-25-2026' --folder 'Hatchery 8-26-2026' --folder 'Hatchery 8-27-2026' \
  --aspect 16:9 --title 'Fin de Agosto' --outro --credit 'Filmed by John Akagi edited by @billanu' \
  --batch --verify --clip-names --music --sharpen 0.5 --fps 60 > "$OUT/render-60fps.log" 2>&1 < /dev/null &
echo "Started (pid $!)"
