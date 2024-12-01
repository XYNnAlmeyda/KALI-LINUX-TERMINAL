# Use the official Ubuntu image
FROM ubuntu:latest

# Install Node.js, npm, and any additional dependencies
RUN apt-get update && \
    apt-get install -y curl && \
    curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs

# Create and change to the app directory
WORKDIR /usr/src/app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install app dependencies
RUN npm install

# Copy the rest of the application code
COPY . .

# Copy the api/index.js file
COPY index.js .index.js

# Expose the port the app runs on
EXPOSE 3000

# Run the application
CMD ["npm", "start"]