FROM node:20-alpine
WORKDIR /app
COPY package.json server.js index.html ./
RUN rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx /usr/local/lib/node_modules/corepack /usr/local/bin/corepack
ENV PORT=3000
EXPOSE 3000
USER node
CMD ["node", "server.js"]
