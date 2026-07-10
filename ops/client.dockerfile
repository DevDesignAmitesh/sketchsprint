FROM oven/bun:1

WORKDIR /usr/src/app

COPY package.json bun.lock ./
COPY apps/client/package.json apps/client/package.json
COPY packages/common/package.json packages/common/package.json

RUN bun install

COPY . .

ENV NODE_ENV=production
ENV DOCKER_CONTAINER=true

RUN bun run build:client

EXPOSE 3000

CMD [ "bun", "run", "start:client"]
