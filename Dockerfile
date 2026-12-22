FROM node:22-alpine

WORKDIR /app

COPY package.json package-lock.json ./
# Exact versions from the lock file. Then npm, npx, corepack and yarn are
# removed: not needed to run the app, and they bring their own vulnerable
# dependencies (tar, cross-spawn...)
RUN npm ci --omit=dev && \
    rm -rf /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/corepack \
      /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack /opt/yarn-* \
      /usr/local/bin/yarn /usr/local/bin/yarnpkg

COPY server.js ./
COPY public/ ./public/

EXPOSE 3000

RUN chown -R node:node /app
USER node

CMD ["node", "server.js"]
