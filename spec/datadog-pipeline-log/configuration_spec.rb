# frozen_string_literal: true

require "spec_helper"

RSpec.describe DatadogPipelineLog::Configuration do
  let(:configuration) { described_class.new }

  describe "#initialize" do
    it "sets default values" do
      expect(configuration.dd_api_key).to be_nil
      expect(configuration.site).to eq("datadoghq.com")
    end
  end

  describe "#dd_api_key=" do
    it "sets the dd_api_key attribute" do
      configuration.dd_api_key = "test_api_key"
      expect(configuration.dd_api_key).to eq("test_api_key")
    end
  end

  describe "#site=" do
    it "sets the site attribute" do
      configuration.site = "custom.datadoghq.com"
      expect(configuration.site).to eq("custom.datadoghq.com")
    end
  end

  describe "#validate!" do
    context "when dd_api_key is nil" do
      it "raises an ArgumentError" do
        configuration.dd_api_key = nil
        expect { configuration.validate! }.to raise_error(ArgumentError, "DD-API-KEY is required")
      end
    end

    context "when dd_api_key is empty string" do
      it "raises an ArgumentError" do
        configuration.dd_api_key = ""
        expect { configuration.validate! }.to raise_error(ArgumentError, "DD-API-KEY is required")
      end
    end

    context "when site is nil" do
      it "raises an ArgumentError" do
        configuration.dd_api_key = "valid_key"
        configuration.site = nil
        expect { configuration.validate! }.to raise_error(ArgumentError, "Invalid site format")
      end
    end

    context "when site is empty string" do
      it "raises an ArgumentError" do
        configuration.dd_api_key = "valid_key"
        configuration.site = ""
        expect { configuration.validate! }.to raise_error(ArgumentError, "Invalid site format")
      end
    end

    context "when site is not a string" do
      it "raises an ArgumentError" do
        configuration.dd_api_key = "valid_key"
        configuration.site = 123
        expect { configuration.validate! }.to raise_error(ArgumentError, "Invalid site format")
      end
    end

    context "when all attributes are valid" do
      it "does not raise an error" do
        configuration.dd_api_key = "valid_api_key"
        configuration.site = "valid.datadoghq.com"
        expect { configuration.validate! }.not_to raise_error
      end
    end
  end
end 