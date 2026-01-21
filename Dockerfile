FROM jenkins/jenkins:2.528.3-jdk17

USER root

RUN apt-get update && apt-get install -y docker.io

RUN usermod -aG docker jenkins