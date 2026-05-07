#!/bin/bash
set -e

systemctl enable snap.amazon-ssm-agent.amazon-ssm-agent.service || true
systemctl start snap.amazon-ssm-agent.amazon-ssm-agent.service || true

apt-get update -y
apt-get install -y nginx
systemctl start nginx
systemctl enable nginx
