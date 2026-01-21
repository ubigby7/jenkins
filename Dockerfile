FROM jenkins/jenkins:2.528.3-jdk17

USER root
RUN apt-get update && apt-get install -y docker.io

COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

ENTRYPOINT ["/usr/bin/tini", "--", "/docker-entrypoint.sh"]
