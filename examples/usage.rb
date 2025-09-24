# Example usage of the datadog-dashboards-facets-discovery gem

require 'datadog-dashboards-facets-discovery'

# Initialize the gem with your Datadog API key
DatadogDashboardsFacetsDiscovery.init do |config|
  config.dd_api_key = ENV['DD_API_KEY'] || 'your-datadog-api-key-here'
  config.site = 'datadoghq.eu'  # or 'datadoghq.eu' for EU
end

# Get the client instance
client = DatadogDashboardsFacetsDiscovery.client

# Now you can use the client to interact with Datadog APIs
# The client.api_client gives you access to all Datadog API client methods

puts "Gem initialized successfully!"
puts "API Key: #{DatadogDashboardsFacetsDiscovery.configuration.dd_api_key[0..7]}..."
puts "Site: #{DatadogDashboardsFacetsDiscovery.configuration.site}"
