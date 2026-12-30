#!/bin/bash
# Sobe MongoDB, API e nginx no mesmo container.
# Se qualquer um deles cair, o container inteiro encerra (e o Docker reinicia).

DATA=/app/data

# Fixos dentro do container, mesmo que o .env informado traga outros valores
export PORT=3000
export MONGO_URL=mongodb://127.0.0.1:27017
export UPLOAD_PATH=$DATA/uploads

mkdir -p "$DATA/mongo" "$DATA/uploads" || exit 1
# O nginx roda sem root e precisa conseguir ler os uploads
chmod a+x "$DATA" && chmod a+rx "$DATA/uploads" && chmod 700 "$DATA/mongo" || exit 1

pids=()
shutdown() {
  trap '' TERM INT
  kill "${pids[@]}" 2>/dev/null
  wait
  exit "$1"
}
trap 'shutdown 0' TERM INT

mongod --dbpath "$DATA/mongo" --bind_ip 127.0.0.1 --quiet &
mongo_pid=$!
pids+=("$mongo_pid")

until (echo > /dev/tcp/127.0.0.1/27017) 2>/dev/null; do
  if ! kill -0 "$mongo_pid" 2>/dev/null; then
    echo 'O MongoDB não iniciou.' >&2
    exit 1
  fi
  sleep 1
done

node server.js &
pids+=("$!")

nginx -g 'daemon off;' &
pids+=("$!")

wait -n
echo 'Um dos processos encerrou, finalizando o container.' >&2
shutdown 1
