# frozen_string_literal: true

module DatadogDashboardsFacetsDiscovery::DatadogClient
  class Configuration
    attr_accessor :dd_api_key, :dd_app_key, :site

    def initialize
      @dd_api_key = nil
      @dd_app_key = nil
      @site = "datadoghq.com"
    end

    def validate!
      raise ArgumentError, "DD-API-KEY is required" if dd_api_key.nil? || dd_api_key.empty?
      raise ArgumentError, "DD-APP-KEY is required" if dd_app_key.nil? || dd_app_key.empty?
      raise ArgumentError, "Invalid site format" unless site.is_a?(String) && !site.empty?
    end
  end
end 