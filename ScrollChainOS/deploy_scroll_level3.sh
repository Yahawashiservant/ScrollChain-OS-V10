#!/bin/bash

echo "💼 LEVEL 3 • Rental Gateway + IP Mint Ritual"

# Step 1: Create rental modules and logs
mkdir -p gateway_rent vault_ip logs rentals metadata_vault

# Step 2: Rental Gateway UI scaffold
cat <<EOF > gateway_rent/scroll_rent_ui.html
<!-- Scroll Rent Gateway UI -->
<html>
  <head><title>ScrollChain Bot Rentals</title></head>
  <body style="font-family:sans-serif;">
    <h2>🌀 Rent a Bot from ScrollChainOS</h2>
    <form id="rentForm">
      <label for="botId">Choose Bot ID:</label>
      <input type="text" id="botId" name="botId"><br><br>
      <label for="duration">Rental Duration (hrs):</label>
      <input type="number" id="duration" name="duration"><br><br>
      <button type="submit">🛒 Rent Now</button>
    </form>
    <p id="statusMessage"></p>
    <script>
      document.getElementById('rentForm').onsubmit = function(e) {
        e.preventDefault();
        const bot = document.getElementById('botId').value;
        const hours = document.getElementById('duration').value;
        document.getElementById('statusMessage').innerText = 
          "🔐 Bot " + bot + " rented for " + hours + " hours.";
      };
    </script>
  </body>
</html>
EOF

# Step 3: IP Mint Ritual Script
cat <<EOF > vault_ip/mint_agent_ip.sh
#!/bin/bash
echo "🧬 Minting ScrollChain Agent IP Metadata..."

echo "agent_id=\$1" > metadata_vault/\$1.cid
echo "creator_uid=keith_whitfield" >> metadata_vault/\$1.cid
echo "origin_timestamp=\$(date)" >> metadata_vault/\$1.cid
echo "trait_stack_order=randomized" >> metadata_vault/\$1.cid
echo "novelty_score=\$((RANDOM % 100))" >> metadata_vault/\$1.cid
echo "rental_lineage=[]" >> metadata_vault/\$1.cid
echo "discovery_threads=[]" >> metadata_vault/\$1.cid

echo "✅ Minted: metadata_vault/\$1.cid"
EOF

# Step 4: Log deployment
echo "LEVEL 3 deployed at $(date)" >> logs/scroll_deploy.log

# Step 5: Permissions
chmod +x vault_ip/mint_agent_ip.sh

echo "✅ ScrollRent UI & Mint Ritual are active. Run mint_agent_ip.sh <bot_id> to mint."
