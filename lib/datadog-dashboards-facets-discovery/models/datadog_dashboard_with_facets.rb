module DatadogDashboardsFacetsDiscovery::Models
  class DatadogDashboardWithFacets
    attr_reader :dashboard_id, :facets

    def initialize(dashboard_id, facets)
      @dashboard_id = dashboard_id
      @facets = facets
    end
  end
end