# frozen_string_literal: true

require "spec_helper"

RSpec.describe "DatadogPipelineLog Integration" do
  describe "complete workflow" do
    it "can be configured and initialized successfully" do
      # Configure the gem
      DatadogPipelineLog.init do |config|
        config.dd_api_key = "integration_test_key"
        config.site = "integration.datadoghq.com"
      end

      # Verify configuration
      expect(DatadogPipelineLog.configuration.dd_api_key).to eq("integration_test_key")
      expect(DatadogPipelineLog.configuration.site).to eq("integration.datadoghq.com")

      # Verify configuration validation passes
      expect { DatadogPipelineLog.configuration.validate! }.not_to raise_error

      # Create client
      client = DatadogPipelineLog.client
      expect(client).to be_a(DatadogPipelineLog::Client)
      expect(client.configuration).to eq(DatadogPipelineLog.configuration)
    end

    it "handles configuration errors gracefully" do
      # Try to create client without API key
      expect { DatadogPipelineLog.client }.to raise_error(ArgumentError, "DD-API-KEY is required")

      # Set invalid site
      DatadogPipelineLog.configuration.dd_api_key = "valid_key"
      DatadogPipelineLog.configuration.site = ""

      expect { DatadogPipelineLog.configuration.validate! }.to raise_error(ArgumentError, "Invalid site format")
    end

    it "can be reset and reconfigured" do
      # Initial configuration
      DatadogPipelineLog.init do |config|
        config.dd_api_key = "first_key"
        config.site = "first.datadoghq.com"
      end

      expect(DatadogPipelineLog.configuration.dd_api_key).to eq("first_key")

      # Reset
      DatadogPipelineLog.reset!

      # New configuration
      DatadogPipelineLog.init do |config|
        config.dd_api_key = "second_key"
        config.site = "second.datadoghq.com"
      end

      expect(DatadogPipelineLog.configuration.dd_api_key).to eq("second_key")
      expect(DatadogPipelineLog.configuration.site).to eq("second.datadoghq.com")
    end
  end
end 