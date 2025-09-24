module DatadogDashboardsFacetsDiscovery
  class Engine < ::Rails::Engine
    isolate_namespace DatadogDashboardsFacetsDiscovery

    config.autoload_paths += Dir[root.join('lib', 'datadog-dashboards-facets-discovery', 'views')]
    
    initializer 'datadog-dashboards-facets-discovery.assets' do |app|
      app.config.assets.precompile += %w( datadog-dashboards-facets-discovery.css datadog-dashboards-facets-discovery.js )
    end
  end
end 