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

The Ingress routes incoming HTTPS requests to the Wisecow Kubernetes Service.

## 6. Deployment and Validation Commands

Enable the NGINX Ingress addon:

```bash
minikube addons enable ingress
```

Verify the Ingress Controller:

```bash
kubectl get pods -n ingress-nginx
```

Create the TLS Secret using the locally generated certificate and private key:

```bash
kubectl create secret tls wisecow-tls --cert=certs/wisecow.crt --key=certs/wisecow.key
```

Verify the TLS Secret:

```bash
kubectl get secret wisecow-tls
```

Apply the Ingress manifest:

```bash
kubectl apply -f kubernetes/ingress.yaml
```

Verify the Ingress resource:

```bash
kubectl get ingress
```

Inspect the Ingress configuration:

```bash
kubectl describe ingress wisecow-ingress
```

## 7. HTTPS Testing

The Ingress Controller was accessed through a local port-forward.

Start port-forwarding:

```bash
kubectl port-forward -n ingress-nginx service/ingress-nginx-controller 8443:443
```

In another terminal, execute:

```bash
curl.exe -k -i --resolve wisecow.local:8443:127.0.0.1 https://wisecow.local:8443/
```

### Validation Result

The HTTPS request returned:

- HTTP status: `200 OK`
- Wisecow application response successfully received.
- HTTPS routing through the NGINX Ingress Controller verified.

**Note:** The `-k` option skips certificate trust verification. The test confirms HTTPS connectivity and application routing using the locally generated certificate; it does not establish public certificate trust.

## 8. Security Considerations

- Private TLS keys must never be committed to GitHub.
- TLS certificate material is stored in a Kubernetes Secret.
- The local `certs/` directory is excluded from version control.
- Self-signed certificates are suitable for local testing, not public production trust.
- Production deployments should use certificates issued by a trusted Certificate Authority.

## 9. Evidence

### HTTPS Application Response

![TLS Enabled HTTPS Response](images/phase-4-tls-output.png)

## 10. Outcome

- NGINX Ingress Controller configured successfully.
- Kubernetes TLS Secret created successfully.
- HTTPS routing configured through the Ingress resource.
- Wisecow application returned HTTP 200 through the HTTPS endpoint.
- TLS connectivity and application response verified.

## 11. Status

**Completed – TLS configuration and HTTPS application validation successful.**
