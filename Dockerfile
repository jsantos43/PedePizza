FROM node:24-bookworm-slim

# MongoDB (repositório oficial) + nginx
ADD https://pgp.mongodb.com/server-7.0.asc /etc/apt/keyrings/mongodb.asc
RUN chmod 644 /etc/apt/keyrings/mongodb.asc \
  && apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates nginx-light \
  && echo "deb [signed-by=/etc/apt/keyrings/mongodb.asc] https://repo.mongodb.org/apt/debian bookworm/mongodb-org/7.0 main" \
    > /etc/apt/sources.list.d/mongodb.list \
  && apt-get update \
  && apt-get install -y --no-install-recommends mongodb-org-server \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY server.js ./
COPY src ./src
COPY public ./public
COPY deploy/nginx.conf /etc/nginx/nginx.conf
COPY deploy/entrypoint.sh /entrypoint.sh

# MONGO_URL também fica aqui para os scripts executados com docker exec
ENV NODE_ENV=production DATABASE_NAME=pedepizza MONGO_URL=mongodb://127.0.0.1:27017

EXPOSE 80
# /app/data/mongo e /app/data/uploads
VOLUME /app/data

ENTRYPOINT ["/entrypoint.sh"]
