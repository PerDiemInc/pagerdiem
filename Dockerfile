FROM node:26-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33
WORKDIR /app
ENV NODE_ENV=production
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY src ./src
COPY skills ./skills
# Optional extra CA certificates (e.g. the Amazon RDS bundle); see certs/README.md.
COPY certs ./certs
# /data is only used if you opt into SQLite with DATABASE_PATH=/data/pagerdiem.db.
RUN mkdir -p /data && chown node:node /data
USER node
EXPOSE 3000
HEALTHCHECK CMD wget -qO- "http://localhost:${PORT:-3000}/healthz" || exit 1
CMD ["node", "src/server.js"]
