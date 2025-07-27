#!/bin/bash
echo "📊 Rendering D3.js DAO Visualization"
cat <<EOM > dao_visuals/dao_dashboard.html
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>ScrollChain DAO Dashboard</title>
  <script src="https://d3js.org/d3.v7.min.js"></script>
  <style>
    body { font-family: sans-serif; }
    .bar { fill: steelblue; }
    .label { font-size: 12px; }
  </style>
</head>
<body>
  <h2>DAO Voting Results</h2>
  <svg width="600" height="300"></svg>
  <script>
    const data = [
      {proposal: "Mint IP", votes: 42},
      {proposal: "Create SubDAO", votes: 36},
      {proposal: "Escrow Activation", votes: 28}
    ];
    const svg = d3.select("svg");
    const margin = {top: 20, right: 30, bottom: 40, left: 40};
    const width = +svg.attr("width") - margin.left - margin.right;
    const height = +svg.attr("height") - margin.top - margin.bottom;
    const g = svg.append("g").attr("transform", `translate(${margin.left},${margin.top})`);

    const x = d3.scaleBand().domain(data.map(d => d.proposal)).range([0, width]).padding(0.1);
    const y = d3.scaleLinear().domain([0, d3.max(data, d => d.votes)]).nice().range([height, 0]);

    g.append("g").call(d3.axisLeft(y));
    g.append("g").attr("transform", `translate(0,${height})`).call(d3.axisBottom(x));

    g.selectAll(".bar")
      .data(data)
      .enter().append("rect")
      .attr("class", "bar")
      .attr("x", d => x(d.proposal))
      .attr("y", d => y(d.votes))
      .attr("width", x.bandwidth())
      .attr("height", d => height - y(d.votes));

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
EOM
echo "✅ D3.js dashboard created"
