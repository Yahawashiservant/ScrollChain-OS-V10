const express = require('express');
const cors = require('cors');
const WebSocket = require('ws');

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({ status: 'ok', service: 'scrollchain-cockpit', timestamp: new Date().toISOString() });
});

// Cockpit status endpoint
app.get('/api/cockpit/status', (req, res) => {
  res.json({
    cockpit: 'active',
    nodes: [],
    connections: 0,
    uptime: process.uptime()
  });
});

// LLM routes placeholder
app.post('/api/llm/query', (req, res) => {
  const { query } = req.body;
  res.json({
    status: 'received',
    query,
    response: 'LLM endpoint active - integration pending'
  });
});

// Start HTTP server
const server = app.listen(PORT, '0.0.0.0', () => {
  console.log(`🚀 ScrollChain Cockpit running on port ${PORT}`);
  console.log(`🔗 Health check: http://localhost:${PORT}/health`);
});

// WebSocket server
const wss = new WebSocket.Server({ server });

wss.on('connection', (ws) => {
  console.log('🔌 New WebSocket connection');
  
  ws.on('message', (message) => {
    console.log('📨 Received:', message.toString());
    ws.send(JSON.stringify({ echo: message.toString(), timestamp: Date.now() }));
  });
  
  ws.on('close', () => {
    console.log('🔌 WebSocket connection closed');
  });
});

console.log('📡 WebSocket server ready');
