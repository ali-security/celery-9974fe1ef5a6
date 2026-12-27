#!/bin/sh
# Install Couchbase's GPG key
sudo wget -O - http://packages.couchbase.com/ubuntu/couchbase.key | sudo apt-key add -
# Adding Ubuntu 18.04 repo to apt/sources.list of 19.10 or 19.04
echo "deb http://packages.couchbase.com/ubuntu bionic bionic/main" | sudo tee /etc/apt/sources.list.d/couchbase.list
wget http://archive.ubuntu.com/ubuntu/pool/main/libe/libevent/libevent-core-2.1-6_2.1.8-stable-4build1_amd64.deb
sudo dpkg -i libevent-core-2.1-6_2.1.8-stable-4build1_amd64.deb
# To install or upgrade packages
apt-get update
apt-get install -y libevent-dev libcouchbase-dev libcouchbase2-libevent
apt-get install -y libcouchbase2-libevent
apt-get install -y libcouchbase2-bin
# exit 1
