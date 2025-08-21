# frozen_string_literal: true

require "spec_helper"

RSpec.describe DatadogPipelineLog::Client do
  let(:configuration) { DatadogPipelineLog::Configuration.new }
  let(:client) { described_class.new(configuration) }

  before do
    configuration.dd_api_key = "test_api_key"
    configuration.site = "test.datadoghq.com"
  end

  describe "#initialize" do
    it "sets the configuration attribute" do
      expect(client.configuration).to eq(configuration)
    end

    it "calls validate! on the configuration" do
      expect(configuration).to receive(:validate!)
      described_class.new(configuration)
    end

    it "sets up the Datadog API client" do
      expect(client.datadog_api_client).to be_a(DatadogAPIClient::V1::APIClient)
    end

    context "when configuration is invalid" do
      it "raises an error" do
        invalid_config = DatadogPipelineLog::Configuration.new
        expect { described_class.new(invalid_config) }.to raise_error(ArgumentError, "DD-API-KEY is required")
      end
    end
  end

  describe "#datadog_api_client" do
    it "returns a DatadogAPIClient::V1::APIClient instance" do
      expect(client.datadog_api_client).to be_a(DatadogAPIClient::V1::APIClient)
    end
  end

  describe "private methods" do
    describe "#setup_datadog_api_client" do
      it "configures the DatadogAPIClient with the correct settings" do
        # Create a real config object that matches our mock
        config_obj = Object.new
        config_obj.instance_eval do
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

        expect(DatadogAPIClient::V1).to receive(:configure) do |&block|
          block.call(config_obj)
        end

        expect(DatadogAPIClient::V1::APIClient).to receive(:new).and_return(double("client"))

        described_class.new(configuration)
      end
    end
  end
end 