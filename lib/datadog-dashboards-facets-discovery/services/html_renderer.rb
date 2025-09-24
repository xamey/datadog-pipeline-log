module DatadogDashboardsFacetsDiscovery::Services
  class HtmlRenderer
    def initialize
      @template = default_template
    end

    def render_dashboards_with_facets(dashboards)
      dashboards_html = dashboards.map do |dashboard|
        render_dashboard(dashboard)
      end.join("\n")

      @template.gsub('{{DASHBOARDS}}', dashboards_html)
    end

    def render_dashboard(dashboard)
      facets_html = dashboard.facets.map do |facet|
        "<li class='facet-item'>#{escape_html(facet)}</li>"
      end.join("\n")

      <<~HTML
        <div class='dashboard-card'>
          <div class='dashboard-header'>
            <h3 class='dashboard-id'>Dashboard: #{escape_html(dashboard.dashboard_id)}</h3>
          </div>
          <div class='dashboard-content'>
            <h4>Facets:</h4>
            <ul class='facets-list'>
              #{facets_html}
            </ul>
          </div>
        </div>
      HTML
    end

    def render_simple_list(dashboards)
      dashboards.map do |dashboard|
        <<~HTML
          <div class='simple-item'>
            <strong>#{escape_html(dashboard.dashboard_id)}</strong>
            <span class='facets-count'>(#{dashboard.facets.length} facets)</span>
            <ul class='inline-facets'>
              #{dashboard.facets.map { |f| "<li>#{escape_html(f)}</li>" }.join(' ')}
            </ul>
          </div>
        HTML
      end.join("\n")
    end

    def render_table(dashboards)
      headers = <<~HTML
        <thead>
          <tr>
            <th>Dashboard ID</th>
            <th>Facets Count</th>
            <th>Facets</th>
          </tr>
        </thead>
      HTML

      rows = dashboards.map do |dashboard|
        facets_text = dashboard.facets.join(', ')
        <<~HTML
          <tr>
            <td class='dashboard-id'>#{escape_html(dashboard.dashboard_id)}</td>
            <td class='facets-count'>#{dashboard.facets.length}</td>
            <td class='facets-text'>#{escape_html(facets_text)}</td>
          </tr>
        HTML
      end.join("\n")

      <<~HTML
        <table class='dashboards-table'>
          #{headers}
          <tbody>
            #{rows}
          </tbody>
        </table>
      HTML
    end

    private

    def default_template
      <<~HTML
        <!DOCTYPE html>
        <html lang="en">
        <head>
          <meta charset="UTF-8">
          <meta name="viewport" content="width=device-width, initial-scale=1.0">
          <title>Datadog Dashboards with Facets</title>
          <style>
            body {
              font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
              line-height: 1.6;
              margin: 0;
              padding: 20px;
              background-color: #f5f5f5;
            }
            .container {
              max-width: 1200px;
              margin: 0 auto;
              background: white;
              padding: 30px;
              border-radius: 8px;
              box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }
            h1 {
              color: #2c3e50;
              text-align: center;
              margin-bottom: 30px;
              border-bottom: 3px solid #3498db;
              padding-bottom: 10px;
            }
            .dashboard-card {
              background: white;
              border: 1px solid #e1e8ed;
              border-radius: 8px;
              margin-bottom: 20px;
              box-shadow: 0 2px 4px rgba(0,0,0,0.05);
              overflow: hidden;
            }
            .dashboard-header {
              background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
              color: white;
              padding: 15px 20px;
            }
            .dashboard-id {
              margin: 0;
              font-size: 1.2em;
              font-weight: 600;
            }
            .dashboard-content {
              padding: 20px;
            }
            .facets-list {
              list-style: none;
              padding: 0;
              margin: 10px 0 0 0;
            }
            .facet-item {
              background: #f8f9fa;
              padding: 8px 12px;
              margin: 5px 0;
              border-radius: 4px;
              border-left: 3px solid #3498db;
              font-family: 'Monaco', 'Menlo', monospace;
              font-size: 0.9em;
            }
            .simple-item {
              background: white;
              padding: 15px;
              margin: 10px 0;
              border-radius: 6px;
              border: 1px solid #e1e8ed;
              box-shadow: 0 1px 3px rgba(0,0,0,0.05);
            }
            .facets-count {
              color: #7f8c8d;
              font-size: 0.9em;
              margin-left: 10px;
            }
            .inline-facets {
              list-style: none;
              padding: 0;
              margin: 10px 0 0 0;
              display: flex;
              flex-wrap: wrap;
              gap: 5px;
            }
            .inline-facets li {
              background: #e8f4fd;
              padding: 4px 8px;
              border-radius: 12px;
              font-size: 0.8em;
              color: #2980b9;
              border: 1px solid #b3d9f2;
            }
            .dashboards-table {
              width: 100%;
              border-collapse: collapse;
              margin-top: 20px;
              background: white;
              border-radius: 8px;
              overflow: hidden;
              box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }
            .dashboards-table th {
              background: #34495e;
              color: white;
              padding: 15px;
              text-align: left;
              font-weight: 600;
            }
            .dashboards-table td {
              padding: 12px 15px;
              border-bottom: 1px solid #ecf0f1;
            }
            .dashboards-table tr:hover {
              background-color: #f8f9fa;
            }
            .dashboard-id {
              font-family: 'Monaco', 'Menlo', monospace;
              font-weight: 600;
              color: #2c3e50;
            }
            .facets-count {
              text-align: center;
              font-weight: 600;
              color: #e74c3c;
            }
            .facets-text {
              font-family: 'Monaco', 'Menlo', monospace;
              font-size: 0.9em;
              color: #7f8c8d;
            }
            .view-toggle {
              text-align: center;
              margin-bottom: 30px;
            }
            .view-toggle button {
              background: #3498db;
              color: white;
              border: none;
              padding: 10px 20px;
              margin: 0 5px;
              border-radius: 5px;
              cursor: pointer;
              font-size: 14px;
              transition: background-color 0.3s;
            }
            .view-toggle button:hover {
              background: #2980b9;
            }
            .view-toggle button.active {
              background: #27ae60;
            }
            .view-section {
              display: none;
            }
            .view-section.active {
              display: block;
            }
          </style>
        </head>
        <body>
          <div class="container">
            <h1>📊 Datadog Dashboards with Facets</h1>
            
            <div class="view-toggle">
              <button onclick="showView('cards')" class="active">Card View</button>
              <button onclick="showView('simple')">Simple List</button>
              <button onclick="showView('table')">Table View</button>
            </div>

            <div id="cards-view" class="view-section active">
              {{DASHBOARDS}}
            </div>

            <div id="simple-view" class="view-section">
              {{SIMPLE_LIST}}
            </div>

            <div id="table-view" class="view-section">
              {{TABLE_VIEW}}
            </div>
          </div>

          <script>
            function showView(viewName) {
              // Hide all views
              document.querySelectorAll('.view-section').forEach(section => {
                section.classList.remove('active');
              });
              
              // Remove active class from all buttons
              document.querySelectorAll('.view-toggle button').forEach(button => {
                button.classList.remove('active');
              });
              
              // Show selected view
              document.getElementById(viewName + '-view').classList.add('active');
              
              // Add active class to clicked button
              event.target.classList.add('active');
            }
          </script>
        </body>
        </html>
      HTML
    end

    def escape_html(text)
      text.to_s
        .gsub('&', '&amp;')
        .gsub('<', '&lt;')
        .gsub('>', '&gt;')
        .gsub('"', '&quot;')
        .gsub("'", '&#39;')
    end
  end
end 