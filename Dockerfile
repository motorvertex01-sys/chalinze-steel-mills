FROM node:22-bookworm-slim AS build

WORKDIR /app

RUN apt-get update \
  && apt-get install --yes --no-install-recommends python3 make g++ \
  && rm -rf /var/lib/apt/lists/*

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build && npm prune --omit=dev

FROM node:22-bookworm-slim AS runtime

WORKDIR /app
ENV NODE_ENV=production \
    PORT=4173 \
    DATA_DIRECTORY=/var/lib/chalinze-steel-mills

COPY --from=build --chown=node:node /app /app
RUN mkdir -p /var/lib/chalinze-steel-mills \
  && chown node:node /var/lib/chalinze-steel-mills

VOLUME ["/var/lib/chalinze-steel-mills"]
EXPOSE 4173
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
  CMD ["node", "-e", "fetch('http://127.0.0.1:4173/healthz').then((response) => process.exit(response.ok ? 0 : 1)).catch(() => process.exit(1))"]

USER node
CMD ["npm", "start"]
