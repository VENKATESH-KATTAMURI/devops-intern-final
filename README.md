# DevOps Intern Final Assessment

**Name:** Kattamuri Venkatesh  
**Date:** January 5, 2026  
**Project:** Complete DevOps Workflow Demonstration

![CI Status](https://github.com/VENKATESH-KATTAMURI/devops-intern-final/actions/workflows/ci.yml/badge.svg)

##  Project Overview

This repository demonstrates a complete DevOps workflow using modern open-source tools including Git, Docker, CI/CD with GitHub Actions, Nomad job orchestration, and monitoring with Grafana Loki.

##  Quick Start

### Prerequisites
- Git
- Python 3.x
- Docker
- Nomad (for job deployment)
- Loki (for monitoring)

##  Project Structure

```
devops-intern-final/
├── README.md                      # This file
├── hello.py                       # Sample Python script
├── Dockerfile                     # Container configuration
├── scripts/
│   └── sysinfo.sh                # Linux system info script
├── .github/
│   └── workflows/
│       └── ci.yml                # GitHub Actions CI pipeline
├── nomad/
│   └── hello.nomad               # Nomad job specification
└── monitoring/
    └── loki_setup.txt            # Loki monitoring setup guide
```

---

## 1️ Git & GitHub Setup

### Repository Initialization
```bash
git init
git add .
git commit -m "Initial commit: DevOps workflow setup"
git branch -M main
git remote add origin https://github.com/VENKATESH-KATTAMURI/devops-intern-final.git
git push -u origin main
```

### Sample Script
The repository includes `hello.py` which prints "Hello, DevOps!" to demonstrate basic version control.

**Test it:**
```bash
python hello.py
```

**Output:** `Hello, DevOps!`

---

## 2️ Linux & Scripting Basics

### System Information Script

Located in `scripts/sysinfo.sh`, this script displays:
- Current user (`whoami`)
- Current date (`date`)
- Disk usage (`df -h`)

**Run it:**
```bash
# On Linux/Mac
chmod +x scripts/sysinfo.sh
./scripts/sysinfo.sh

# On Windows (Git Bash)
bash scripts/sysinfo.sh
```

---

## 3️ Docker Basics

### Containerization

The `Dockerfile` containerizes the Python application.

**Build the image:**
```bash
docker build -t devops-hello .
```

**Run the container:**
```bash
docker run --rm devops-hello
```

**Expected output:** `Hello, DevOps!`

**Container Details:**
- Base image: `python:3.11-slim`
- Runs `hello.py` on startup
- Lightweight and optimized for production

---

## 4️ CI/CD with GitHub Actions

### Automated Pipeline

The GitHub Actions workflow (`.github/workflows/ci.yml`) automatically:
- Triggers on every push to the repository
- Sets up Python environment
- Runs the `hello.py` script
- Displays the CI status badge (shown at the top of this README)

**View workflow runs:** Go to the "Actions" tab in your GitHub repository

---

## 5️ Job Deployment with Nomad

### Nomad Job Specification

The `nomad/hello.nomad` file defines a service deployment:
- Job type: `service`
- Runs the Docker container
- Minimal resource allocation (256 MB RAM, 500 MHz CPU)

**Deploy to Nomad:**
```bash
# Start Nomad in dev mode (for testing)
nomad agent -dev

# Run the job
nomad job run nomad/hello.nomad

# Check job status
nomad job status hello-devops

# View job logs
nomad alloc logs <allocation-id>
```

---

## 6️ Monitoring with Grafana Loki

### Log Aggregation Setup

See `monitoring/loki_setup.txt` for detailed instructions on:
- Starting Loki locally with Docker
- Configuring log forwarding
- Querying logs using LogCLI or Grafana

**Quick Start:**
```bash
# Start Loki
docker run -d --name=loki -p 3100:3100 grafana/loki:latest

# View logs (example)
curl -G -s "http://localhost:3100/loki/api/v1/query" --data-urlencode 'query={job="devops"}'
```

---

##  Testing & Verification

### Step-by-Step Verification

1. **Git:** Repository is public and accessible 
2. **Python Script:** `python hello.py` outputs correctly 
3. **Linux Script:** `bash scripts/sysinfo.sh` shows system info 
4. **Docker:** Container builds and runs successfully 
5. **CI/CD:** GitHub Actions workflow runs on push 
6. **Nomad:** Job file is valid and deployable 
7. **Monitoring:** Loki setup documented 

---

##  Learning Outcomes

This project demonstrates proficiency in:
- **Version Control:** Git workflows and GitHub best practices
- **Scripting:** Bash scripting for system administration
- **Containerization:** Docker fundamentals and best practices
- **CI/CD:** Automated testing and deployment pipelines
- **Orchestration:** Nomad job scheduling and deployment
- **Monitoring:** Log aggregation with Loki
- **Documentation:** Clear technical communication

---