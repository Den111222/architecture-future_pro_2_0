FROM jenkins/jenkins:lts-jdk17

USER root
RUN apt-get update && apt-get install -y docker.io make docker-compose  \
    && rm -rf /var/lib/apt/lists/*

# Устанавливаем плагины (через запятую)
RUN jenkins-plugin-cli --plugins workflow-aggregator pipeline-stage-view

COPY Task1Advanced /workspace

USER jenkins