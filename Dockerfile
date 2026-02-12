
# Use official Python base image
FROM python:3.12-slim

# Set working directory inside the container
#  All subsequent commands run inside the /app directory unless otherwise specified
WORKDIR /app

# Set evironment variables that improve Python performance in containers:
#    - PYTHONDONTWRITEBYTECODE: avoids writing .pyc files (cleaner container)
#    - PYTHONUNBUFFERED: prints logs immediately (important for debugging in containers)
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Install OS level packages needed to build python
# - gcc
# - curl
# - gir
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*


# Create a dedicated non-root user and group
# -m creates a home directory for the user
# -s sets a shell
# Using a fized UID and GID is helpful in some environments 
RUN groupadd -r appuser && useradd -r -g appuser -m -s /bin/bash appuser

# Create virtual environment instide container using venv 
RUN python -m venv /opt/venv

# Ensure the container uses the venv by default
ENV PATH="/opt/venv/bin:$PATH"

# Upgrade pip instide venv
RUN pip install --upgrade pip setuptools wheel


#Copy requirements file to contailer
COPY requirements.txt /app/requirements.txt

# Install python dependencies into the venv
RUN pip install --no-cache-dir -r /app/requirements.txt

# Copy the rest of your project files into the container
COPY . /app

# Fix owenership so non-root user can access files 
RUN chown -R appuser:appuser /app

# Switch to appuser
USER appuser

# Set a default non secret environment variable 
#  Do not set secrets here; devaluts can be overriden at runtime
ENV APP_ENV=dev

# Set the defaualt command when the container starts
CMD ["python", "-m", "src.cli"]