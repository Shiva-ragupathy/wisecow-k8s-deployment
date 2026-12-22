# Phase 3 – CI/CD Automation Using GitHub Actions

## 1. Objective

The objective of this phase was to automate the Docker image build, publishing and Kubernetes deployment process using GitHub Actions.

Whenever changes are pushed to the main branch, the workflow builds the Docker image, publishes it to Docker Hub and deploys the updated image to the local Minikube Kubernetes cluster.

## 2. Tools and Technologies

- Git
- GitHub
- GitHub Actions
- Docker
- Docker Hub
- Kubernetes
- Minikube
- GitHub Secrets
- Self-hosted GitHub Actions Runner

## 3. CI/CD Architecture

```text
          Developer
              |
              | Git Push
              v
       GitHub Repository
              |
              v
       GitHub Actions
              |
              v
       Build and Push Job
       (GitHub-hosted runner)
              |
       ---------------------
       |                   |
       v                   v
   Build Docker       Push Docker Image
      Image             to Docker Hub
                           |
                           v
                    Docker Hub Registry
                           |
                           v
                    Self-hosted Runner
                      (Windows PC)
                           |
                           v
                    Minikube Cluster
                           |
                           v
                  Kubernetes Deployment
                           |
                           v
                    Updated Wisecow Pod
```

## 4. Implementation

The following tasks were completed:

1. Created a GitHub Actions workflow.
2. Configured a Docker Hub repository.
3. Added Docker Hub credentials using GitHub Secrets.
4. Configured automated Docker image building.
5. Published Docker images to Docker Hub.
6. Configured image tags using the `latest` tag and Git commit SHA.
7. Installed and configured a self-hosted Windows runner.
8. Connected the runner to the local Minikube Kubernetes cluster.
9. Automated Kubernetes image updates.
10. Verified the Kubernetes rollout.

## 5. GitHub Actions Workflow

Workflow file:

`.github/workflows/ci-cd.yaml`

The workflow contains two jobs.

### Job 1: Build and Push Docker Image

This job runs on a GitHub-hosted Ubuntu runner.

Main operations:

- Checkout the source code.
- Configure Docker Buildx.
- Authenticate with Docker Hub using GitHub Secrets.
- Build the Docker image.
- Push the image to Docker Hub.

The workflow publishes two image tags:

```text
shivark1996/wisecow:latest
shivark1996/wisecow:<commit-sha>
```

### Job 2: Deploy to Minikube

This job runs on a self-hosted Windows runner.

The self-hosted runner is used because the Minikube cluster is running locally on the Windows machine.

Main operations:

- Connect to the local Kubernetes cluster.
- Update the Wisecow Deployment with the newly published image.
- Verify the Kubernetes rollout.
- Confirm the deployed container image.

The image update is performed using:

```bash
kubectl set image deployment/wisecow wisecow=shivark1996/wisecow:<commit-sha>
```

The deployment rollout is verified using:

```bash
kubectl rollout status deployment/wisecow --timeout=180s
```

The deployed image can be checked using:

```bash
kubectl get deployment wisecow -o jsonpath="{.spec.template.spec.containers[0].image}"
```

## 6. GitHub Secrets and Security

Docker Hub authentication is configured using GitHub repository secrets:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

Security practices followed:

- Credentials are stored in GitHub Secrets.
- Passwords and access tokens are not committed to the repository.
- Kubeconfig files are not uploaded to GitHub.
- Private TLS certificate material is excluded from version control.
- The self-hosted runner is used for local Kubernetes deployment.

**Security note:** Self-hosted runners on public repositories require additional protection. They should not execute untrusted pull-request workflows. The runner should be stopped or removed when it is no longer required.

## 7. Successful Pipeline Execution

The GitHub Actions workflow completed successfully.

Verified results:

- Docker image built successfully.
- Docker image pushed to Docker Hub.
- Self-hosted runner executed the deployment job.
- Kubernetes Deployment updated with the new image.
- Deployment rollout completed successfully.

Successful deployment image tag:

```text
shivark1996/wisecow:9ded674ff08268aa54aed9e8c7ca07d9993227cb
```

GitHub Actions workflow:

[View Wisecow CI/CD Workflow](https://github.com/Shiva-ragupathy/wisecow-k8s-deployment/actions/workflows/ci-cd.yaml)

## 8. Evidence

### CI/CD Architecture

![CI/CD Architecture](images/phase-3-ci-cd-architecture.png)

### Docker Image Push

![Docker Push Success](images/phase-3-docker-push-success.png)

### Self-hosted Runner Configuration

![Self-hosted Runner](images/phase-3-runner-installation.png)

### Kubernetes Automated Deployment

![Minikube Deployment](images/phase-3-minikube-deployment.png)

## 9. Outcome

- GitHub Actions pipeline configured successfully.
- Docker image build and publishing automated.
- Commit-based Docker image tagging implemented.
- Self-hosted runner configured for local Kubernetes access.
- Kubernetes deployment automated through the CI/CD workflow.
- Successful workflow execution and rollout verified.

## 10. Status

**Completed – Docker image publishing and automated Kubernetes deployment verified successfully.**
