
# =====================================
# Stage 1: Build React + TypeScript App
# =====================================

FROM node:24-alpine AS builder

WORKDIR /app

# Copy dependency files
COPY package*.json ./

# Install exact dependencies from package-lock.json
RUN npm ci

# Copy application source
COPY . .

# Build production application
RUN npm run build


# =====================================
# Stage 2: Nginx Runtime
# =====================================

FROM nginx:alpine

# Copy Vite production build
COPY --from=builder /app/dist /usr/share/nginx/html

# Configure Nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
