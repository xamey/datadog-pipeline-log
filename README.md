# DatadogPipelineLog

A Ruby gem for interacting with Datadog Pipeline Logs API. This gem provides a simple interface for working with Datadog APIs, requiring DD-API-KEY for authentication.

## Features

- Simple initialization with `DatadogPipelineLog.init`
- Built on top of the official Datadog API client
- Configurable site (datadoghq.com or datadoghq.eu)
- Configurable timeout and logging
- Easy-to-use client interface

## Installation

TODO: Replace `UPDATE_WITH_YOUR_GEM_NAME_IMMEDIATELY_AFTER_RELEASE_TO_RUBYGEMS_ORG` with your gem name right after releasing it to RubyGems.org. Please do not do it earlier due to security reasons. Alternatively, replace this section with instructions to install your gem from git if you don't plan to release to RubyGems.org.

Install the gem and add to the application's Gemfile by executing:

```bash
bundle add UPDATE_WITH_YOUR_GEM_NAME_IMMEDIATELY_AFTER_RELEASE_TO_RUBYGEMS_ORG
```

If bundler is not being used to manage dependencies, install the gem by executing:

```bash
gem install UPDATE_WITH_YOUR_GEM_NAME_IMMEDIATELY_AFTER_RELEASE_TO_RUBYGEMS_ORG
```

## Usage

### Basic Setup

First, initialize the gem with your Datadog API key:

```ruby
DatadogPipelineLog.init do |config|
  config.dd_api_key = "your-datadog-api-key-here"
end
```

### Configuration Options

You can also configure additional options:

```ruby
DatadogPipelineLog.init do |config|
  config.dd_api_key = ENV['DD_API_KEY']
  config.site = 'datadoghq.eu'  # For EU region
  config.timeout = 60
  config.logger = Rails.logger  # Optional logging
end
```

### Using the Client

After initialization, you can access the client:

```ruby
client = DatadogPipelineLog.client
api_client = client.api_client

# Now you can use all Datadog API client methods
# For example:
# api_client.logs_api.get_logs(...)
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

### Running Tests

The project uses RSpec for testing. To run the test suite:

```bash
# Run all tests
bundle exec rspec

# Run tests with documentation format
bundle exec rspec --format documentation

# Run a specific test file
bundle exec rspec spec/datadog-pipeline-log/configuration_spec.rb

# Run tests with coverage (if SimpleCov is added)
COVERAGE=true bundle exec rspec
```

### Test Structure

- `spec/datadog-pipeline-log_spec.rb` - Main module tests
- `spec/datadog-pipeline-log/configuration_spec.rb` - Configuration class tests
- `spec/datadog-pipeline-log/client_spec.rb` - Client class tests
- `spec/datadog-pipeline-log/version_spec.rb` - Version constant tests
- `spec/integration_spec.rb` - Integration workflow tests

The tests include comprehensive coverage of:

- Configuration validation
- Client initialization
- Error handling
- Module-level functionality
- Integration scenarios

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/datadog-pipeline-log. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/[USERNAME]/datadog-pipeline-log/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the Datadog::Pipeline::Log project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/[USERNAME]/datadog-pipeline-log/blob/main/CODE_OF_CONDUCT.md).
