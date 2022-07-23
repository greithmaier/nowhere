# frozen_string_literal: true

VCR.configure do |config|
  config.cassette_library_dir = 'spec/support/http_cache/'
  config.hook_into :webmock
  config.ignore_localhost = true
  config.allow_http_connections_when_no_cassette = false
end
