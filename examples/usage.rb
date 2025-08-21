# Example usage of the datadog-pipeline-log gem

require 'datadog-pipeline-log'

# Initialize the gem with your Datadog API key
DatadogPipelineLog.init do |config|
  config.dd_api_key = ENV['DD_API_KEY'] || 'your-datadog-api-key-here'
  config.site = 'datadoghq.com'  # or 'datadoghq.eu' for EU
  config.timeout = 30
end

# Get the client instance
client = DatadogPipelineLog.client

# Now you can use the client to interact with Datadog APIs
# The client.api_client gives you access to all Datadog API client methods

puts "Gem initialized successfully!"
puts "API Key: #{DatadogPipelineLog.configuration.dd_api_key[0..7]}..."
puts "Site: #{DatadogPipelineLog.configuration.site}"
