
# Wisecow Kubernetes Deployment Architecture

## Project Overview

This project containerizes the Wisecow application, deploys it on Kubernetes, automates image delivery using GitHub Actions, and enables secure HTTPS communication using TLS.

## End-to-End Architecture

```mermaid
flowchart TD
    A["Wisecow Source Code"] --> B["Dockerfile"]
    B --> C["Docker Image"]
    C --> D["Docker Container Testing"]

    D --> E["Kubernetes Deployment"]
    E --> F["Kubernetes Service"]
    F --> G["Wisecow Application"]

    H["Developer Pushes Code"] --> I["GitHub Repository"]
    I --> J["GitHub Actions"]
    J --> K["Build and Test Image"]
    K --> L["Push Image to Docker Hub"]
    L --> M["Deploy Updated Image"]

    M --> E

    G --> N["NGINX Ingress"]
    N --> O["TLS Certificate and Secret"]
    O --> P["Secure HTTPS Access"]
```

## Project Phases

1. **Dockerization:** Build and test the Wisecow Docker image.
2. **Kubernetes:** Deploy the application using Kubernetes Deployment and Service.
3. **CI/CD:** Automate image building and publishing using GitHub Actions.
4. **TLS Security:** Configure Ingress and HTTPS using a Kubernetes TLS Secret.
