# Use the latest Ubuntu image
FROM ubuntu:latest

# Install necessary packages
RUN apt-get update && apt-get install -y \
    bash \
    curl \
    wget \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Set the working directory
WORKDIR /app

# Copy any necessary files (if you have scripts or configurations)
# COPY . .

# Start a bash shell
CMD ["bash"] 