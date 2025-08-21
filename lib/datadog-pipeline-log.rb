# frozen_string_literal: true

require_relative "datadog-pipeline-log/version"
require_relative "datadog-pipeline-log/client"
require_relative "datadog-pipeline-log/configuration"

module DatadogPipelineLog
  class << self
    def init
      yield(configuration)
    end

    def configuration
      @configuration ||= Configuration.new
    end

    def client
      @client ||= Client.new(configuration)
    end

    def reset!
      @configuration = nil
      @client = nil
    end
  end
end 