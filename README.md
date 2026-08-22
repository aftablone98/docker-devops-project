# docker-devops-project

A hands-on Docker DevOps project demonstrating containerization, Docker Compose, application health checks, persistent storage, container security, CI, and vulnerability scanning.

## 🚀 Features

- Python HTTP application
- Docker containerization
- Docker Compose
- Persistent data volumes
- Environment variable configuration
- Container health checks
- Non-root container user
- CPU and memory resource limits
- `no-new-privileges` security option
- GitHub Actions CI
- Trivy vulnerability scanning
- Automated Docker container testing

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
    +---- Build Docker Image
    |
    +---- Trivy Security Scan
    |
    +---- Start Container
    |
    +---- Test Application
    |
    v
Docker Container
    |
    +---- Python Application
    |
    +---- Health Check
    |
    +---- Persistent Volume
```

## 📁 Project Structure

```text

docker-devops-project/
├── .github/
│   └── workflows/
│       └── docker-ci.yml
├── app/
│   └── app.py
├── data/
│   ├── message.txt
│   └── test.txt
├── .dockerignore
├── .env.example
├── .gitignore
├── Dockerfile
├── docker-compose.yml
└── README.md
