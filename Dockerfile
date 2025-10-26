# Dockerfile

# Use an official Python runtime as a parent image
FROM python:3.11-slim

# Set the working directory in the container
WORKDIR /usr/src/app

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Install any dependencies
# Copy requirements.txt first to leverage Docker caching
COPY requirements.txt /usr/src/app/
RUN pip install --upgrade pip
RUN pip install -r requirements.txt
RUN apt-get update && apt-get install -y netcat-openbsd gcc libc-dev \
    && rm -rf /var/lib/apt/lists/*

COPY . /usr/src/app/

COPY wait-for-db.sh /usr/src/app/
RUN chmod +x /usr/src/app/wait-for-db.sh

# Expose the port the app runs on (Django's default)
EXPOSE 8000

# Run the application (collect static, migrate, and then run the server)
# The actual run command will be specified in docker-compose.yml for convenience
# CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]