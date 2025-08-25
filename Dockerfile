# Specify a base image
FROM node:14-alpine

# Create a working directry in the container where all our files will go to 
WORKDIR /usr/app

# Copy package.json into the container
COPY ./package.json ./

# Install some dependencies (only if changes were made to package.json file)
RUN npm install

# Copy other files into the container
COPY ./ ./

# Default command
CMD ["npm", "start"]