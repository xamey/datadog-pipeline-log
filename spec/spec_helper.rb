# frozen_string_literal: true

require "bundler/setup"
require "rspec"
require "datadog-pipeline-log"

# Mock the DatadogAPIClient to avoid external dependencies in tests
module DatadogAPIClient
  module V1
    class APIClient
      def initialize
        # Mock implementation
      end
    end

    def self.configure
      config = Object.new
      config.instance_eval do
        def api_key=(key)
          @api_key = key
        end

        def server_variables=(vars)
          @server_variables = vars
        end

        def api_key
          @api_key
        end

        def server_variables
          @server_variables ||= {}
        end
      end
      yield(config)
    end
  end
end

RSpec.configure do |config|
  # Enable flags like --only-failures and --next-failure
  config.example_status_persistence_file_path = ".rspec_status"

  # Disable RSpec exposing methods globally on `Module` and `main`
  config.disable_monkey_patching!

  config.expect_with :rspec do |c|
    c.syntax = :expect
  end

  # Run specs in random order to surface order dependencies
  config.order = :random

  # Seed global randomization in this process using the `--seed` CLI option
  Kernel.srand config.seed

  # Clean up any state between tests
  config.before(:each) do
    DatadogPipelineLog.reset! if defined?(DatadogPipelineLog)
  end
end

# Shared contexts and examples
RSpec.shared_context "shared examples" do
  let(:valid_config) do
    config = DatadogPipelineLog::Configuration.new
    config.dd_api_key = "test_api_key_12345"
    config.site = "test.datadoghq.com"
    config
  end

  let(:invalid_config) do
    DatadogPipelineLog::Configuration.new
  end
end
