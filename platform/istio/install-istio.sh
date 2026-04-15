curl -L https://istio.io/downloadIstio | sh -
cd istio-*
export PATH=$PWD/bin:$PATH

istioctl install -f istio-operator.yaml -y
kubectl label namespace default istio-injection=enabled