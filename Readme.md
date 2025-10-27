# DevOps Project: Dockerized App with Terraform + Kind

## 📌 Project Overview

This project demonstrates a **full DevOps workflow** where Dockerized Python application is treated as infrastructure using **Terraform**, and deployed locally in a **Kubernetes cluster using Kind**.  

Key features:  
- Terraform manages Docker resources as infrastructure  
- Local Kubernetes cluster using Kind  
- Kubernetes Deployment + Service  
- Access the app via `kubectl port-forward` on localhost  
- Fully reproducible on Windows, Linux, or Mac  

---

## 🗂️ Project Structure
```
devops-project/
├── app/
│ ├── app.py # Python Flask application
│ ├── Dockerfile # Docker image definition
├── kubernetes/
│ ├── deployment.yaml # Kubernetes Deployment
│ ├── service.yaml # Kubernetes Service (NodePort)
├── terraform/
│ ├── main.tf # Terraform configuration using Docker provider
│ ├── variables.tf # Terraform variables
│ ├── outputs.tf # Terraform outputs
└── README.md
```


---

## ⚙️ Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop)  
- [Kind](https://kind.sigs.k8s.io/)  
- [kubectl](https://kubernetes.io/docs/tasks/tools/)  
- [Terraform](https://developer.hashicorp.com/terraform/downloads) (v1.5+)  
- Optional: Python 3.11+ for local testing  

---

## 🚀 Setup & Deployment

### 1. Build Docker image

Terraform can manage the Docker image as a resource. If building manually:

```bash
docker build -t myapp:latest app
```
2. Apply Terraform to provision Docker resources
Terraform will handle building, tagging, and optionally running the container locally:
```bash
cd terraform
terraform init
terraform apply
```
3. Load Docker image into Kind cluster
```bash
kind load docker-image myapp:latest --name devops-cluster
```
4. Deploy Kubernetes manifests
```bash
kubectl apply -f kubernetes/deployment.yaml
kubectl apply -f kubernetes/service.yaml
```
5. Forward NodePort to localhost
```bash
kubectl port-forward svc/myapp-service 30080:5000
```
6. Access the app
Open your browser:

http://localhost:30080/

## 🔧 Development Notes
Terraform manages Docker resources as infrastructure (image, container)

The Flask/Gunicorn app must listen on 0.0.0.0 to be accessible inside Kubernetes

NodePort in Kind may not map automatically to localhost on Windows/WSL2, so kubectl port-forward is recommended

To stop resources:

```bash
terraform destroy   # destroys Docker resources
kind delete cluster --name devops-cluster
```
## 📝 Key Learnings

Treating Docker images and containers as infrastructure with Terraform

Dockerizing Python applications

Building and loading images into Kind

Writing Kubernetes Deployment and Service YAMLs

Using kubectl port-forward to access apps locally

Understanding local Kubernetes networking on Windows/WSL2

