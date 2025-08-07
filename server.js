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

