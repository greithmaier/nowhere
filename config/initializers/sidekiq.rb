# frozen_string_literal: true

Sidekiq.default_worker_options = {
  retry: 1,
  dead: true,
  backtrace: true
}

Sidekiq.configure_client do |config|
  config.redis = Rails.application.config.sidekiq.fetch(:redis)
end

Sidekiq.configure_server do |config|
  config.redis = Rails.application.config.sidekiq.fetch(:redis)
end
