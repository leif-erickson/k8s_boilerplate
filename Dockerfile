# -------------------
#    BUILD STAGE
# -------------------
FROM node:20-alpine AS builder
WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build

# -------------------
#    FINAL IMAGE
# -------------------
FROM node:20-alpine
WORKDIR /app

# non-root user (good practice)
RUN addgroup -g 1001 nodejs && \
    adduser -S appuser -u 1001 -G nodejs

COPY --from=builder --chown=appuser:nodejs /app/dist ./dist
COPY --from=builder --chown=appuser:nodejs /app/node_modules ./node_modules
COPY --from=builder --chown=appuser:nodejs /app/package.json ./

USER appuser
EXPOSE 3000

CMD ["node", "dist/index.js"]