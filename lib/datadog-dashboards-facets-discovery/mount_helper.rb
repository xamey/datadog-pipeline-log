module DatadogDashboardsFacetsDiscovery
  module MountHelper
    def self.mount_engine(router, options = {})
      path = options[:path] || '/datadog-facets'
      constraints = options[:constraints] || {}
      
      router.mount DatadogDashboardsFacetsDiscovery::Engine => path, constraints: constraints
    end
  end
end 