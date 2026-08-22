# 🐳 Docker DevOps Project


[![Docker CI](https://github.com/aftablone98/docker-devops-project/actions/workflows/docker-ci.yml/badge.svg)](https://github.com/aftablone98/docker-devops-project/actions/workflows/docker-ci.yml)
[![Docker](https://img.shields.io/badge/Docker-Containerization-2496ED?logo=docker&logoColor=white)](https://www.docker.com/)
[![Docker Compose](https://img.shields.io/badge/Docker%20Compose-Orchestration-2496ED?logo=docker&logoColor=white)](https://docs.docker.com/compose/)
[![Python](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![GitHub Actions](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?logo=github-actions&logoColor=white)](https://github.com/features/actions)
[![Trivy](https://img.shields.io/badge/Security-Trivy-1904DA?logo=aquasec&logoColor=white)](https://trivy.dev/)




A hands-on Docker DevOps project demonstrating how to containerize a Python application, run it with Docker Compose, manage persistent data, implement container health checks and security controls, and automate build and testing using GitHub Actions.

The project also integrates **Trivy vulnerability scanning** to identify security issues in the Docker image.

---

## 📌 Project Overview

This project was built to practice real-world Docker and DevOps concepts from development to CI automation.

The application is a lightweight Python HTTP server that listens on port `8000` and returns:

```text
Hello from Docker DevOps Project!
```

The application is packaged into a Docker image and can be run either directly with Docker or through Docker Compose.

Docker Compose additionally provides:

- Persistent storage
- Environment variable configuration
- Health checks
- Resource limits
- Restart policy
- Container security configuration

GitHub Actions automatically builds and tests the Docker image whenever changes are pushed to the repository.

---

## 🎯 Project Objectives

The main objectives of this project are to learn and demonstrate:

- Docker fundamentals
- Dockerfile creation
- Docker image management
- Docker containers
- Docker Compose
- Container networking
- Persistent volumes
- Environment variables
- Container health checks
- Non-root containers
- Container resource limits
- Container security
- Docker image vulnerability scanning
- GitHub Actions CI
- Automated container testing
- Git and GitHub workflow

---

## 🚀 Features

### 🐍 Python Application

A lightweight Python HTTP server built using Python's standard library.

The application:

- Runs on port `8000`
- Listens on `0.0.0.0`
- Returns an HTTP 200 response
- Can be tested using `curl`

---

### 🐳 Docker Containerization

The application is packaged into a Docker image using a `Dockerfile`.

The image:

- Uses `python:3.12-slim`
- Sets `/app` as the working directory
- Copies the application into the image
- Runs the application as a non-root user
- Exposes port `8000`

---

### 🐳 Docker Compose

Docker Compose is used to simplify application deployment and configuration.

Compose manages:

- Application container
- Port mapping
- Persistent storage
- Environment variables
- Health checks
- Resource limits
- Security settings
- Restart policy

---

### 💾 Persistent Storage

The project uses a bind mount to persist application data:

```text
./data → /app/data
```

This allows data to remain available even when the container is recreated.

Example files:

```text
data/
├── message.txt
└── test.txt
```

---

### ❤️ Container Health Check

Docker Compose continuously checks whether the application is responding correctly.

The health check verifies the application through:

```text
http://localhost:8000
```

Check the health status with:

```bash
docker compose ps
```

You should see:

```text
healthy
```

You can also verify it directly:

```bash
docker inspect docker-devops-app --format '{{.State.Health.Status}}'
```

Expected output:

```text
healthy
```

---

### 👤 Non-Root Container

The application does not run as the Docker `root` user.

A dedicated user named `appuser` is created inside the image and used to run the application.

This follows the security principle of **least privilege**.

---

### 🔐 Container Security

The project includes additional container security controls.

#### Non-root user

The application runs using:

```text
appuser
```

instead of `root`.

#### No new privileges

Docker Compose uses:

```yaml
security_opt:
  - no-new-privileges:true
```

This prevents the container process from gaining additional privileges.

---

### ⚙️ Resource Limits

Docker Compose limits the resources available to the application container.

Example:

```yaml
mem_limit: 256m
cpus: 0.5
```

This helps prevent a container from consuming unlimited host resources.

---

### 🔄 Restart Policy

The container uses:

```yaml
restart: unless-stopped
```

This allows Docker to automatically restart the application if the container exits unexpectedly, unless it was intentionally stopped.

---

## 🏗️ Architecture

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions
    |
    +----------------------+
    |                      |
    v                      v
Build Docker Image    Trivy Security Scan
    |
    v
Start Docker Container
    |
    +----------------------+
    |                      |
    v                      v
Python Application     Health Check
    |
    v
Port 8000
    |
    v
HTTP Response
```

### Local Docker Compose Architecture

```text
                Docker Host
                     |
                     v
          +----------------------+
          | docker-devops-app    |
          |                      |
          | Python Application   |
          | Port: 8000           |
          |                      |
          | Health Check         |
          | Non-root User        |
          | Resource Limits      |
          +----------+-----------+
                     |
                     |
              Bind Mount
                     |
                     v
                ./data/
                     |
             +-------+-------+
             |               |
             v               v
        message.txt      test.txt
```

---

## 📁 Project Structure

```text
docker-devops-project/
│
├── .github/
│   └── workflows/
│       └── docker-ci.yml
│
├── app/
│   └── app.py
│
├── data/
│   ├── message.txt
│   └── test.txt
│
├── .dockerignore
├── .env.example
├── .gitignore
├── Dockerfile
├── docker-compose.yml
└── README.md
```

---

# 🐳 Running the Project with Docker

## 1. Clone the repository

```bash
git clone https://github.com/aftablone98/docker-devops-project.git
```

Move into the project directory:

```bash
cd docker-devops-project
```

---

## 2. Build the Docker image

```bash
docker build -t dockerdevopsproject:latest .
```

Verify the image:

```bash
docker images
```

---

## 3. Run the container

```bash
docker run -d \
  --name docker-devops-test \
  -p 8001:8000 \
  dockerdevopsproject:latest
```

The application will be available at:

```text
http://localhost:8001
```

Test it:

```bash
curl http://localhost:8001
```

Expected output:

```text
Hello from Docker DevOps Project!
```

---

## 4. Check the container

```bash
docker ps
```

View container logs:

```bash
docker logs docker-devops-test
```

Check which user is running inside the container:

```bash
docker exec docker-devops-test whoami
```

Expected output:

```text
appuser
```

Stop and remove the container:

```bash
docker rm -f docker-devops-test
```

---

# 🐳 Running with Docker Compose

Docker Compose is the recommended way to run the project.

## 1. Start the application

```bash
docker compose up -d --build
```

---

## 2. Check container status

```bash
docker compose ps
```

Expected status:

```text
Up ... (healthy)
```

---

## 3. Verify application health

```bash
docker inspect docker-devops-app --format '{{.State.Health.Status}}'
```

Expected:

```text
healthy
```

---

## 4. Test the application

```bash
curl http://localhost:8000
```

Expected:

```text
Hello from Docker DevOps Project!
```

---

## 5. View application logs

```bash
docker compose logs
```

Follow logs in real time:

```bash
docker compose logs -f
```

---

## 6. Check running containers

```bash
docker ps
```

---

## 7. Stop the application

```bash
docker compose down
```

---

# 💾 Persistent Data

The project uses:

```yaml
volumes:
  - ./data:/app/data
```

This maps the local `data` directory into the container.

Example:

```text
Host
 |
 +-- data/
      |
      +-- message.txt
      +-- test.txt
              |
              v
Container
 |
 +-- /app/data/
```

This demonstrates how application data can persist independently of the container lifecycle.

---

# 🔐 Environment Variables

Environment-specific configuration is handled using `.env`.

The actual `.env` file is excluded from Git using:

```text
.env
```

The repository contains:

```text
.env.example
```

as a template.

To create your local environment file:

```bash
cp .env.example .env
```

> Never commit sensitive credentials or secrets to GitHub.

---

# 🔍 Vulnerability Scanning

The Docker image is scanned using **Trivy**.

The scan checks the operating-system packages and installed dependencies for known vulnerabilities.

Run a local scan with:

```bash
trivy image dockerdevopsproject:latest
```

The GitHub Actions pipeline also performs an automated Trivy scan for:

```text
HIGH
CRITICAL
```

severity vulnerabilities.

Unfixed vulnerabilities are ignored in the CI scan so that vulnerabilities without an available fix do not automatically fail the pipeline.

---

# 🔄 CI/CD with GitHub Actions

The project includes a GitHub Actions workflow:

```text
.github/workflows/docker-ci.yml
```

The workflow runs automatically when code is:

- Pushed to `main`
- Submitted through a pull request targeting `main`

### CI Pipeline

```text
Git Push / Pull Request
          |
          v
   GitHub Actions
          |
          v
     Checkout Code
          |
          v
   Build Docker Image
          |
          v
    Trivy Security Scan
          |
          v
   Start Docker Container
          |
          v
      Wait for App
          |
          v
    Test HTTP Endpoint
          |
          v
    Check Container
          |
          v
     Show Container Logs
          |
          v
     Stop Container
```

This provides automated validation before changes are considered complete.

---

# 🧪 CI Tests

The CI pipeline verifies that:

### Docker image builds successfully

```bash
docker build
```

### Application starts successfully

```bash
docker run
```

### Application responds correctly

```bash
curl --fail http://localhost:8000
```

### Container is running

```bash
docker ps
```

### Container logs are available

```bash
docker logs
```

This ensures that a broken application or Docker configuration is detected automatically.

---

# 🛡️ Security Practices

This project implements several Docker security best practices:

| Security Practice | Implementation |
|---|---|
| Non-root container | `appuser` |
| Minimal base image | `python:3.12-slim` |
| No new privileges | `no-new-privileges:true` |
| Resource limits | CPU and memory limits |
| Vulnerability scanning | Trivy |
| Secrets protection | `.env` excluded from Git |
| Dependency/package updates | Docker image package update |
| Health monitoring | Docker health check |

---

# 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Python | Application |
| Docker | Containerization |
| Docker Compose | Multi-container/application management |
| Git | Version control |
| GitHub | Source code hosting |
| GitHub Actions | CI automation |
| Trivy | Container vulnerability scanning |
| Linux/WSL | Development environment |
| Bash | Docker and automation commands |

---

# 📚 Docker Concepts Practiced

This project covers the following Docker concepts:

- Docker images
- Docker containers
- Dockerfile
- Docker build
- Docker run
- Docker exec
- Docker logs
- Docker inspect
- Docker ports
- Docker volumes
- Docker Compose
- Compose health checks
- Environment variables
- Resource limits
- Container security
- Image vulnerability scanning
- Docker networking
- Container lifecycle management

---

# 📈 What I Learned

Through this project, I practiced how to:

- Build a Docker image from a Dockerfile
- Run and manage Docker containers
- Containerize a Python application
- Expose application ports
- Use Docker Compose
- Persist application data
- Configure environment variables
- Implement container health checks
- Run containers as non-root users
- Apply Docker security options
- Limit container resources
- Scan Docker images for vulnerabilities
- Automate Docker testing with GitHub Actions
- Troubleshoot Docker networking and port conflicts
- Manage Docker projects using Git and GitHub

---

# 🧩 Troubleshooting

## Port 8000 is already in use

Check which container is using the port:

```bash
docker ps
```

Stop the existing container if necessary:

```bash
docker stop <container-name>
```

Alternatively, run the test container using another host port:

```bash
docker run -d \
  --name docker-devops-test \
  -p 8001:8000 \
  dockerdevopsproject:latest
```

Then test:

```bash
curl http://localhost:8001
```

---

## Container is not healthy

Check the container status:

```bash
docker compose ps
```

View the logs:

```bash
docker compose logs
```

Inspect the health status:

```bash
docker inspect docker-devops-app --format '{{.State.Health.Status}}'
```

---

# 📌 Project Status

**Status: ✅ Completed**

The project successfully demonstrates a complete Docker-based DevOps workflow including:

```text
Application
     ↓
Docker
     ↓
Docker Compose
     ↓
Health Checks
     ↓
Security
     ↓
Trivy Scan
     ↓
GitHub Actions CI
     ↓
Automated Testing
```

---

# 🚀 Future Improvements

Possible future enhancements include:

- Push Docker images to Docker Hub
- Add automated image tagging
- Add Docker image publishing to GitHub Container Registry
- Add deployment automation
- Add a reverse proxy using Nginx
- Add Prometheus monitoring
- Add Grafana dashboards
- Deploy the application to Azure
- Integrate the project into a larger CI/CD pipeline

---


```text
Linux
  ↓
Bash
  ↓
Git & GitHub
  ↓
Python
  ↓
Docker
  ↓
CI/CD
  ↓
Kubernetes
  ↓
Cloud & Infrastructure
```

---

## 👨‍💻 Author
**Aftab Lone**

Computer Science Graduate | Software Engineer | DevOps Engineer

Building practical projects while developing skills in Linux, Python, Bash, Docker, Cloud, CI/CD, and DevOps.

---


## ⭐ Support

If you find this project useful or are also learning Linux and DevOps, consider giving the repository a ⭐.

---

### 🐧 Keep Learning. Keep Automating. Keep Building.

**Designed & coded from scratch by Aftab with ❤️**

