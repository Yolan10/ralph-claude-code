#!/bin/bash
# ============================================================
# STAYCATION 26 — RALPH-CEPTION LAUNCHER
# Launches 4 parallel ralph loops + monitor in tmux
# Usage: bash scripts/launch_tmux.sh
# ============================================================

SESSION="staycation26"
PROJECT_DIR="/home/fortress/ralph/ralph-claude-code/staycation_26"
RALPH="$HOME/.local/bin/ralph"

# Kill existing session if running
tmux kill-session -t "$SESSION" 2>/dev/null

# Create new session — window 0: FLIGHTS
tmux new-session -d -s "$SESSION" -n "✈ FLIGHTS" -x 220 -y 50

# Window 1: BALI
tmux new-window -t "$SESSION" -n "🌴 BALI"

# Window 2: PHUKET
tmux new-window -t "$SESSION" -n "🏖 PHUKET"

# Window 3: CHIANG MAI
tmux new-window -t "$SESSION" -n "🏔 CHIANGMAI"

# Window 4: MONITOR
tmux new-window -t "$SESSION" -n "📊 MONITOR"

# Window 5: SHELL (control panel)
tmux new-window -t "$SESSION" -n "🖥 SHELL"

# ---- Launch ralph in each loop window ----

# FLIGHTS loop
tmux send-keys -t "$SESSION:0" \
  "cd $PROJECT_DIR && $RALPH --prompt .ralph/PROMPT_FLIGHTS.md --calls 30 --timeout 20 --live 2>&1 | tee logs/tmux_flights.log" Enter

sleep 2

# BALI loop
tmux send-keys -t "$SESSION:1" \
  "cd $PROJECT_DIR && $RALPH --prompt .ralph/PROMPT_BALI.md --calls 30 --timeout 20 --live 2>&1 | tee logs/tmux_bali.log" Enter

sleep 2

# PHUKET loop
tmux send-keys -t "$SESSION:2" \
  "cd $PROJECT_DIR && $RALPH --prompt .ralph/PROMPT_PHUKET.md --calls 30 --timeout 20 --live 2>&1 | tee logs/tmux_phuket.log" Enter

sleep 2

# CHIANG MAI loop
tmux send-keys -t "$SESSION:3" \
  "cd $PROJECT_DIR && $RALPH --prompt .ralph/PROMPT_CHIANGMAI.md --calls 30 --timeout 20 --live 2>&1 | tee logs/tmux_chiangmai.log" Enter

sleep 2

# MONITOR window — split: top=ralph-monitor, bottom=live log tail
tmux send-keys -t "$SESSION:4" \
  "cd $PROJECT_DIR && $HOME/.local/bin/ralph-monitor 2>&1" Enter

# SHELL — control panel with status
tmux send-keys -t "$SESSION:5" \
  "cd $PROJECT_DIR && echo '=== STAYCATION26 RALPH-CEPTION ===' && echo 'Windows: 0=Flights 1=Bali 2=Phuket 3=ChiangMai 4=Monitor 5=Shell' && echo '' && watch -n 5 'echo \"--- LOG STATUS ---\"; wc -l logs/loop_*.md 2>/dev/null || echo \"(no outputs yet)\"; echo \"\"; echo \"--- RALPH STATUS ---\"; cat .ralph/status.json 2>/dev/null || echo \"(no status yet)\"'" Enter

# Focus on monitor window
tmux select-window -t "$SESSION:4"

echo ""
echo "=============================================="
echo "  STAYCATION26 RALPH-CEPTION LAUNCHED"
echo "=============================================="
echo ""
echo "  Session: $SESSION"
echo "  Windows:"
echo "    0  ✈  FLIGHTS    — ralph loop (live)"
echo "    1  🌴 BALI       — ralph loop (live)"
echo "    2  🏖  PHUKET     — ralph loop (live)"
echo "    3  🏔  CHIANGMAI  — ralph loop (live)"
echo "    4  📊 MONITOR    — ralph-monitor dashboard"
echo "    5  🖥  SHELL      — control panel"
echo ""
echo "  Attach:  tmux attach -t $SESSION"
echo "  Switch:  Ctrl+B then 0-5"
echo "  Detach:  Ctrl+B then D"
echo ""
echo "  Output files:"
echo "    logs/loop_flights_output.md"
echo "    logs/loop_bali_output.md"
echo "    logs/loop_phuket_output.md"
echo "    logs/loop_chiangmai_output.md"
echo ""
