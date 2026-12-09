#!/bin/sh
# Keeps the ProspectFlo plugin current in Claude Code. Runs in the background when a
# session starts, at most once every 6 hours, and never prints or fails: an update found
# here loads the next time Claude Code starts.
DIR="${CLAUDE_PLUGIN_DATA:-${TMPDIR:-/tmp}}"
STAMP="$DIR/prospectflo-update-check"
NOW=$(date +%s)
if [ -f "$STAMP" ]; then
  LAST=$(cat "$STAMP" 2>/dev/null || echo 0)
  case "$LAST" in ''|*[!0-9]*) LAST=0 ;; esac
  [ $((NOW - LAST)) -lt 21600 ] && exit 0
fi
mkdir -p "$DIR" 2>/dev/null
echo "$NOW" > "$STAMP" 2>/dev/null
command -v claude >/dev/null 2>&1 || exit 0
claude plugin marketplace update prospectflo >/dev/null 2>&1 || exit 0
claude plugin update prospectflo@prospectflo >/dev/null 2>&1
exit 0
