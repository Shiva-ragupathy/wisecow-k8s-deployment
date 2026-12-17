
# Phase 4 – TLS Security and HTTPS Configuration

## 1. Objective

Enable secure HTTPS communication for the Wisecow application using TLS.

NGINX Ingress Controller will handle incoming HTTPS traffic and route requests to the Kubernetes Service.

## 2. Tools

- Kubernetes
- NGINX Ingress Controller
- OpenSSL
- Kubernetes TLS Secret
- kubectl

## 3. Architecture Diagram

```mermaid
flowchart TD
    A["Client Browser"] -->|"HTTPS Request"| B["NGINX Ingress Controller"]
    B --> C["TLS Certificate"]
    C --> D["Kubernetes TLS Secret"]
    B --> E["Ingress Resource"]
    E --> F["Wisecow Kubernetes Service"]
    F --> G["Wisecow Pod"]
    G --> H["Wisecow Application"]
```

## 4. Implementation Tasks

1. Enable or install NGINX Ingress Controller.
2. Generate a TLS certificate using OpenSSL.
3. Create a Kubernetes TLS Secret.
4. Create an Ingress resource.
5. Configure HTTPS routing.
6. Map the local hostname for testing.
7. Access Wisecow through HTTPS.
8. Validate the TLS connection.

## 5. Expected Deliverables

- kubernetes/ingress.yaml
- TLS certificate generation instructions
- Kubernetes TLS Secret
- Working HTTPS endpoint
- TLS validation evidence

## 6. Security Considerations

- Never commit private TLS keys to GitHub.
- Store certificates and private keys securely.
- Use Kubernetes Secrets for TLS material.
- Use a trusted certificate authority for production deployments.

## 7. Validation

```bash
kubectl get ingress
kubectl get secrets
kubectl describe ingress wisecow
```

Test HTTPS connectivity:

```bash
curl -k https://wisecow.local
```

Note: The -k option is only for testing a self-signed certificate.

## 8. Evidence

Screenshots will be added after successful implementation.

Location: screenshots/phase-4/

## 9. Status

Planned – Implementation pending.
