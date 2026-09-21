#!/usr/bin/env -S LC_ALL=en_US.UTF-8 bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Photo & Memo Archival
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 📂

# Documentation:
# @raycast.description Archive photos & voice memos into the Obsidian vault, then rebuild author/keyword pages.

# Resolve repo root from this script's location (raycast/ -> repo root).
REPO="$(cd "$(dirname "$0")/.." && pwd)"

# archival_process.sh starts a detached tmux session that runs the archival and
# the reminders/author/keyword backfills, notifies, then closes itself.
bash "$REPO/obsidian/archival_process.sh"
