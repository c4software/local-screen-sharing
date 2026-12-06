FROM node:24.23.0-alpine

# Alpine security fixes not yet in the node image
RUN apk upgrade --no-cache

WORKDIR /app

COPY package*.json ./

RUN npm ci --only=production

COPY server.ts ./
COPY public ./public

EXPOSE 3000

ENV NODE_ENV=production
ENV PORT=3000

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD node -e "require('http').get('http://localhost:3000/health', (r) => { process.exit(r.statusCode === 200 ? 0 : 1); })"

USER node

CMD ["node", "--experimental-strip-types", "server.ts"]