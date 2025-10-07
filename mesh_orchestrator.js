// mesh_orchestrator.js
// Self-discovering orchestrator for ScrollChain OS
// Auto-spawns every *-agent.js in agents/

const { spawn } = require('child_process');
const fs = require('fs');
const path = require('path');

const agentsDir = path.join(__dirname, 'agents');
const logsDir = path.join(__dirname, 'logs');
if (!fs.existsSync(logsDir)) fs.mkdirSync(logsDir);

let processes = {};

function startAgent(file) {
  const agentName = path.basename(file, '.js');
  const logFile = fs.createWriteStream(path.join(logsDir, `${agentName}.log`), { flags: 'a' });

  console.log(`🚀 Starting agent: ${agentName}`);
  const proc = spawn('node', [path.join(agentsDir, file)], {
    env: { ...process.env, VERTICAL: agentName.replace('-agent', '') },
    stdio: ['ignore', 'pipe', 'pipe']
  });

  proc.stdout.pipe(logFile);
  proc.stderr.pipe(logFile);

  proc.on('exit', code => {
    console.log(`⚠️ Agent ${agentName} exited with code ${code}`);
    // Auto-restart
    setTimeout(() => startAgent(file), 3000);
  });

  processes[agentName] = proc;
}

function startAll() {
  const files = fs.readdirSync(agentsDir).filter(f => f.endsWith('-agent.js'));
  files.forEach(startAgent);
}

function stopAll() {
  Object.values(processes).forEach(proc => proc.kill());
  processes = {};
}

const cmd = process.argv[2] || 'start';

switch (cmd) {
  case 'start':
    startAll();
    break;
  case 'stop':
    stopAll();
    break;
  case 'restart':
    stopAll();
    setTimeout(startAll, 1000);
    break;
  default:
    console.log('Usage: node mesh_orchestrator.js [start|stop|restart]');
}

