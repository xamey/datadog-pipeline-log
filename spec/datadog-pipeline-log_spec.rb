# frozen_string_literal: true

require "spec_helper"

RSpec.describe DatadogPipelineLog do
  describe ".init" do
    it "yields the configuration object" do
      expect { |b| described_class.init(&b) }.to yield_with_args(described_class.configuration)
    end

    it "allows configuration to be set" do
      described_class.init do |config|
        config.dd_api_key = "test_key"
        config.site = "test.datadoghq.com"
      end

      expect(described_class.configuration.dd_api_key).to eq("test_key")
      expect(described_class.configuration.site).to eq("test.datadoghq.com")
    end
  end

  describe ".configuration" do
    it "returns a Configuration instance" do
      expect(described_class.configuration).to be_a(DatadogPipelineLog::Configuration)
    end

    it "returns the same instance on subsequent calls" do
      config1 = described_class.configuration
      config2 = described_class.configuration
      expect(config1).to be(config2)
    end
  end

  describe ".client" do
    before do
      described_class.reset!
    end

    it "returns a Client instance" do
      described_class.configuration.dd_api_key = "test_key"
      expect(described_class.client).to be_a(DatadogPipelineLog::Client)
    end

    it "returns the same instance on subsequent calls" do
      described_class.configuration.dd_api_key = "test_key"
      client1 = described_class.client
      client2 = described_class.client
      expect(client1).to be(client2)
    end

    it "raises an error when configuration is invalid" do
      expect { described_class.client }.to raise_error(ArgumentError, "DD-API-KEY is required")
    end
  end

  describe ".reset!" do
    it "resets configuration and client to nil" do
      # Set up some state
      described_class.configuration.dd_api_key = "test_key"
      described_class.client

      described_class.reset!

      expect(described_class.instance_variable_get(:@configuration)).to be_nil
      expect(described_class.instance_variable_get(:@client)).to be_nil
    end
  end
end 