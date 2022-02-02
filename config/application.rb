# frozen_string_literal: true

require_relative 'boot'

require 'rails/all'

Bundler.require(*Rails.groups)

module Systembrett
  class Application < Rails::Application
    config.load_defaults 5.2
    config.active_job.queue_adapter = :sidekiq
    config.time_zone = 'UTC'
    config.active_record.default_timezone = :local
    config.eager_load_paths << Rails.root.join('lib')

    config.redis = Redis.new(connect_timeout: 1, timeout: 1, host: ENV['REDIS_SERVER'])
    config.sidekiq = { redis: { url: "redis://#{ENV['REDIS_SERVER']}:6379" } }
  end
end
