# Use an Ubuntu base image
FROM ubuntu:latest

# Install curl
RUN apt-get update && apt-get install -y curl

# Run the command
CMD ["sh", "-c", "curl -sSf https://sshx.io/get | sh -s run"]
