#!/usr/bin/env ruby
# Example of generating HTML views for dashboards with facets using ActionView

require 'datadog-dashboards-facets-discovery'

# Initialize the gem with your Datadog API key
DatadogDashboardsFacetsDiscovery.init do |config|
  config.dd_api_key = ENV['DD_API_KEY'] || 'your-datadog-api-key-here'
  config.dd_app_key = ENV['DD_APP_KEY'] || 'your-datadog-app-key-here'
  config.site = 'datadoghq.eu'  # or 'datadoghq.eu' for EU
end

puts "🚀 Generating HTML views for Datadog dashboards with facets using ActionView..."

# Get the dashboards data
dashboards = DatadogDashboardsFacetsDiscovery.dashboards_with_facets
puts "📊 Found #{dashboards.length} dashboards with facets"

# Generate different types of HTML views
puts "\n🎨 Generating different view types..."

# 1. Cards view
cards_html = DatadogDashboardsFacetsDiscovery.render_cards_view
puts "✅ Cards view generated (#{cards_html.length} characters)"

# 2. Simple list view
simple_html = DatadogDashboardsFacetsDiscovery.render_simple_view
puts "✅ Simple list view generated (#{simple_html.length} characters)"

# 3. Table view
table_html = DatadogDashboardsFacetsDiscovery.render_table_view
puts "✅ Table view generated (#{table_html.length} characters)"

# 4. Stats summary
stats_html = DatadogDashboardsFacetsDiscovery.render_stats_summary
puts "✅ Stats summary generated (#{stats_html.length} characters)"

# 5. Full interactive view with all three views and toggle buttons
full_html = DatadogDashboardsFacetsDiscovery.render_html_view(:full, "My Datadog Dashboards Report")
puts "✅ Full interactive view generated (#{full_html.length} characters)"

# Save individual views to files
puts "\n💾 Saving individual HTML views..."
DatadogDashboardsFacetsDiscovery.save_html_view("cards_view.html", :cards)
DatadogDashboardsFacetsDiscovery.save_html_view("simple_view.html", :simple)
DatadogDashboardsFacetsDiscovery.save_html_view("table_view.html", :table)
DatadogDashboardsFacetsDiscovery.save_html_view("stats_summary.html", :stats)
DatadogDashboardsFacetsDiscovery.save_html_view("full_report.html", :full, "Complete Dashboard Report")

# Generate a complete HTML report with all views
puts "\n📁 Generating complete HTML report..."
report_info = DatadogDashboardsFacetsDiscovery.generate_html_report("my_dashboard_report", "My Datadog Dashboard Analysis")
puts "✅ Complete report generated in directory: #{report_info[:output_directory]}"
puts "📄 Generated files:"
report_info[:files].each do |name, path|
  puts "   - #{name}: #{path}"
end

# Display some sample data
puts "\n📋 Sample dashboard data:"
dashboards.first(3).each do |dashboard|
  puts "  Dashboard: #{dashboard.dashboard_id}"
  puts "    Facets: #{dashboard.facets.join(', ')}"
  puts
end

puts "🎉 HTML generation complete using ActionView!"
puts "💡 The ActionView-based system provides:"
puts "   - Professional ERB templates"
puts "   - Rails-like rendering capabilities"
puts "   - Better separation of concerns"
puts "   - More maintainable template code"
puts "   - Enhanced HTML helpers and utilities"
puts "   - Multiple view types (cards, simple, table, stats, full)"
puts "   - Complete report generation with index files"
puts "\n🌐 Open the generated HTML files in your browser to view the dashboards." 