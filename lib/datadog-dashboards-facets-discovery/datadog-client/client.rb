# frozen_string_literal: true

require 'datadog_api_client'

module DatadogDashboardsFacetsDiscovery::DatadogClient
  class Client
    attr_reader :configuration

    def initialize(configuration)
      @configuration = configuration
      configuration.validate!
      setup_datadog_api_client
    end

    def dashboards_api
      @dashboards_api ||= DatadogAPIClient::V1::DashboardsAPI.new
    end

    private

    def setup_datadog_api_client
      DatadogAPIClient.configure do |config|
        config.api_key = configuration.dd_api_key
        config.application_key = configuration.dd_app_key
        config.server_variables[:site] = configuration.site
      end
    end
  end
end