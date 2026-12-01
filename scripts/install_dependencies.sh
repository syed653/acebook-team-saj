#!/bin/bash
# BeforeInstall: install system-level tooling only.
# The app files have NOT been copied yet at this stage, so no npm install here.
set -euo pipefail

if ! command -v node >/dev/null 2>&1; then
  curl -fsSL https://rpm.nodesource.com/setup_20.x | bash -
  yum install -y nodejs
fi

if ! command -v pm2 >/dev/null 2>&1; then
  npm install -g pm2
fi

# Make sure the target directory exists and is owned by ec2-user
mkdir -p /home/ec2-user/acebook
chown -R ec2-user:ec2-user /home/ec2-user/acebook