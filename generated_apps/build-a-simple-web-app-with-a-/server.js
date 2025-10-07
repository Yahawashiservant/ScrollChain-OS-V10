const express = require('express');
const path = require('path');
const app = express();
const PORT = 5173;

app.use(express.static(__dirname));

app.listen(PORT, '0.0.0.0', () => {
  console.log(`build-a-simple-web-app-with-a- at http://0.0.0.0:${PORT}`);
});
