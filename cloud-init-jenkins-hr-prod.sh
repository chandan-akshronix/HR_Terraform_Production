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
# 2. Install Jenkins
# ----------------------
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | tee /usr/share/keyrings/jenkins-keyring.asc > /dev/null
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/ | tee /etc/apt/sources.list.d/jenkins.list > /dev/null
apt-get update -y
apt-get install -y jenkins
systemctl enable jenkins
systemctl start jenkins
# Add jenkins user to docker group
usermod -aG docker jenkins

# ----------------------
# 3. Install Trivy
# ----------------------
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | apt-key add -
echo deb https://aquasecurity.github.io/trivy-repo/deb $(lsb_release -sc) main | tee -a /etc/apt/sources.list.d/trivy.list
apt-get update -y
apt-get install -y trivy

# ----------------------
# 4. Install Kubectl & Azure CLI
# ----------------------
curl -sL https://aka.ms/InstallAzureCLIDeb | bash
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
