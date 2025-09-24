#!/usr/bin/env ruby
# Example of mounting Datadog Pipeline Log engine in Rails routes

require 'datadog-dashboards-facets-discovery'

# Initialize the gem
DatadogDashboardsFacetsDiscovery.init do |config|
  config.dd_api_key = ENV['DD_API_KEY'] || 'your-datadog-api-key-here'
  config.site = 'datadoghq.eu'
end

puts "🚀 Datadog Pipeline Log initialized with mount system"

puts "\n📱 To add dashboard views to your Rails app, add this to your routes.rb:"
puts ""
puts "  # Mount the engine at /datadog (default)"
puts "  DatadogDashboardsFacetsDiscovery.mount(self)"
puts ""
puts "  # Or mount at a custom path"
puts "  DatadogDashboardsFacetsDiscovery.mount(self, path: '/monitoring')"
puts ""
puts "  # Or mount with constraints"
puts "  DatadogDashboardsFacetsDiscovery.mount(self, path: '/admin/datadog', constraints: { subdomain: 'admin' })"
puts ""

puts "🎯 This will create the following routes:"
puts "  GET /datadog          -> DatadogDashboardsFacetsDiscovery::DashboardsController#index"
puts "  GET /datadog/dashboards -> DatadogDashboardsFacetsDiscovery::DashboardsController#index"
puts ""

puts "💡 The engine automatically:"
puts "  - Handles all view rendering"
puts "  - Provides beautiful dashboard layouts"
puts "  - Includes statistics and interactive views"
puts "  - Uses the dashboards_with_facets method"
puts "  - Is completely isolated from your main app"

puts "\n🎉 Mount integration complete!"
puts "💡 Just add one line to your routes.rb and you're done!" 