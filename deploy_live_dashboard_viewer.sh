#!/bin/bash

echo "🧿 ScrollChainOS: Live Dashboard Viewer Ritual Begins"

# 🔧 Create viewer directory
mkdir -p live_dashboard_viewer logs

# 🌐 Generate DAO Viewer HTML
cat <<EOF > live_dashboard_viewer/index.html
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>ScrollChain Live DAO Viewer</title>
  <script src="https://d3js.org/d3.v7.min.js"></script>
  <style>
    body {
      margin: 0;
      background: #0e0e0e;
      font-family: 'Segoe UI', sans-serif;
      color: #f3f3f3;
    }
    header {
      background: linear-gradient(to right, #5112b1, #7f32e8);
      padding: 20px;
      text-align: center;
      color: white;
    }
    section {
      padding: 20px;
    }
    .dashboard-section {
      margin-bottom: 40px;
      border: 1px solid #333;
      padding: 20px;
      border-radius: 10px;
      background: #1d1d1d;
    }
    h2 {
      color: #b896ff;
      margin-bottom: 10px;
    }
    svg {
      background: #000;
      border-radius: 8px;
    }
    .tooltip {
      position: absolute;
      background-color: #222;
      color: white;
      padding: 8px;
      border-radius: 5px;
      pointer-events: none;
      opacity: 0;
      transition: opacity 0.2s ease;
      font-size: 14px;
    }
  </style>
</head>
<body>
  <header>
    <h1>ScrollChain DAO Dashboard Viewer</h1>
    <p>Symbolic cognition rendered in live feedback</p>
  </header>
  <section>
    <div class="dashboard-section" id="voting">
      <h2>🗳️ Voting Metrics</h2>
      <svg width="600" height="300"></svg>
    </div>
    <div class="dashboard-section">
      <h2>📜 Recent Proposals</h2>
      <ul>
        <li>Mint ScrollIP Token — <strong>Pending</strong></li>
        <li>Create AgriSubDAO — <strong>Passed</strong></li>
        <li>Initiate Escrow Chamber — <strong>Rejected</strong></li>
      </ul>
    </div>
    <div class="dashboard-section">
      <h2>📈 Agent Efficiency</h2>
      <p>FinanceAgent — <strong>92.7%</strong></p>
      <p>BiotechBot — <strong>86.3%</strong></p>
      <p>GlyphNarrator — <strong>94.9%</strong></p>
    </div>
  </section>
  <script>
    const data = [
      {proposal: "ScrollIP Token", votes: 42},
      {proposal: "AgriSubDAO", votes: 36},
      {proposal: "Escrow Chamber", votes: 28}
    ];
    const svg = d3.select("svg");
    const margin = {top: 20, right: 30, bottom: 40, left: 40};
    const width = +svg.attr("width") - margin.left - margin.right;
    const height = +svg.attr("height") - margin.top - margin.bottom;
    const g = svg.append("g").attr("transform", \`translate(\${margin.left},\${margin.top})\`);

    const x = d3.scaleBand().domain(data.map(d => d.proposal)).range([0, width]).padding(0.1);
    const y = d3.scaleLinear().domain([0, d3.max(data, d => d.votes)]).nice().range([height, 0]);

    g.append("g").call(d3.axisLeft(y));
    g.append("g").attr("transform", \`translate(0,\${height})\`).call(d3.axisBottom(x));

    g.selectAll(".bar")
      .data(data)
      .enter().append("rect")
      .attr("class", "bar")
      .attr("x", d => x(d.proposal))
      .attr("y", d => y(d.votes))
      .attr("width", x.bandwidth())
      .attr("height", d => height - y(d.votes))
      .attr("fill", "#7f32e8");

    g.selectAll(".label")
      .data(data)
      .enter().append("text")
      .attr("class", "label")
      .attr("x", d => x(d.proposal) + x.bandwidth() / 2)
      .attr("y", d => y(d.votes) - 5)
      .attr("text-anchor", "middle")
      .text(d => d.votes);
  </script>
</body>
</html>
EOF

# 🔐 Permission + Ritual Seal
chmod +x live_dashboard_viewer/index.html
echo "✅ Live dashboard viewer generated at $(date)" >> logs/scroll_deploy.log
