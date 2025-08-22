# frozen_string_literal: true

require_relative "datadog-pipeline-log/version"
require_relative "datadog-pipeline-log/datadog-client/client"
require_relative "datadog-pipeline-log/datadog-client/configuration"
require_relative "datadog-pipeline-log/models/datadog_dashboard_with_facets"
require_relative "datadog-pipeline-log/services/datadog_dashboard_with_facets_collector"

module DatadogPipelineLog
  class << self
    def init
      yield(configuration)
    end

    def dashboards_with_facets
      DatadogPipelineLog::Services::DatadogDashboardWithFacetsCollector.new(client.dashboards_api).dashboards_with_facets
    end

    private

    def configuration
      @configuration ||= DatadogPipelineLog::DatadogClient::Configuration.new
    end

    def client
      @client ||= DatadogPipelineLog::DatadogClient::Client.new(configuration)
    end

    def reset!
      @configuration = nil
      @client = nil
    end
  end
end