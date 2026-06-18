#!/bin/bash

sudo apt update
sudo apt install fontconfig openjdk-21-jre -y
java -version


sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt update

sudo apt install jenkins -y

sudo apt install docker.io -y

sudo usermod -aG docker ubuntu


# 1. Add the jenkins user to the docker group
sudo usermod -aG docker jenkins

# 2. Restart Jenkins so the group membership takes effect
#    (most reliable way – newgrp or logout/login sometimes don't fully propagate in daemons)
sudo systemctl restart jenkins
