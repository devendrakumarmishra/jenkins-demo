# Use Node.js base image
FROM node:20

# Set working directory inside container
WORKDIR /app

# Copy package files first
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy remaining project files
COPY . .

# Expose port
EXPOSE 3000

# Start the app
CMD ["npm", "start"]