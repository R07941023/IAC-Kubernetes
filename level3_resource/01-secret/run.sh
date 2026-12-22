#!/bin/bash

echo "[Start] namespace: infra-net"
kubectl create -n infra-net secret generic keyvault --from-env-file=secret_infra_net.ini --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
kubectl create -n infra-net secret tls mydormroom-tls --cert=mydormroom.crt --key=mydormroom.key --save-config --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
kubectl create -n infra-net secret generic mongodb-keyfile --from-file=mongodb-keyfile.txt --save-config --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
echo "[End] namespace: infra-net"

echo "[Start] namespace: game"
kubectl create -n game secret generic keyvault --from-env-file=secret_game.ini --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
echo "[End] namespace: game"

echo "[Start] namespace: dashboard"
kubectl create -n kubernetes-dashboard secret tls mydormroom-tls --cert=mydormroom.crt --key=mydormroom.key --save-config --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
echo "[End] namespace: dashboard"

echo "[Start] namespace: argocd"
kubectl create -n argocd secret tls mydormroom-tls --cert=mydormroom.crt --key=mydormroom.key --save-config --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
echo "[End] namespace: argocd"

echo "[Start] namespace: ai"
kubectl create -n ai secret tls mydormroom-tls --cert=mydormroom.crt --key=mydormroom.key --save-config --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
kubectl create -n ai secret generic keyvault --from-env-file=secret_ai.ini --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
echo "[End] namespace: ai"

echo "[Start] namespace: app"
kubectl create -n app secret tls mydormroom-tls --cert=mydormroom.crt --key=mydormroom.key --save-config --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
kubectl create -n app secret generic keyvault --from-env-file=secret_app.ini --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
echo "[End] namespace: app"

echo "[Start] namespace: istio-system"
kubectl create -n istio-system secret tls mydormroom-tls --cert=mydormroom.crt --key=mydormroom.key --save-config --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
echo "[End] namespace: istio-system"

echo "[Start] namespace: logging"
kubectl create -n logging secret tls mydormroom-tls --cert=mydormroom.crt --key=mydormroom.key --save-config --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
echo "[End] namespace: logging"

echo "[Start] namespace: security"
kubectl create -n security secret tls mydormroom-tls --cert=mydormroom.crt --key=mydormroom.key --save-config --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
kubectl create -n security secret generic keyvault --from-env-file=secret_security.ini --dry-run=client -o yaml > temp-secret.yaml
kubectl apply -f temp-secret.yaml
rm -f temp-secret.yaml
echo "[End] namespace: security"
