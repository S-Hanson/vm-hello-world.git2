# Use a lightweight base image with Python 3.11 pre-installed
# This base image provides the operating system and Python runtime.
FROM python:3.11-slim

# Set the working directory inside the container's file system to /app.
# All subsequent commands will run relative to this directory.
WORKDIR /app

# Copy requirements.txt into the container and install Flask.
# We install dependencies first to leverage Docker's build cache.
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the actual application code (app.py) into the container.
COPY app.py .

# Inform Docker that the container listens on port 5000 (Flask's default).
EXPOSE 5000

# Define the command that runs the app when the container starts.
# This is the final step that actually launches your Flask application.
CMD ["python", "app.py"]
