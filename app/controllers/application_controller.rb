# frozen_string_literal: true

class ApplicationController < ActionController::Base
  if ENV['BASIC_AUTH'] && !(Rails.env.test? || Rails.env.development?)
    http_basic_authenticate_with(name: ENV['BASIC_AUTH'], password: ENV['BASIC_AUTH_PWD'])
  end

  around_action :timezone_to_utc!
  #before_action :authenticate_user!
  before_action :login_or_create_default_user

  def login_or_create_default_user
    return if current_user

    user = User.find_or_create_by(email: 'default@exmaple.com')
    sign_in(user)
  end

  def timezone_to_utc!(&block)
    Time.use_zone(ActiveSupport::TimeZone['UTC'], &block)
  end
end
