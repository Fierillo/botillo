FROM node:22.23.4-bookworm-slim

WORKDIR /app

ENV COREPACK_ENABLE_DOWNLOAD_PROMPT=0
RUN corepack enable

COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile

COPY . .
RUN pnpm build \
  && mkdir -p src/db \
  && chown -R node:node /app

USER node

CMD ["node", "dist/index.js"]
