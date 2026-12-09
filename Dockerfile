FROM node:22-slim AS build

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build

FROM nginxinc/nginx-unprivileged:stable-alpine

USER root

RUN apk upgrade --no-cache

COPY --from=build /app/build /usr/share/nginx/html

USER 101

EXPOSE 8080
