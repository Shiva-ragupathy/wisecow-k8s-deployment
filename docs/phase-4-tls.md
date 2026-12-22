# Phase 4 – TLS Security and HTTPS Configuration

## 1. Objective

The objective of this phase was to enable secure HTTPS communication for the Wisecow application using TLS.

The NGINX Ingress Controller handles incoming HTTPS traffic, terminates TLS and routes requests to the Kubernetes Service.

## 2. Tools and Technologies

- Kubernetes
- Minikube
- NGINX Ingress Controller
- OpenSSL
- Kubernetes TLS Secret
- kubectl
- HTTPS

## 3. Architecture

```text
           User / Browser
                 |
                 | HTTPS Request
                 | wisecow.local:8443
                 v
          NGINX Ingress
          (TLS Termination)
                 |
                 | HTTPS connection
                 v
          Kubernetes Service
           wisecow-service
              Port 80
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

1. Enabled the NGINX Ingress Controller addon in Minikube.
2. Generated a TLS certificate and private key using OpenSSL.
3. Created a Kubernetes TLS Secret named `wisecow-tls`.
4. Created the Kubernetes Ingress manifest.
5. Configured the hostname `wisecow.local`.
6. Configured HTTPS routing using the NGINX Ingress Controller.
7. Configured TLS termination using the Kubernetes Secret.
8. Tested HTTPS connectivity and verified the application response.

## 5. Kubernetes TLS Configuration

### TLS Secret

Secret name:

`wisecow-tls`

Secret type:

`kubernetes.io/tls`

The TLS Secret contains the certificate and private key required by the Ingress Controller.

### Ingress Resource

Manifest:

`kubernetes/ingress.yaml`

Configuration details:

- Ingress name: `wisecow-ingress`
- Ingress class: `nginx`
- Hostname: `wisecow.local`
- TLS Secret: `wisecow-tls`
- Backend Service: `wisecow-service`
- Backend Service port: `80`
- SSL redirect: Enabled

The Ingress routes incoming HTTPS
