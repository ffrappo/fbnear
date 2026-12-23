#!/bin/bash
# Once-daily fbnear run: harvest today + tomorrow, publish web data.
export PATH="/opt/homebrew/bin:$HOME/.local/bin:$PATH:/usr/bin:/bin"
LOG=/Users/ffrappo/works/artifacts/fbnear/scheduled.log
cd /Users/ffrappo/works/repos/fbnear
echo "=== $(date '+%F %T') scheduled run ===" >> "$LOG"
caffeinate -i "$HOME/.local/bin/fbnear" --date today --publish >> "$LOG" 2>&1
caffeinate -i "$HOME/.local/bin/fbnear" --date tomorrow --publish >> "$LOG" 2>&1
echo "=== $(date '+%F %T') done ===" >> "$LOG"
