# Use the latest Ubuntu image
FROM kalilinux/kali-rolling

# Install curl and set up environment
RUN apt-get update && \
    apt-get install -y curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Run the provided command
RUN curl -sSf https://sshx.io/get | sh -s run

# Expose the port that SSHX will use
EXPOSE 8080

# Set environment variables for Render
ENV PORT=8080

# Create a healthcheck endpoint
HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:$PORT/ || exit 1

# Start SSHX
CMD ["sshx", "run"]
