# Use Node.js LTS (Long Term Support) as the base image
FROM node:20-alpine

# Set the working directory inside the container
WORKDIR /app

# Copy package.json and package-lock.json first
# This takes advantage of Docker's layer caching
COPY package*.json ./

# Install all dependencies (including dev dependencies for the build)
RUN npm install

# Copy the rest of the application source code
COPY . .

# Build the React frontend
# This generates the 'dist' folder that the backend will serve
RUN npm run build

# Expose the port the app runs on
# Note: Render/hosting providers will override this with the PORT env var
EXPOSE 5000

# Start the command defined in package.json
CMD ["npm", "start"]
