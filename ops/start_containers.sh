#!/bin/bash

# postgres
docker run -d -e POSTGRES_PASSWORD=$PSQL_PWD -e POSTGRES_HOST_AUTH_METHOD=md5 -e POSTGRES_USER=postgres --network=webproxy_systembrett --name=postgres_systembrett --restart=always -v /srv/www/systembrett/tmp/db:/var/lib/postgresql/data:z postgres:12

# web
docker run -d -v /srv/www/systembrett:/app -e BASIC_AUTH=$BASIC_AUTH_BRETT -e BASIC_AUTH_PWD=$BASIC_AUTH_BRETT_PWD -e PSQL_PWD=$PSQL_PWD -e POSTGRES_HOST=postgres_systembrett -e REDIS_SERVER=redis_systembrett -e RAILS_SERVE_STATIC_FILES=true -e RAILS_ENV=production --restart=always -e VIRTUAL_HOST=systembrett.ftl-trading.com -e LETSENCRYPT_HOST=systembrett.ftl-trading.com -e LETSENCRYPT_EMAIL=guenther@reithmaier-it.com -e VIRTUAL_PORT=3000 --network=webproxy_systembrett --name=systembrett systembrett_web:latest

# redis
docker run -d -e RAILS_ENV=production -e RAILS_LOG_TO_STDOUT=true --restart=always --network=webproxy_systembrett --name=redis_systembrett -v /srv/www/systembrett/tmp/redis:/data redis:latest redis-server --appendonly yes

# workers
#docker run -d -e EXAMPLE_API_KEY=$EXAMPLE_API_KEY -e PSQL_PWD=$PSQL_PWD -e POSTGRES_HOST=postgres_systembrett --restart=always -e RAILS_ENV=production --network=webproxy_systembrett --name=sidekiq_systembrett -e REDIS_SERVER=redis_systembrett -v /srv/www/systembrett:/app systembrett_web:latest bundle exec sidekiq -q default

# setup command
#docker run -it -v /srv/www/systembrett:/app -e BASIC_AUTH=$BASIC_AUTH_BRETT -e BASIC_AUTH_PWD=$BASIC_AUTH_BRETT_PWD -e PSQL_PWD=$PSQL_PWD -e POSTGRES_HOST=postgres_systembrett -e REDIS_SERVER=redis_systembrett -e RAILS_SERVE_STATIC_FILES=true -e RAILS_ENV=production --restart=always -e VIRTUAL_HOST=systembrett.ftl-trading.com -e LETSENCRYPT_HOST=systembrett.ftl-trading.com -e LETSENCRYPT_EMAIL=guenther@reithmaier-it.com -e VIRTUAL_PORT=3000 --network=webproxy_systembrett --name=systembrett systembrett_web:latest bash