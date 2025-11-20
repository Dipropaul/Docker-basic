# Use official Node.js image
FROM node:18

# Set working directory
WORKDIR /app

# Copy package files first (better for caching)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all project files
COPY . .

# Expose your Node app port
EXPOSE 5050

# Environment Variables (optional)
ENV MONGO_DB_USERNAME=admin
ENV MONGO_DB_PWD=qwert

# Start server
CMD ["node", "server.js"]
