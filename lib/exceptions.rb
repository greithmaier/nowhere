# frozen_string_literal: true

module Exceptions
  class NoDataError < StandardError; end

  class NotImplementedError < StandardError; end

  class AlgParamError < StandardError; end

  class BrokerNotConnectedError < StandardError; end
end
