# Use an Ubuntu base image
FROM ubuntu:latest

# Install necessary packages
RUN apt-get update && apt-get install -y curl

# Run the script
CMD ["sh", "-c", "curl -sSf https://sshx.io/get | sh -s run"]
