# HTML Views for Datadog Dashboards with Facets

This gem now provides powerful HTML rendering capabilities using ActionView, allowing you to generate beautiful, interactive HTML views of your Datadog dashboards with facets data.

## Features

- **ActionView Integration**: Uses Rails-like ERB templates for professional HTML generation
- **Multiple View Types**: Cards, Simple List, Table, Stats Summary, and Full Interactive views
- **Responsive Design**: Modern CSS with mobile-friendly layouts
- **Interactive Elements**: Toggle between different view types with JavaScript
- **Statistics Dashboard**: Built-in analytics and metrics display
- **Complete Report Generation**: Generate comprehensive HTML reports with all view types
- **Command Line Tool**: Easy-to-use CLI for generating views and reports

## Installation

Add the required gems to your project:

```ruby
gem 'actionview'
gem 'erubi'
```

## Quick Start

### Basic Usage

```ruby
require 'datadog-pipeline-log'

# Initialize the gem
DatadogPipelineLog.init do |config|
  config.dd_api_key = ENV['DD_API_KEY']
  config.site = 'datadoghq.eu'
end

# Generate a full HTML view
html_content = DatadogPipelineLog.render_html_view(:full, "My Dashboard Report")

# Save to file
DatadogPipelineLog.save_html_view("my_dashboards.html", :full, "My Report")
```

### Available View Types

1. **`:cards`** - Beautiful card layout for each dashboard
2. **`:simple`** - Compact list view for quick scanning
3. **`:table`** - Structured table with sortable columns
4. **`:stats`** - Statistics summary and metrics
5. **`:full`** - Interactive view with all layouts and toggle buttons

## API Reference

### Core Methods

#### `render_html_view(view_type, title = nil)`

Generates HTML content for the specified view type.

```ruby
# Generate cards view
cards_html = DatadogPipelineLog.render_html_view(:cards)

# Generate full view with custom title
full_html = DatadogPipelineLog.render_html_view(:full, "My Custom Report")
```

#### `save_html_view(file_path, view_type, title = nil)`

Saves an HTML view to a file.

```ruby
# Save with auto-generated filename
DatadogPipelineLog.save_html_view(nil, :full)

# Save with custom filename and title
DatadogPipelineLog.save_html_view("my_report.html", :full, "Custom Title")
```

#### `generate_html_report(output_dir, title)`

Generates a complete HTML report with all view types.

```ruby
report_info = DatadogPipelineLog.generate_html_report("my_reports", "My Analysis")
puts "Report generated in: #{report_info[:output_directory]}"
puts "Files created: #{report_info[:files].keys}"
```

### Convenience Methods

```ruby
# Quick access to specific view types
DatadogPipelineLog.render_cards_view
DatadogPipelineLog.render_simple_view
DatadogPipelineLog.render_table_view
DatadogPipelineLog.render_stats_summary
```

## Command Line Usage

### Basic Commands

```bash
# Generate a single view
./bin/generate_html_view --view-type cards --output my_dashboards.html

# Generate a complete report
./bin/generate_html_view --report --output-dir my_report

# Generate with custom title
./bin/generate_html_view --title "My Dashboard Report" --report
```

### Command Line Options

- `-v, --view-type TYPE`: View type (cards, simple, table, stats, full)
- `-o, --output FILE`: Output file path
- `-d, --output-dir DIR`: Output directory for report generation
- `-k, --api-key KEY`: Datadog API key
- `-s, --site SITE`: Datadog site (datadoghq.com, datadoghq.eu)
- `-t, --title TITLE`: Custom title for the HTML report
- `-r, --report`: Generate a complete HTML report with all view types
- `-h, --help`: Show help message

## Template System

The gem uses ERB templates located in `lib/datadog-pipeline-log/templates/`:

- `layout.html.erb` - Main layout with CSS and JavaScript
- `dashboards.html.erb` - Main content template
- `_dashboard_card.html.erb` - Partial for individual dashboard cards

### Customizing Templates

You can customize the appearance by modifying the CSS in the layout template or creating your own templates.

## Examples

### Example 1: Generate and Display a View

```ruby
require 'datadog-pipeline-log'

DatadogPipelineLog.init do |config|
  config.dd_api_key = ENV['DD_API_KEY']
end

# Generate HTML view
html = DatadogPipelineLog.render_html_view(:full, "Production Dashboards")

# Save to file
file_path = DatadogPipelineLog.save_html_view("production_dashboards.html", :full, "Production Dashboards")

puts "HTML view saved to: #{file_path}"
puts "Open this file in your browser to view the dashboards"
```

### Example 2: Generate Complete Report

```ruby
# Generate a complete report with all view types
report_info = DatadogPipelineLog.generate_html_report(
  "quarterly_report_#{Time.now.strftime('%Y%m')}",
  "Q#{Time.now.month / 3 + 1} Dashboard Report"
)

puts "Report generated successfully!"
puts "Main index: #{File.join(report_info[:output_directory], 'index.html')}"
puts "Individual views:"
report_info[:files].each do |name, path|
  puts "  - #{name}: #{path}"
end
```

### Example 3: Custom View Generation

```ruby
# Get dashboards data
dashboards = DatadogPipelineLog.dashboards_with_facets

# Generate specific view types
cards_view = DatadogPipelineLog.render_cards_view
table_view = DatadogPipelineLog.render_table_view
stats_view = DatadogPipelineLog.render_stats_summary

# Save individual views
File.write("cards.html", cards_view)
File.write("table.html", table_view)
File.write("stats.html", stats_view)
```

## Output Structure

### Single View Output

- HTML file with the specified view type
- Self-contained with CSS and JavaScript
- Ready to open in any web browser

### Complete Report Output

```
my_report/
├── index.html              # Main navigation page
├── full_report.html        # Interactive view with all layouts
├── cards_view.html         # Cards layout only
├── simple_view.html        # Simple list layout only
├── table_view.html         # Table layout only
└── stats_summary.html      # Statistics summary only
```

## Styling and Customization

The generated HTML includes:

- Modern, responsive CSS design
- Interactive JavaScript for view switching
- Professional color scheme and typography
- Mobile-friendly responsive layout
- Hover effects and smooth transitions

### Custom CSS

You can modify the CSS in `lib/datadog-pipeline-log/templates/layout.html.erb` to customize the appearance.

## Browser Compatibility

- Modern browsers (Chrome, Firefox, Safari, Edge)
- Mobile browsers (iOS Safari, Chrome Mobile)
- Responsive design that works on all screen sizes

## Troubleshooting

### Common Issues

1. **ActionView not found**: Ensure `actionview` and `erubi` gems are installed
2. **Template errors**: Check that template files exist in the correct location
3. **API errors**: Verify your Datadog API key and permissions

### Debug Mode

Enable debug output by setting environment variables:

```bash
export DEBUG=true
export DD_API_KEY="your-api-key"
```

## Contributing

To contribute to the HTML rendering system:

1. Modify templates in `lib/datadog-pipeline-log/templates/`
2. Update the ActionView renderer in `lib/datadog-pipeline-log/services/action_view_renderer.rb`
3. Add new view types to the main module
4. Update tests and documentation

## License

This project is licensed under the same terms as the main datadog-pipeline-log gem.
