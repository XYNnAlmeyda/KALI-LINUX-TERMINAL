# Use a base image with curl and sh installed
FROM ubuntu:latest

# Install curl
RUN apk add --no-cache curl

# Run the script
CMD ["sh", "-c", "curl -sSf https://sshx.io/get | sh -s run"]
