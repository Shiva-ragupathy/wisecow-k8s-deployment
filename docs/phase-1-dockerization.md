# Phase 1 – Dockerization of Wisecow Application

## 1. Objective

The objective of this phase was to containerize the Wisecow Bash application using Docker.

The application and its required dependencies were packaged into a Docker image so that it could run consistently across different environments.

## 2. Application Details

- **Application:** Wisecow
- **Application type:** Bash-based HTTP server
- **Default port:** 4499
- **Main script:** `wisecow.sh`
- **Base image:** Ubuntu 24.04
- **Dependencies:**
  - `fortune-mod`
  - `fortunes-min`
  - `cowsay`
  - `netcat-openbsd`
  - `ca-certificates`

## 3. Architecture

```text
        User / Browser
              |
              | HTTP Request
              | localhost:4499
              v
       Docker Container
              |
              v
       Wisecow Application
          (wisecow.sh)
              |
       -----------------
       |       |       |
    Fortune  Cowsay  Netcat
       |
       v
   HTTP Response
       |
       v
    User / Browser
```

## 4. Implementation

The following tasks were completed:

1. Inspected the application source code.
2. Identified the application dependencies.
3. Created a Dockerfile using Ubuntu 24.04 as the base image.
4. Installed the required application dependencies.
5. Configured the application working directory and exposed port 4499.
6. Created a `.dockerignore` file to exclude unnecessary files from the Docker build context.
7. Built the Docker image.
8. Started the application inside a Docker container.
9. Verified application accessibility.

## 5. Docker Configuration

The Dockerfile packages the application and its dependencies into a container image.

The container exposes port `4499`, which is used by the Wisecow HTTP server.

The `.dockerignore` file helps prevent unnecessary files from being included in the Docker build context.

## 6. Validation Commands

Build the Docker image:

```bash
docker build -t wisecow:latest .
```

Verify the image:

```bash
docker images
```

Run the container:

```bash
docker run -d -p 4499:4499 --name wisecow wisecow:latest
```

Check the running container:

```bash
docker ps
```

Inspect application logs:

```bash
docker logs wisecow
```

Access the application:

```text
http://localhost:4499
```

## 7. Evidence

The following screenshot demonstrates the successful Docker deployment and application response.

![Phase 1 Docker Deployment](images/phase-1-docker-deployment-output.png)

## 8. Outcome

- Docker image successfully built.
- Application dependencies installed inside the container.
- Wisecow application successfully executed inside Docker.
- Application response verified through port 4499.

## 9. Status

**Completed – Dockerization and application validation successful.**
