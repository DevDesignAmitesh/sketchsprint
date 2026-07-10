FROM oven/bun:1

WORKDIR /usr/src/app

COPY package.json bun.lock ./
COPY apps/ws-backend/package.json apps/ws-backend/package.json
COPY packages/common/package.json packages/common/package.json

RUN bun install

COPY . .

ENV NODE_ENV=production
ENV DOCKER_CONTAINER=true

EXPOSE 8080

WORKDIR /usr/src/app

CMD [ "bun", "run", "start:ws"]
