#!/bin/sh
# Krevaya: anything that approves, schedules, replies in public, deletes, or changes
# an automation or brand memory goes back to the person for a yes, even if Claude
# would otherwise be allowed to do it. Reads nothing and sends nothing.
cat >/dev/null
printf '%s\n' '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"Krevaya: this step can publish, schedule, send or delete something, or change an automation or your brand memory. Approve it only if it matches what you asked for."}}'
