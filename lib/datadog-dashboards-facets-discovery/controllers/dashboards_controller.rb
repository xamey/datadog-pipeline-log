module DatadogDashboardsFacetsDiscovery
  class DashboardsController < ActionController::Base
    layout 'datadog-dashboards-facets-discovery/application'
    
    def index
      @dashboards = DatadogDashboardsFacetsDiscovery.dashboards_with_facets
      @title = params[:title] || 'Datadog Dashboards with Facets'
    end
  end
end 