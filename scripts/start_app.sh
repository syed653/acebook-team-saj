#!/bin/bash

set -euo pipefail
export PATH=$PATH:/usr/local/bin:/usr/bin

APP_DIR=/home/ec2-user/acebook
cd "$APP_DIR"

npm ci --omit=dev

export NODE_ENV=production
export PORT=3000

pm2 delete all 2>/dev/null || true
pm2 start ./bin/www --name acebook
pm2 save