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

# MongoDB 7.0 (the app's database)
if ! command -v mongod >/dev/null 2>&1; then
  cat > /etc/yum.repos.d/mongodb-org-7.0.repo << 'EOF'
[mongodb-org-7.0]
name=MongoDB Repository
baseurl=https://repo.mongodb.org/yum/amazon/2023/mongodb-org/7.0/x86_64/
gpgcheck=1
enabled=1
gpgkey=https://pgp.mongodb.com/server-7.0.asc
EOF
  yum install -y mongodb-mongosh-shared-openssl3
  yum install -y mongodb-org
fi

systemctl enable --now mongod