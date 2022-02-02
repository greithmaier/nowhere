cd /srv/www/systembrett

ops/stop_containers.sh $1
ops/remove_containers_and_pid.sh $1
ops/rotate_logfiles.sh $1
ops/start_containers.sh $1
ops/update_db_assets_cron.sh $1
