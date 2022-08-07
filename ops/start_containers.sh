#!/bin/bash

# postgres
docker run -d -e POSTGRES_PASSWORD=$PSQL_PWD -e POSTGRES_HOST_AUTH_METHOD=md5 -e POSTGRES_USER=postgres --network=webproxy_nowhere --name=postgres_nowhere --restart=always -v /srv/www/nowhere/tmp/db:/var/lib/postgresql/data:z postgres:12

# web
docker run -d -v /srv/www/nowhere:/app -e BASIC_AUTH=$BASIC_AUTH_NOWHERE -e BASIC_AUTH_PWD=$BASIC_AUTH_NOWHERE_PWD -e PSQL_PWD=$PSQL_PWD -e POSTGRES_HOST=postgres_nowhere -e REDIS_SERVER=redis_nowhere -e RAILS_SERVE_STATIC_FILES=true -e RAILS_ENV=production --restart=always -e VIRTUAL_HOST=nowhere.reithmaier-it.com -e LETSENCRYPT_HOST=nowhere.reithmaier-it.com -e LETSENCRYPT_EMAIL=guenther@reithmaier-it.com -e VIRTUAL_PORT=3000 --network=webproxy_nowhere --name=nowhere nowhere_web:latest

# redis
docker run -d -e RAILS_ENV=production -e RAILS_LOG_TO_STDOUT=true --restart=always --network=webproxy_nowhere --name=redis_nowhere -v /srv/www/nowhere/tmp/redis:/data redis:latest redis-server --appendonly yes

# workers
#docker run -d -e EXAMPLE_API_KEY=$EXAMPLE_API_KEY -e PSQL_PWD=$PSQL_PWD -e POSTGRES_HOST=postgres_nowhere --restart=always -e RAILS_ENV=production --network=webproxy_nowhere --name=sidekiq_nowhere -e REDIS_SERVER=redis_nowhere -v /srv/www/nowhere:/app nowhere_web:latest bundle exec sidekiq -q default

# setup command
#docker run -it -v /srv/www/nowhere:/app -e BASIC_AUTH=$BASIC_AUTH_NOWHERE -e BASIC_AUTH_PWD=$BASIC_AUTH_NOWHERE_PWD -e PSQL_PWD=$PSQL_PWD -e POSTGRES_HOST=postgres_nowhere -e REDIS_SERVER=redis_nowhere -e RAILS_SERVE_STATIC_FILES=true -e RAILS_ENV=production --restart=always -e VIRTUAL_HOST=nowhere.reithmaier-it.com -e LETSENCRYPT_HOST=nowhere.reithmaier-it.com -e LETSENCRYPT_EMAIL=guenther@reithmaier-it.com -e VIRTUAL_PORT=3000 --network=webproxy_nowhere --name=nowhere nowhere_web:latest bash
