#!/bin/bash

export PATH=$PATH:/usr/local/bin:/usr/bin

if command -v pm2 >/dev/null 2>&1; then
  pm2 stop acebook 2>/dev/null || true
  pm2 delete acebook 2>/dev/null || true
fi
exit 0