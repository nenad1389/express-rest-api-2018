FROM node:22

ENV TZ Asia/Tokyo
ENV LANG=ja_JP.UTF-8

RUN apt-get update && \
    apt-get clean && \
    apt-get install -y --no-install-recommends \
    default-mysql-client \
    imagemagick ghostscript poppler-utils \
    locales && \
    sed -i '/ja_JP.UTF-8/s/^# //' /etc/locale.gen && \
    locale-gen && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
ADD package.json yarn.lock .flowconfig /app/
RUN yarn --pure-lockfile
