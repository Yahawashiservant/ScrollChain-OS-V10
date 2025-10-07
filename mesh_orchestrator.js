
const { spawn } = require('child_process');
const path = require('path');

class MeshOrchestrator {
  constructor() {
    this.services = new Map();
    this.logPrefix = '[MESH]';
  }

  log(msg) {
    console.log(`${this.logPrefix} ${msg}`);
  }

  async startService(name, command, args = [], options = {}) {
    if (this.services.has(name)) {
      this.log(`Service ${name} already running`);
      return;
    }

    this.log(`Starting ${name}...`);
    const proc = spawn(command, args, {
      cwd: options.cwd || process.cwd(),
      env: { ...process.env, ...options.env },
      stdio: options.silent ? 'ignore' : 'inherit'
    });

    proc.on('error', (err) => {
      this.log(`Service ${name} error: ${err.message}`);
    });

    proc.on('exit', (code) => {
      this.log(`Service ${name} exited with code ${code}`);
      this.services.delete(name);
    });

    this.services.set(name, proc);
    return proc;
  }

  stopService(name) {
    const proc = this.services.get(name);
    if (proc) {
      this.log(`Stopping ${name}...`);
      proc.kill();
      this.services.delete(name);
    }
  }

  async startMesh() {
    this.log('🌐 Initializing ScrollChain Mesh...');

    // Start core services in sequence
    await this.startService('agent-check', 'bash', ['check_agent_activity.sh']);
    
    // Wait a moment for agent check
    await new Promise(resolve => setTimeout(resolve, 2000));
    
    // Start the main cockpit server
    await this.startService('cockpit', 'node', ['src/server.js'], {
      env: {
        PORT: '3000',
        NATS_URL: process.env.NATS_URL || 'nats://demo.nats.io:4222',
        OLLAMA_URL: process.env.OLLAMA_URL || 'http://127.0.0.1:11434',
        OLLAMA_MODEL: process.env.OLLAMA_MODEL || 'llama3.1'
      }
    });

    // Start tokenizer service (listens for dao.mint, dao.redeem, dao.balance)
    await this.startService('tokenizer', 'bash', ['ScrollChainOS/tokenization/init_tokenizer.sh'], {
      silent: true
    });

    // Start Anything Factory agents
    await this.startService('factory-plan', 'node', ['agents/factory-plan.js']);
    await this.startService('factory-scaffold', 'node', ['agents/factory-scaffold.js']);
    await this.startService('factory-anything', 'node', ['agents/factory-anything.js']);

    this.log('✅ Mesh services started');
  }

  stopMesh() {
    this.log('🛑 Stopping mesh services...');
    for (const [name] of this.services) {
      this.stopService(name);
    }
  }

  status() {
    this.log('📊 Mesh Status:');
    for (const [name, proc] of this.services) {
      this.log(`  ✓ ${name} (PID: ${proc.pid})`);
    }
    if (this.services.size === 0) {
      this.log('  No services running');
    }
  }
}

// CLI interface
if (require.main === module) {
  const mesh = new MeshOrchestrator();
  const cmd = process.argv[2] || 'start';

  switch (cmd) {
    case 'start':
      mesh.startMesh();
      break;
    case 'stop':
      mesh.stopMesh();
      process.exit(0);
      break;
    case 'status':
      mesh.status();
      process.exit(0);
      break;
    default:
      console.log('Usage: node mesh_orchestrator.js [start|stop|status]');
      process.exit(1);
  }

  // Handle graceful shutdown
  process.on('SIGINT', () => {
    mesh.stopMesh();
    process.exit(0);
  });
}

module.exports = MeshOrchestrator;
