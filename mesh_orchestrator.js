// mesh_orchestrator.js
// ScrollChain Orchestrator with status file output

const { spawn } = require("child_process");
const fs = require("fs");

const agents = fs.readdirSync("./agents").filter(f => f.endsWith(".js"));
const statusFile = "orchestrator_status.json";
let status = [];

function writeStatus() {
  fs.writeFileSync(statusFile, JSON.stringify(status, null, 2));
}

function startAgent(file) {
  const name = file.replace(/-agent\.js$/, "").replace(/\.js$/, "");
  const proc = spawn("node", [`agents/${file}`], {
    env: { ...process.env, VERTICAL: name },
    stdio: "inherit"
  });
  const entry = {
    agent: name,
    file,
    pid: proc.pid,
    active: true,
    subject: `mesh.agent.${name}.query`
  };
  status.push(entry);
  writeStatus();

  proc.on("exit", () => {
    entry.active = false;
    writeStatus();
  });
}

console.log("🚀 Orchestrator starting agents...");
agents.forEach(startAgent);
