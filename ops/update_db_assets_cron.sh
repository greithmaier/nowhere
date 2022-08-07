docker exec nowhere npm install yarn -g --force
docker exec nowhere bin/webpack
docker exec nowhere rails db:migrate STATEMENT_TIMEOUT=900s
docker exec nowhere whenever --update-crontab --set environment='production'
