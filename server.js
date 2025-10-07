const express = require('express');
const app = express();
const path = require('path');

app.use(express.static(__dirname));

app.get('/viewer', (req, res) => {
  res.sendFile(path.join(__dirname, 'ScrollChain-Viewer.html'));
});

app.listen(3000, () => {
  console.log('ScrollChain Viewer running at http://localhost:3000/viewer');
});

const express = require("express");
const { exec } = require("child_process");
const fs = require("fs");

const app = express();
app.use(express.text());

// Serve static files
app.use(express.static("public"));

// Status endpoint
app.get("/api/status/verticals", (req, res) => {
  try {
    const data = fs.readFileSync("vertical_status.json", "utf8");
    res.json(JSON.parse(data));
  } catch (err) {
    res.status(500).send("Error reading vertical_status.json");
  }
});

// Publish to NATS (already in your code)
app.post("/api/pub/:subject", (req, res) => {
  // existing NATS publish logic
});

// Run helper .sh
app.post("/api/run/:vertical", (req, res) => {
  const v = req.params.vertical;
  const helper = `./helpers/call_${v}.sh`;
  if (!fs.existsSync(helper)) {
    return res.status(404).send(`Helper not found: ${helper}`);
  }
  exec(`${helper} "hydrated run"`, (err, stdout, stderr) => {
    if (err) return res.status(500).send(stderr);
    res.send(stdout);
  });
});

// Health check
app.get("/health", (req, res) => res.send("OK"));

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`🚀 Cockpit running on port ${PORT}`));
