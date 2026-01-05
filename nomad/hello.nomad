# Nomad Job Specification for Hello DevOps Application
# This job deploys the containerized Python application as a service

job "hello-devops" {
  # Specify the datacenter where this job should run
  datacenters = ["dc1"]
  
  # Job type: service (long-running application)
  type = "service"
  
  # Define the task group
  group "app" {
    # Number of instances to run
    count = 1
    
    # Define the task
    task "hello" {
      # Use Docker driver to run the container
      driver = "docker"
      
      # Docker configuration
      config {
        # Use the Docker image (replace with your image name)
        # If you pushed to Docker Hub: "yourusername/devops-hello:latest"
        # For local testing: "devops-hello:latest"
        image = "devops-hello:latest"
        
        # Force pull image to ensure latest version
        force_pull = false
      }
      
      # Resource allocation
      resources {
        cpu    = 500  # MHz
        memory = 256  # MB
      }
      
      # Environment variables (optional)
      env {
        APP_ENV = "production"
      }
      
      # Logging configuration
      logs {
        max_files     = 3
        max_file_size = 10  # MB
      }
    }
    
    # Restart policy
    restart {
      attempts = 3
      interval = "5m"
      delay    = "15s"
      mode     = "fail"
    }
  }
  
  # Update strategy for rolling deployments
  update {
    max_parallel     = 1
    min_healthy_time = "10s"
    healthy_deadline = "3m"
    auto_revert      = true
  }
}
