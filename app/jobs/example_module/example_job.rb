# frozen_string_literal: true

module ExampleModule
  class ExampleJob
    include Sidekiq::Worker

    sidekiq_options queue: 'service'

    def perform
      pp 'Example Job'
    end
  end
end
