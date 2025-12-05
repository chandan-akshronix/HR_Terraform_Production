#!/bin/bash

# Update and Install Essentials
apt-get update -y
apt-get install -y openjdk-17-jdk wget apt-transport-https gnupg lsb-release ca-certificates curl software-properties-common

# ----------------------
# 0. Configure Swap (Crucial for small VMs)
# ----------------------
# Create 4GB swap file to prevent OOM kills on 4GB RAM VM
fallocate -l 4G /swapfile
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile
echo '/swapfile none swap sw 0 0' | tee -a /etc/fstab


# ----------------------
# 1. Install Docker
# ----------------------
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null
apt-get update -y
apt-get install -y docker-ce docker-ce-cli containerd.io
systemctl enable docker
systemctl start docker
chmod 666 /var/run/docker.sock

# ----------------------
# 2. Run SonarQube (Docker)
# ----------------------
# Increase map count for Elasticsearch (required by SonarQube)
sysctl -w vm.max_map_count=262144
echo "vm.max_map_count=262144" >> /etc/sysctl.conf
docker run -d --name sonarqube -p 9000:9000 --restart always sonarqube:lts-community

# ----------------------
# 3. Run Nexus (Docker)
# ----------------------
docker run -d --name nexus -p 8081:8081 --restart always sonatype/nexus3
