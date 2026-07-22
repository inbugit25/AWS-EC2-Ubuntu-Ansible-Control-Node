#!/bin/bash

set -eux

apt-get update -y

apt-get install -y \
python3 \
python3-pip \
python3-venv \
git \
curl \
wget \
zip \
unzip \
sshpass \
awscli

mkdir -p /home/ubuntu/ansible-tutorial

cd /home/ubuntu/ansible-tutorial

python3 -m venv .venv

source .venv/bin/activate

pip install --upgrade pip

pip install ansible==11.1.0

ansible-galaxy collection install amazon.aws
ansible-galaxy collection install community.aws

cat > /home/ubuntu/ansible-tutorial/ansible.cfg <<EOF
[defaults]
host_key_checking = False
forks = 20
timeout = 30
inventory = inventory.ini
EOF

cat > /home/ubuntu/ansible-tutorial/inventory.ini <<EOF
[local]
localhost ansible_connection=local
EOF

chown -R ubuntu:ubuntu /home/ubuntu/ansible-tutorial

/home/ubuntu/ansible-tutorial/.venv/bin/ansible --version \
> /home/ubuntu/ansible-version.txt

echo "Installation Complete" \
> /home/ubuntu/build-success.txt
