# 📚 PagePost — Book Shop Delivery System

A complete DevOps project: static HTML/CSS book shop delivery UI deployed via Docker, Kubernetes, Ansible, and GitHub Actions.

---

## 📁 Project Structure

```
bookshop-delivery/
├── app/
│   ├── index.html       ← Dashboard
│   ├── orders.html      ← Place & manage orders
│   ├── track.html       ← Track delivery by order ID
│   ├── admin.html       ← Admin panel + DevOps status
│   └── style.css        ← Full stylesheet (all pages)
├── .github/
│   └── workflows/
│       └── ci-cd.yml    ← GitHub Actions CI/CD pipeline
├── k8s/
│   ├── deployment.yaml  ← Kubernetes Deployment (2 replicas)
│   └── service.yaml     ← Kubernetes NodePort Service
├── ansible/
│   └── playbook.yml     ← Ansible local deploy playbook
├── Dockerfile           ← nginx:alpine container
├── .dockerignore
└── README.md
```

---

## 🚀 Quick Start

### 1. Run locally with Docker

```bash
# Build
docker build -t bookshop-delivery:latest .

# Run
docker run -d -p 8080:80 --name bookshop-delivery bookshop-delivery:latest

# Open browser
open http://localhost:8080
```

---

### 2. Push to Docker Hub

```bash
docker login

docker tag bookshop-delivery:latest YOUR_USERNAME/bookshop-delivery:latest
docker push YOUR_USERNAME/bookshop-delivery:latest
```

---

### 3. Deploy with Kubernetes

> Requires: `kubectl` connected to a cluster (minikube, k3s, Docker Desktop K8s, etc.)

```bash
# Replace placeholder with your Docker Hub username
sed -i 's|IMAGE_PLACEHOLDER|YOUR_USERNAME/bookshop-delivery:latest|g' k8s/deployment.yaml

# Apply manifests
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

# Check status
kubectl get pods
kubectl get svc

# Access app (minikube)
minikube service bookshop-delivery-svc

# Access app (other clusters)
# http://<node-ip>:30080
```

---

### 4. Deploy with Ansible (local PC)

```bash
# Install Ansible + Docker collection
pip install ansible --break-system-packages
ansible-galaxy collection install community.docker

# Run playbook (it will ask for your Docker Hub username)
ansible-playbook ansible/playbook.yml

# Open browser
open http://localhost:8080
```

---

### 5. GitHub Actions CI/CD

Add these **Secrets** in your GitHub repo → Settings → Secrets → Actions:

| Secret         | Value                                |
|----------------|--------------------------------------|
| `DOCKER_USERNAME` | Your Docker Hub username          |
| `DOCKER_PASSWORD` | Your Docker Hub password/token    |
| `KUBECONFIG`      | Base64-encoded kubeconfig file    |

To encode your kubeconfig:
```bash
cat ~/.kube/config | base64
```

Then **push to main** — the pipeline will:
1. Build the Docker image
2. Push it to Docker Hub
3. Apply the Kubernetes manifests
4. Wait for rollout to complete

---

## 🌐 Pages

| Page | URL | Description |
|------|-----|-------------|
| Dashboard | `/index.html` | Stats, recent orders, live route |
| Orders | `/orders.html` | Place new orders, view all orders |
| Track | `/track.html` | Track delivery by order ID |
| Admin | `/admin.html` | Update status, assign couriers, DevOps status |

---

## 🛠 Tech Stack

- **Frontend**: HTML5, CSS3 (no frameworks)
- **Server**: nginx:alpine
- **Container**: Docker
- **Orchestration**: Kubernetes
- **Automation**: Ansible
- **CI/CD**: GitHub Actions

---

## 🧪 Local K8s with Minikube

```bash
# Start minikube
minikube start

# Load local image (skips Docker Hub push)
minikube image load bookshop-delivery:latest

# Update deployment to use local image
# Set imagePullPolicy: Never in deployment.yaml

kubectl apply -f k8s/
minikube service bookshop-delivery-svc
```
