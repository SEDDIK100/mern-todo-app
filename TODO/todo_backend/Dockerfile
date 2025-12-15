# Stage 1: Builder (Install dependencies only once)
FROM node:18-alpine AS builder

# Set working directory inside the container
WORKDIR /app

# Copy package.json and package-lock.json for dependencies
COPY package*.json ./

# Install ONLY production dependencies (needed for deployment, faster build)
RUN npm ci --only=production

# Stage 2: Runtime (Run the final app)
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy installed node_modules from builder stage
COPY --from=builder /app/node_modules ./node_modules

# Copy all backend source code
COPY . .

# Security: Run as non-root user
RUN addgroup -g 1001 -S nodejs
RUN adduser -S nodejs -u 1001
USER nodejs

# Health Check: Verify if the app is alive
HEALTHCHECK --interval=30s --timeout=10s --start-period=40s --retries=3 \
  CMD node -e "require('http').get('http://localhost:5000/health', (r) => {if (r.statusCode !== 200) throw new Error(r.statusCode)})" || exit 1

# Expose port
EXPOSE 5000

# Start the application
CMD ["npm", "start"] compos 