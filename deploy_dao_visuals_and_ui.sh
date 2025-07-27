#!/bin/bash
echo "🎨 DAO Visual Binder activated..."

# Route CID overlays into dashboards
cp visuals/cid_pulse_map_11410.svg dao_dashboards/dashboard_overlay.svg

# Fuse dashboard into DAO UI layer
cp dao_dashboards/dashboard_overlay.svg dao_visuals/dashboard_ui_11410.svg

echo "✅ DAO visual UI layer bound and exported."
#!/bin/bash
echo "🎨 Deploying DAO Visuals and UI..."

# Create DAO dashboard HTML
mkdir -p dao_dashboards
cat > dao_dashboards/dao_registry.html << 'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ScrollChain DAO Registry</title>
    <style>
        body {
            background: linear-gradient(135deg, #0a0a0a 0%, #1a1a2e 50%, #16213e 100%);
            color: #ffffff;
            font-family: 'Inter', sans-serif;
            margin: 0;
            padding: 2rem;
        }
        .dao-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin-top: 2rem;
        }
        .dao-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(168, 85, 247, 0.2);
            border-radius: 16px;
            padding: 2rem;
            transition: all 0.3s ease;
        }
        .dao-card:hover {
            transform: translateY(-5px);
            border-color: rgba(168, 85, 247, 0.5);
            box-shadow: 0 15px 35px rgba(168, 85, 247, 0.3);
        }
        .dao-title {
            color: #a855f7;
            font-size: 1.5rem;
            margin-bottom: 1rem;
        }
        .dao-cid {
            font-family: 'Courier New', monospace;
            color: #22c55e;
            font-size: 0.9rem;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
    <h1>🏛️ ScrollChain DAO Registry</h1>
    <div id="dao-grid" class="dao-grid">
        <!-- DAOs will be populated here -->
    </div>
    
    <script>
        async function loadDAOs() {
            // This would fetch from the backend in a real implementation
            const sampleDAOs = [
                { name: "Legal DAO", cid: "dao_legal_20250127", type: "legal", status: "Active" },
                { name: "Asset DAO", cid: "dao_asset_20250127", type: "asset_management", status: "Active" },
                { name: "Governance DAO", cid: "dao_governance_20250127", type: "governance", status: "Pending" }
            ];
            
            const grid = document.getElementById('dao-grid');
            grid.innerHTML = sampleDAOs.map(dao => `
                <div class="dao-card">
                    <div class="dao-title">${dao.name}</div>
                    <div class="dao-cid">CID: ${dao.cid}</div>
                    <div>Type: ${dao.type}</div>
                    <div>Status: <span style="color: ${dao.status === 'Active' ? '#22c55e' : '#f59e0b'}">${dao.status}</span></div>
                </div>
            `).join('');
        }
        
        loadDAOs();
        setInterval(loadDAOs, 30000); // Refresh every 30 seconds
    </script>
</body>
</html>
EOF

echo "✅ DAO Visuals and UI deployed"
