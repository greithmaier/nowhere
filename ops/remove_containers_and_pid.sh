#!/bin/bash

rm tmp/pids/server.pid

docker rm systembrett
docker rm postgres_systembrett
docker rm redis_systembrett
#docker rm sidekiq_systembrett
