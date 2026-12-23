#!/bin/sh
# curl -fsSL https://netanelcyber.github.io/syslog-agent-apt/install.sh | sudo sh
set -e
install -d -m 755 /etc/apt/keyrings
curl -fsSL "https://netanelcyber.github.io/syslog-agent-apt/syslog-agent-archive-keyring.gpg" -o /etc/apt/keyrings/syslog-agent-archive-keyring.gpg
curl -fsSL "https://netanelcyber.github.io/syslog-agent-apt/syslog-agent.sources" -o /etc/apt/sources.list.d/syslog-agent.sources
apt-get update
apt-get install -y syslog-agent
