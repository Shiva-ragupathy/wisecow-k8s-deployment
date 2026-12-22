# Phase 2 – Kubernetes Deployment

## 1. Objective

The objective of this phase was to deploy the containerized Wisecow application on a Kubernetes cluster using Minikube.

Kubernetes Deployment manages the application Pod, while a Kubernetes NodePort Service exposes the application for external access.

## 2. Tools and Technologies

- Minikube
- kubectl
- Docker Desktop
- Kubernetes
- YAML manifests
- Docker container image

## 3. Architecture

```text
          User / Browser
                |
                | HTTP Request
                v
       Minikube NodePort
          Port: 30499
                |
                v
       Kubernetes Service
        wisecow-service
          Port: 80
                |
                v
       Kubernetes Deployment
            wisecow
                |
                v
          Wisecow Pod
                |
                v
         Container Port
              4499
                |
                v
        Wisecow Application
```

## 4. Implementation

The following tasks were completed:

1. Installed Minikube.
2. Started the Kubernetes cluster using the Docker driver.
3. Configured kubectl to communicate with the Minikube cluster.
4. Created the Kubernetes Deployment manifest.
5. Created the Kubernetes Service manifest.
6. Loaded the locally built Docker image into Minikube.
7. Deployed the Wisecow application.
8. Verified Pod, Deployment and Service status.
9. Accessed the application through the Kubernetes Service.

## 5. Kubernetes Configuration

### Deployment

File: `kubernetes/deployment.yaml`

The Deployment manages the Wisecow application Pod and maintains the desired replica count.

- Deployment name: `wisecow`
- Replicas: 1
- Container port: 4499
- Image: `wisecow:latest`
- Image pull policy: `IfNotPresent`

### Service

File: `kubernetes/service.yaml`

A NodePort Service exposes the application through the Minikube node.

- Service name: `wisecow-service`
- Service type: `NodePort`
- Service port: 80
- Target port: 4499
- NodePort: 30499

## 6. Deployment and Validation Commands

Check Minikube status:

```bash
minikube status
```

Check Kubernetes nodes:

```bash
kubectl get nodes
```

Load the Docker image into Minikube:

```bash
minikube image load wisecow:latest
```

Apply the Deployment:

```bash
kubectl apply -f kubernetes/deployment.yaml
```

Apply the Service:

```bash
kubectl apply -f kubernetes/service.yaml
```

Verify Pods:

```bash
kubectl get pods
```

Verify Deployment:

```bash
kubectl get deployments
```

Verify Service:

```bash
kubectl get services
```

Get the application Service URL:

```bash
minikube service wisecow-service --url
```

## 7. Evidence

### Minikube Cluster

![Minikube Cluster](images/phase-2-cluster.png)

### Kubernetes Deployment

![Kubernetes Deployment](images/phase-2-deployment.png)

### kubectl Installation and Configuration

![kubectl Installation](images/phase-2-kubectl-installation.png)

## 8. Outcome

- Minikube Kubernetes cluster started successfully.
- Kubernetes Deployment created successfully.
- Wisecow Pod started and application became available.
- NodePort Service configured successfully.
- Application accessibility verified through the Kubernetes Service.

## 9. Status

**Completed – Kubernetes deployment and application validation successful.**
