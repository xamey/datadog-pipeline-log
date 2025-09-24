module DatadogDashboardsFacetsDiscovery::Services
  class DatadogDashboardWithFacetsCollector
    def initialize(dashboards_api)
      @dashboards_api = dashboards_api
    end

    def dashboards_with_facets
      @dashboards_with_facets ||= dashboards_with_facets_from_api
    end

    private

    def dashboards_ids_list_from_api
      @dashboards_ids_list_from_api ||= @dashboards_api.list_dashboards.dashboards.map(&:id)
    end

    def dashboards_with_facets_from_api
      return [] if dashboards_ids_list_from_api.empty?

      @dashboards_with_facets_from_api ||= dashboards_ids_list_from_api.map do |dashboard_id|
        dashboard = @dashboards_api.get_dashboard(dashboard_id)
        raw_json_config = dashboard.to_json
        facets = raw_json_config.scan(/:facet=>\\\"([^\\\"]+)\\\"/).flatten.map { |facet| facet.gsub(/^@/, "") }

        DatadogDashboardsFacetsDiscovery::Models::DatadogDashboardWithFacets.new(dashboard_id, facets) if facets.any?
      end.compact
    end
  end
end