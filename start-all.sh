#!/bin/bash

# Ensure we're relative to the workspace directory
WORKSPACE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Arrays of the Repositories
REPOS=(
  "header-ng-mfe-remote-app"
  "footer-remote-app"
  "product-listing-mfe-remote-app"
  "product-create-updated-remote-app"
  "product-ng-host-app"
)

echo "Starting all MicroFrontends in the current IDE terminal..."

for REPO in "${REPOS[@]}"; do
  REPO_PATH="$WORKSPACE_DIR/$REPO"
  
  if [ -d "$REPO_PATH" ]; then
    echo "Booting $REPO in the background..."
    # cd into path and run npm start in the background of this same terminal
    (cd "$REPO_PATH" && npm start) &
  else
    echo "Directory not found: $REPO_PATH"
  fi
done

echo "All apps are launching! Their logs will populate directly into this terminal window."
echo "Press Ctrl+C to stop all of them at once."

# Wait for all background jobs to finish or for the user to press Ctrl+C
wait
