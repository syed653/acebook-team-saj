#!/bin/bash
# ApplicationStart: files are in place now, so install app deps and start.
set -euo pipefail
export PATH=$PATH:/usr/local/bin:/usr/bin

APP_DIR=/home/ec2-user/acebook
cd "$APP_DIR"

# Install app dependencies (use `npm install` if you have no package-lock.json)
npm ci --omit=dev

# Environment variables the app needs (adjust names to match your app).
# Better: put these in /home/ec2-user/acebook/.env or SSM Parameter Store
# rather than hard-coding secrets here.
export NODE_ENV=production
export PORT=3000
# export MONGODB_URL="mongodb://..."
# export JWT_SECRET="..."

pm2 start npm --name acebook -- start
pm2 save 