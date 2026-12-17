
# Phase 1 – Dockerization of Wisecow Application

## 1. Objective

The objective of this phase is to containerize the Wisecow Bash application using Docker.

The application and its required dependencies will be packaged into a Docker image so that it can run consistently across different environments.

## 2. Application Details

- Application: Wisecow
- Application type: Bash-based HTTP server
- Default port: 4499
- Main script: wisecow.sh
- Dependencies:
  - fortune-mod
  - cowsay
  - netcat

## 3. Architecture Diagram

```mermaid
flowchart TD
    A["Wisecow Source Code"] --> B["Dockerfile"]
    B --> C["Install Dependencies"]
    C --> D["Copy Application Script"]
    D --> E["Build Docker Image"]
    E --> F["Run Docker Container"]
    F --> G["Expose Port 4499"]
    G --> H["Browser Access"]
    H --> I["Wisdom Displayed"]
```

## 4. Implementation Tasks

1. Inspect the application source code.
2. Identify application dependencies.
3. Create a Dockerfile.
4. Create a .dockerignore file.
5. Build the Docker image.
6. Run the Docker container.
7. Test application accessibility through the browser.

## 5. Expected Deliverables

- Dockerfile
- .dockerignore
- Successfully built Docker image
- Running Docker container
- Browser-based application validation

## 6. Validation

The following commands will be used during implementation:

```bash
docker build -t wisecow:latest .
docker images
docker run -d -p 4499:4499 --name wisecow wisecow:latest
docker ps
docker logs wisecow
```

Application URL:

http://localhost:4499

## 7. Evidence

Screenshots will be added after successful implementation.

Location: screenshots/phase-1/

## 8. Status

Planned – Implementation pending.
