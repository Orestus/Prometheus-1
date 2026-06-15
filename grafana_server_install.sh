#!/bin/bash
# Script to install Grafana server on Amazon Linux 2023 

PROMETHEUS_URL="http://172.31.43.156:9090"


wget -q -O gpg.key https://rpm.grafana.com/gpg.key
rpm --import gpg.key
cat <<EOF> /etc/yum.repos.d/grafana.repo
[grafana]
name=grafana
baseurl=https://rpm.grafana.com
repo_gpgcheck=1
enabled=1
gpgcheck=1
gpgkey=https://rpm.grafana.com/gpg.key
sslverify=1
sslcacert=/etc/pki/tls/certs/ca-bundle.crt
EOF


dnf install -y grafana
systemctl daemon-reload
/bin/systemctl enable grafana-server.service
/bin/systemctl start grafana-server.service
/bin/systemctl status grafana-server

touch /etc/grafana/provisioning/datasources/prometheus.yaml
cat <<EOF> /etc/grafana/provisioning/datasources/prometheus.yaml
apiVersion: 1

datasources:
  - name: Prometheus
    type: prometheus
    url: ${PROMETHEUS_URL}
EOF

/bin/systemctl restart grafana-server