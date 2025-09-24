# frozen_string_literal: true

require_relative "datadog-dashboards-facets-discovery/version"
require_relative "datadog-dashboards-facets-discovery/datadog-client/client"
require_relative "datadog-dashboards-facets-discovery/datadog-client/configuration"
require_relative "datadog-dashboards-facets-discovery/models/datadog_dashboard_with_facets"
require_relative "datadog-dashboards-facets-discovery/services/datadog_dashboard_with_facets_collector"
require_relative "datadog-dashboards-facets-discovery/mount_helper"

# Only require the engine if Rails is available
if defined?(Rails)
  require_relative "datadog-dashboards-facets-discovery/engine"
end

module DatadogDashboardsFacetsDiscovery
  class << self
    def init
      yield(configuration)
    end

    def dashboards_with_facets
      DatadogDashboardsFacetsDiscovery::Services::DatadogDashboardWithFacetsCollector.new(client.dashboards_api).dashboards_with_facets
    end

    # Simple mount helper for Rails routes
    def mount(router, options = {})
      MountHelper.mount_engine(router, options)
    end

    # Public accessors
    def client
      @client ||= DatadogDashboardsFacetsDiscovery::DatadogClient::Client.new(configuration)
    end

    def configuration
      @configuration ||= DatadogDashboardsFacetsDiscovery::DatadogClient::Configuration.new
    end

    def reset!
      @configuration = nil
      @client = nil
    end
  end
end