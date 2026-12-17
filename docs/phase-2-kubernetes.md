
# Phase 2 – Kubernetes Deployment

## 1. Objective

Deploy the containerized Wisecow application on a Kubernetes cluster using Minikube.

The application will be managed through Kubernetes Deployment and exposed through a Kubernetes Service.

## 2. Tools

- Minikube
- kubectl
- Docker Desktop
- Kubernetes YAML manifests

## 3. Architecture Diagram

```mermaid
flowchart TD
    A["Developer"] --> B["kubectl"]
    B --> C["Minikube Cluster"]
    C --> D["Kubernetes Deployment"]
    D --> E["Wisecow Pod"]
    E --> F["Wisecow Container"]
    F --> G["Application Port 4499"]
    H["Browser"] --> I["Kubernetes Service"]
    I --> E
```

## 4. Implementation Tasks

1. Install Minikube.
2. Start the Kubernetes cluster.
3. Configure kubectl.
4. Create Kubernetes Deployment manifest.
5. Create Kubernetes Service manifest.
6. Deploy Wisecow into Kubernetes.
7. Verify pod and service status.
8. Access the application through the browser.

## 5. Expected Deliverables

- kubernetes/deployment.yaml
- kubernetes/service.yaml
- Running Kubernetes Pod
- Active Kubernetes Service
- Accessible Wisecow application

## 6. Validation Commands

```bash
minikube status
kubectl get nodes
kubectl get pods
kubectl get deployments
kubectl get services
kubectl describe deployment wisecow
```

## 7. Evidence

Screenshots will be added after successful implementation.

Location: screenshots/phase-2/

## 8. Status

Planned – Implementation pending.
