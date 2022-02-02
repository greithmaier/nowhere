# frozen_string_literal: true

env :MAILTO, 'template@project.com'
ENV.each { |k, v| env(k, v) }

log_options = ' | tee -a /var/log/cron-whenever.log'
job_type :custom_rake,
         "cd :path && :environment_variable=:environment bundle exec rake :task --silent 2>&1 #{log_options}"

# Ping once per minute
#every '* * * * *' do
#  custom_rake 'do_stuff:ping'
#end
