#!/bin/bash
if [ ! -d "$HOME/.cache/ms-playwright" ]; then
  npx playwright install --with-deps chromium >/dev/null 2>&1
fi
exit 0
