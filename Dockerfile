# Start from a base image that supports bash commands
FROM ubuntu:20.04

# Update and install curl
RUN apt-get update && apt-get install -y curl sudo

# Install CasaOS
RUN curl -fsSL https://get.casaos.io | sudo bash

# Expose necessary ports (adjust as needed for your case)
EXPOSE 80
EXPOSE 443

# Start the required service, replace with the actual service start command for CasaOS
CMD ["/bin/bash"]
