# 1. Create structure
mkdir my-k8s-app\k8s\config\secrets
cd my-k8s-app

# 2. Init git
git init
git add .
git commit -m "Initial Kubernetes boilerplate"

# 3. Create the namespace first (most clusters)
kubectl apply -f k8s/0-namespace.yaml

# 4. Apply everything else (in order)
kubectl apply -f k8s/ -R   # -R = recursive

# or more controlled:
kubectl apply -f k8s/10-deployment.yaml
kubectl apply -f k8s/20-service.yaml