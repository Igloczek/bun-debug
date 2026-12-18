ARG BUN_VERSION=1.5.0
FROM oven/bun:${BUN_VERSION}
RUN apt-get update && apt-get install -y python3 build-essential

WORKDIR /usr/src/app
COPY package.json bun.lock ./
RUN bun install --verbose
