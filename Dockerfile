# Stage 1: Build
FROM node:18-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production

# Stage 2: Production
FROM node:18-alpine
WORKDIR /app
RUN addgroup -S nodeuser && adduser -S nodeuser -G nodeuser
COPY --from=builder /app/node_modules ./node_modules
COPY . .
USER nodeuser
EXPOSE 3000
CMD ["node", "src/app.js"]
