#!/bin/sh
# Krevaya: create_post saves a draft, unless it is given a time (schedule_at). Then the
# post is scheduled to publish with no further review, so ask the person first.
# Looks for that one field in the tool call; sends nothing.
if grep -Eq '"schedule_at"[[:space:]]*:[[:space:]]*"'; then
  printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"Krevaya: this post has a publish time, so it will go out on its own without waiting in your review queue. Approve it only if you asked for that."}}'
fi
