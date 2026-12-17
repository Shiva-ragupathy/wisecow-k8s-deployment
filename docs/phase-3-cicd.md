
# Phase 3 – CI/CD Automation Using GitHub Actions

## 1. Objective

Automate the Docker image build and publishing process using GitHub Actions.

Whenever changes are pushed to the GitHub repository, the workflow will build and publish an updated Docker image to Docker Hub.

We will also implement automated Kubernetes deployment.

## 2. Tools

- Git
- GitHub
- GitHub Actions
- Docker
- Docker Hub
- Kubernetes
- GitHub Secrets

## 3. Architecture Diagram

```mermaid
flowchart TD
    A["Developer"] --> B["Git Push"]
    B --> C["GitHub Repository"]
    C --> D["GitHub Actions Workflow"]
    D --> E["Build Docker Image"]
    E --> F["Validate Image"]
    F --> G["Authenticate with Docker Hub"]
    G --> H["Push Image to Docker Hub"]
    H --> I["Deployment Job"]
    I --> J["Self-hosted Runner"]
    J --> K["Local Minikube Cluster"]
    K --> L["Update Kubernetes Deployment"]
    L --> M["Verify Application"]
```

## 4. Implementation Tasks

1. Create GitHub Actions workflow.
2. Configure Docker Hub repository.
3. Configure Docker Hub credentials using GitHub Secrets.
4. Automate Docker image build.
5. Push the image to Docker Hub.
6. Verify successful workflow execution.
7. Configure a self-hosted runner for local Minikube access.
8. Automate Kubernetes deployment.
9. Verify the updated application.

## 5. Expected Deliverables

- .github/workflows/ci-cd.yaml
- Docker Hub image repository
- Successful GitHub Actions workflow
- Automated image publishing
- Automated Kubernetes deployment

## 6. Security Considerations

- Store credentials in GitHub Secrets.
- Never commit passwords or access tokens.
- Do not upload kubeconfig files to GitHub.
- Restrict self-hosted runner permissions.

## 7. Validation

Verify:
- GitHub Actions workflow completes successfully.
- Docker image is available in Docker Hub.
- Kubernetes deployment uses the updated image.
- Application remains accessible.

## 8. Evidence

Screenshots will be added after successful implementation.

Location: screenshots/phase-3/

## 9. Status

Planned – Implementation pending.
