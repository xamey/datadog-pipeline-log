# frozen_string_literal: true

require_relative "lib/datadog-dashboards-facets-discovery/version"

Gem::Specification.new do |spec|
  spec.name = "datadog-dashboards-facets-discovery"
  spec.version = DatadogDashboardsFacetsDiscovery::VERSION
  spec.authors = ["xamey"]
  spec.email = ["ecallemax@gmail.com"]

  spec.summary = "A Ruby gem for discovering facets in Datadog Dashboards"
  spec.description = "A Ruby gem that provides a simple interface for discovering facets in Datadog Dashboards, requiring DD-API-KEY for authentication."
  spec.homepage = "https://github.com/xamey/datadog-dashboards-facets-discovery"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  spec.files = Dir.glob("{lib,bin}/**/*") + %w[
    README.md
    CHANGELOG.md
    LICENSE.txt
    CODE_OF_CONDUCT.md
    HTML_VIEWS_README.md
    INTEGRATION_GUIDE.md
    TEST_SUMMARY.md
  ]
  
  spec.bindir = "bin"
  spec.executables = Dir.glob("bin/*").map { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Dependencies
  spec.add_dependency "datadog_api_client", "~> 2.0"
  spec.add_dependency "actionview", "~> 7.0"
  spec.add_dependency "erubi", "~> 1.0"
  
  # Development dependencies
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "rubocop", "~> 1.21"
  spec.add_development_dependency "irb"
end
