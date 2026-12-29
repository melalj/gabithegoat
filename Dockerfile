FROM node:24-alpine
ADD package.json yarn.lock /tmp/
RUN cd /tmp && yarn install --frozen-lockfile --production --silent && mkdir -p /app && cp -a /tmp/node_modules /app/
WORKDIR /app
ADD . /app
# Using node command to enable process signal passing (instead of yarn start)
CMD ["node", "src/index.js"]
