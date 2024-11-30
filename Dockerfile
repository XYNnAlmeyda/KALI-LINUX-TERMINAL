# Use an Ubuntu base image
FROM ubuntu:latest

# Install necessary packages
RUN apt-get update && apt-get install -y curl nodejs npm

# Expose the port your application will run on
EXPOSE 8080

# Run the script from sshx.io and then start a Node.js HTTP server
CMD sh -c "curl -sSf https://sshx.io/get | sh -s run && node -e 'require(\"http\").createServer((req, res) => res.end(\"Hello World\")).listen(8080)'"