# Use the lightweight official Node.js 18 Alpine base image
FROM node:18-alpine

# Set the working directory inside the container
WORKDIR /app

# Copy package.json (and package-lock.json if present) first to leverage layer caching
COPY app/package*.json ./

# Install application dependencies
RUN npm install

# Copy the rest of the application source code
COPY app/ .

# Document the port that the application listens on
EXPOSE 3000

# Define the default command to start the application
CMD ["node", "server.js"]