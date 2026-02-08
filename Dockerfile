# Use Python 3.9 Slim version (Lightweight)
FROM python:3.13-slim

# Set the working directory inside the container
WORKDIR /app

# Install system dependencies (Required for bcrypt 3.2.0)
RUN apt-get update && apt-get install -y build-essential && rm -rf /var/lib/apt/lists/*

# Copy requirements and install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Expose the port the app runs on
EXPOSE 8000

# Command to run the application
# Note: We use "backend.main:app" assuming your folder structure is root/backend/main.py
CMD ["uvicorn", "backend.main:app", "--host", "0.0.0.0", "--port", "8000"]
