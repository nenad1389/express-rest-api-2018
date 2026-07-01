FROM node:22-slim

ENV TZ=Asia/Tokyo
ENV LANG=ja_JP.UTF-8

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    default-mysql-client \
    imagemagick ghostscript poppler-utils \
    ca-certificates curl && \
    rm -rf /var/lib/apt/lists/*

RUN corepack enable && corepack prepare yarn@1.22.22 --activate

WORKDIR /app
COPY package.json yarn.lock* .flowconfig /app/
RUN yarn --pure-lockfile || yarn install
