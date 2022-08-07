# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.0.0'

gem 'awesome_print'
gem 'bootsnap'
gem 'devise'
gem 'httparty'
gem 'jbuilder', '~> 2.7'
gem 'jquery-rails'
gem 'pg'
gem 'puma'
gem 'rails', '~> 6.1'
gem 'sass-rails', '>= 6'
gem 'sidekiq'
gem 'slim'
gem 'webpacker', '~> 5.0'
gem 'whenever'

group :development do
  gem 'listen'
  gem 'solargraph'
  gem 'spring'
  gem 'spring-watcher-listen'
  gem 'web-console', '>= 3.3.0'
end

group :test do
  gem 'capybara'
  gem 'database_cleaner'
  gem 'factory_bot_rails'
  gem 'guard'
  gem 'guard-rspec'
  gem 'guard-rubocop'
  gem 'headless'
  gem 'poltergeist'
  gem 'rails-controller-testing'
  gem 'rspec-rails'
  gem 'rspec-retry'
  gem 'rubocop-rspec-focused'
  gem 'simplecov'
  gem 'timecop'
  gem 'vcr'
  gem 'webmock'
end

group :development, :test do
  gem 'byebug', platforms: %i[mri mingw x64_mingw]
  gem 'faker'
end

gem 'tzinfo-data', platforms: %i[mingw mswin x64_mingw jruby]
