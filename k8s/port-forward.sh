#!/usr/bin/env bash
# Encaminha portas locais 8080/8081 para os Services do cluster
set -euo pipefail

kubectl port-forward svc/nginx-svc 8080:8080 &
NGINX_PID=$!

kubectl port-forward svc/apache-svc 8081:8081 &
APACHE_PID=$!

echo "Port-forward ativo. Pressione ENTER para encerrar..."
read
kill $NGINX_PID $APACHE_PID
