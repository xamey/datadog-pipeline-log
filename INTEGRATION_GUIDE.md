# Integration Guide

## Quick Start

Mount the Datadog Pipeline Log engine in your Rails routes to display dashboards:

```ruby
# config/routes.rb
DatadogDashboardsFacetsDiscovery.mount(self)
```

## Rails Integration

### Basic Mount

```ruby
# config/routes.rb
DatadogDashboardsFacetsDiscovery.mount(self)
```

This creates:

- `GET /datadog` → Dashboard index
- `GET /datadog/dashboards` → Dashboard index

### Custom Path Mount

```ruby
# config/routes.rb
DatadogDashboardsFacetsDiscovery.mount(self, path: '/monitoring')
```

This creates:

- `GET /monitoring` → Dashboard index
- `GET /monitoring/dashboards` → Dashboard index

### Mount with Constraints

```ruby
# config/routes.rb
DatadogDashboardsFacetsDiscovery.mount(self, path: '/admin/datadog', constraints: { subdomain: 'admin' })
```

## What You Get

The mounted engine automatically:

- Executes `DatadogDashboardsFacetsDiscovery.dashboards_with_facets`
- Renders beautiful HTML views with statistics
- Provides interactive card, list, and table views
- Handles all view logic and rendering
- Is completely isolated from your main application

## Customization

Views are located in the engine at `lib/datadog-pipeline-log/views/` and can be customized by:

- Overriding the engine views in your app
- Modifying the CSS styles
- Adding custom JavaScript functionality

## Engine Structure

```
DatadogDashboardsFacetsDiscovery::Engine
├── DashboardsController
├── Views (layouts, dashboards)
└── Routes
```

The engine is completely self-contained and won't interfere with your main application.
