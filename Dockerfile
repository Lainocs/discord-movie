# Bot Discord : pas de port, la sante vient de /tmp/ready (index.js).
FROM node:26.14.0-alpine3.24 AS deps
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund

FROM node:26.14.0-alpine3.24
WORKDIR /app
ENV NODE_ENV=production
COPY --from=deps /app/node_modules ./node_modules
COPY . .
USER node
# temoin lu par le controle de sante du compose
HEALTHCHECK --interval=30s --start-period=60s --start-interval=2s CMD test -n "$(find /tmp/ready -mmin -2)"
CMD ["node", "index.js"]
