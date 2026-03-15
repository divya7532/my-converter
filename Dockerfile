FROM python:3.10-slim

# Install ffmpeg so the app doesn't crash
RUN apt-get update && \
    apt-get install -y ffmpeg && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install your Python packages
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy your code into the server
COPY . .

# Create the downloads folder 
RUN mkdir -p downloads && chmod 777 downloads

# Start the server
CMD ["gunicorn", "-b", "0.0.0.0:7860", "--workers", "1", "--threads", "8", "--timeout", "0", "app:app"]