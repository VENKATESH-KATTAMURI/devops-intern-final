# Use official Python runtime as base image
FROM python:3.11-slim

# Set working directory in container
WORKDIR /app

# Copy the Python script into the container
COPY hello.py .

# Set metadata labels
LABEL maintainer="DevOps Intern"
LABEL description="Simple Hello DevOps container for assessment"
LABEL version="1.0"

# Run the Python script when container starts
CMD ["python", "hello.py"]
