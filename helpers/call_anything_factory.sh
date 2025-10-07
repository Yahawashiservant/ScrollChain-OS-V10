
#!/bin/bash
# Call the Anything Factory via NATS to build apps from natural language

NATS_URL="${NATS_URL:-nats://demo.nats.io:4222}"
QUERY="${1:-Build a simple web app called hello-mesh}"

# Use factory-anything.js to process the request
node -e "
const {connect,StringCodec} = require('nats');
const sc = StringCodec();

(async()=>{
  try {
    const nc = await connect({servers: '${NATS_URL}'});
    console.log('[factory.caller] Sending request to factory.anything...');
    
    const msg = await nc.request('factory.anything', 
      sc.encode(JSON.stringify({query: '${QUERY}'})), 
      {timeout: 180000}
    );
    
    const result = JSON.parse(sc.decode(msg.data));
    console.log('\\n[factory.caller] Result:');
    console.log(JSON.stringify(result, null, 2));
    
    if (result.ok && result.deploy) {
      console.log('\\n✅ App deployed successfully!');
      console.log('📍 URL:', result.deploy.url);
      console.log('📂 Directory:', result.dir);
    }
    
    await nc.drain();
  } catch(e) {
    console.error('[factory.caller] Error:', e.message);
    process.exit(1);
  }
})();
"
