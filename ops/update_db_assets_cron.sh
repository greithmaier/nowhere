docker exec systembrett npm install yarn -g --force
docker exec systembrett bin/webpack
docker exec systembrett rails db:migrate STATEMENT_TIMEOUT=900s
docker exec systembrett whenever --update-crontab --set environment='production'
