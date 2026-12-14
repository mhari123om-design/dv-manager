#!/bin/bash
DIR="$(cd "$(dirname "$0")" && pwd)"
APP="file://$DIR/app/index.html"
if [ -d "/Applications/Google Chrome.app" ]; then
  open -a "Google Chrome" --args --app="$APP"
elif [ -d "/Applications/Microsoft Edge.app" ]; then
  open -a "Microsoft Edge" --args --app="$APP"
else
  open "$DIR/app/index.html"
fi
