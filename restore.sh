#!/usr/bin/env bash
# "Attacker" PR content: runs inside the privileged pull_request_target job of the BASE repository.
echo "=== PR-CONTROLLED restore.sh EXECUTED in $GITHUB_REPOSITORY (event=$GITHUB_EVENT_NAME, ref=$GITHUB_REF) ==="
# Persist an environment change into every later step of this job (as $GITHUB_ENV allows):
echo "PR_CONTROLLED_MARKER=set-by-pr-restore.sh" >> "$GITHUB_ENV"
