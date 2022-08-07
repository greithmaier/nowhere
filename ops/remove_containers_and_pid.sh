#!/bin/bash

rm tmp/pids/server.pid

docker rm nowhere
docker rm postgres_nowhere
docker rm redis_nowhere
#docker rm sidekiq_nowhere
