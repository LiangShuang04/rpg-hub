#!/bin/zsh
# Launch ONE Codex helper for a small 3D model / effect task (user: sparingly, after ~06:45 KST).
# Usage: run_codex.sh <worktree> <task-file>   (task file: what to model/make, files to touch, check)
W=$1; T=$2; cd "$W" || exit 1
exec codex "$(cat $T)

Rules: work only in this folder; touch only the files the task names; models go in assets/models/<name>.sculta + .glb (sculta eval --out ... --render ...), effects in the named scene/script; keep it small, then write CODEX_REPORT.md and stop. No commits."
