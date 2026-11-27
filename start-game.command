#!/bin/bash
cd "$(dirname "$0")"
(sleep 1; open "http://localhost:8765/sokoot.html" 2>/dev/null || xdg-open "http://localhost:8765/sokoot.html") &
python3 -m http.server 8765
