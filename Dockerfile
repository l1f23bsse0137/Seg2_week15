
# Stage 1: Build application using Parcel
FROM node:22-alpine AS builder

WORKDIR /app

# Copy package files
COPY package.json package-lock.json ./

# Install dependencies
RUN npm ci --include=dev

# Copy remaining project files
COPY . .

# Build static website
RUN npx parcel build src/index.html --dist-dir dist --public-url /

# Stage 2: Serve website using Nginx
FROM nginx:1.27-alpine AS runtime

# Copy Parcel output to Nginx
COPY --from=builder /app/dist/ /usr/share/nginx/html/

# Expose port
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
