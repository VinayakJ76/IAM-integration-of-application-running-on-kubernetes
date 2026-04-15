#!/bin/bash

set -e

echo "🚀 Provisioning Infra"
cd infra/terraform
terraform init
terraform apply -auto-approve

echo "🔥 Installing Istio"
cd ../../platform/istio
bash install-istio.sh

echo "📡 Deploy Kafka"
cd ../kafka
bash install-strimzi.sh
kubectl apply -f kafka-cluster.yaml
kubectl apply -f kafka-user.yaml

echo "🚀 Deploy App"
cd ../apps/sample-app
kubectl apply -f .

echo "✅ DONE"