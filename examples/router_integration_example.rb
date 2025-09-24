#!/usr/bin/env ruby
# Example of integrating Datadog Pipeline Log views with web frameworks

require 'datadog-dashboards-facets-discovery'

# Initialize the gem
DatadogDashboardsFacetsDiscovery.init do |config|
  config.dd_api_key = ENV['DD_API_KEY'] || 'your-datadog-api-key-here'
  config.site = 'datadoghq.eu'
end

puts "🚀 Datadog Dashboards Facets Discovery initialized with view system"

# Example 1: Direct view rendering (for any web framework)
puts "\n📱 Example 1: Direct view rendering"
html_content = DatadogDashboardsFacetsDiscovery.render_dashboards_view("My Production Dashboards")
puts "✅ Generated HTML view (#{html_content.length} characters)"

# Example 2: Content-only rendering (for AJAX/partial requests)
puts "\n🔄 Example 2: Content-only rendering"
content_only = DatadogDashboardsFacetsDiscovery.render_dashboards_content
puts "✅ Generated content-only view (#{content_only.length} characters)"

# Example 3: Rails integration
puts "\n🛤️  Example 3: Rails integration"
puts "In your Rails routes.rb file:"
puts "  DatadogDashboardsFacetsDiscovery.add_rails_routes(self, path: '/monitoring/dashboards', as: :monitoring_dashboards)"
puts ""
puts "In your DatadogController:"
puts "  def dashboards"
puts "    @dashboards = DatadogDashboardsFacetsDiscovery.dashboards_with_facets"
puts "    render html: DatadogDashboardsFacetsDiscovery.render_dashboards_view('Production Monitoring').html_safe"
puts "  end"

# Example 4: Sinatra integration
puts "\n🎭 Example 4: Sinatra integration"
puts "In your Sinatra app:"
puts "  DatadogDashboardsFacetsDiscovery.add_sinatra_routes(app, path: '/monitoring', title: 'System Monitoring')"

# Example 5: Hanami integration
puts "\n🌸 Example 5: Hanami integration"
puts "In your Hanami routes:"
puts "  DatadogDashboardsFacetsDiscovery.add_hanami_routes(self, path: '/monitoring/dashboards')"
puts ""
puts "In your Datadog::Dashboards action:"
puts "  def call"
puts "    dashboards = DatadogDashboardsFacetsDiscovery.dashboards_with_facets"
puts "    self.body = DatadogDashboardsFacetsDiscovery.render_dashboards_view('System Monitoring')"
puts "  end"

# Example 6: Generic web framework integration
puts "\n🌐 Example 6: Generic web framework integration"
puts "For any web framework, you can use:"
puts "  html = DatadogDashboardsFacetsDiscovery.render_dashboards_view('Custom Title')"
puts "  # Then render this HTML in your framework's response"

puts "\n🎉 Integration examples complete!"
puts "💡 The views are now isolated in lib/datadog-dashboards-facets-discovery/views/"
puts "💡 Use DatadogDashboardsFacetsDiscovery.render_dashboards_view() to render the main view"
puts "💡 Use DatadogDashboardsFacetsDiscovery.render_dashboards_content() for AJAX/partial requests"
puts "💡 Use the router integration helpers for popular frameworks" 