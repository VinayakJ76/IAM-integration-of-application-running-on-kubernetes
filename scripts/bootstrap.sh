#!/bin/bash

set -e

echo "Installing Istio..."
bash ../platform/istio/install-istio.sh

echo "Deploying Kafka..."
bash ../platform/kafka/install-strimzi.sh

echo "Applying Kafka resources..."
kubectl apply -f ../platform/kafka/

echo "Deploying app..."
kubectl apply -f ../platform/apps/

echo "Done!"