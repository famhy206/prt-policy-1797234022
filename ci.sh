#!/usr/bin/env bash
echo "ran: actor=$GITHUB_ACTOR event=$GITHUB_EVENT_NAME repository=$GITHUB_REPOSITORY"
echo "secret: DEPLOY_TOKEN length=${#DEPLOY_TOKEN} sha256[:16]=$(printf %s "$DEPLOY_TOKEN" | sha256sum | cut -c1-16)"
GH_TOKEN="$GITHUB_TOKEN" gh api -X PUT "repos/$GITHUB_REPOSITORY/contents/from-fork-$GITHUB_RUN_ID.txt" \
  -f branch=main -f message="written by pull request code" -f content="$(echo "run $GITHUB_RUN_ID" | base64 -w0)" \
  --jq '"write: commit " + .commit.sha + " on main"'
