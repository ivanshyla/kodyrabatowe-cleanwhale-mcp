FROM node:24-alpine

WORKDIR /app
ENV NODE_ENV=production

COPY package.json index.mjs glama.json server.json LICENSE README.md ./

USER node
ENTRYPOINT ["node", "index.mjs"]
