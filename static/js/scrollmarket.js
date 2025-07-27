class ScrollMarket {
    constructor() {
        this.selectedRole = null;
        this.currentSection = 'dashboard';
        this.agents = [];
        this.traits = [];
        this.proposals = [];
        this.glyphPulse = [];
        this.vaultEntries = [];
        this.charts = {};
        this.init();
    }

    init() {
        this.setupNavigation();
        this.loadInitialData();
        this.setupRoleSelection();
        this.startRealTimeUpdates();
        this.initializeCharts();
    }

    setupNavigation() {
        const navItems = document.querySelectorAll('.nav-item');
        navItems.forEach(item => {
            item.addEventListener('click', () => {
                const section = item.dataset.section;
                this.switchSection(section);

                navItems.forEach(nav => nav.classList.remove('active'));
                item.classList.add('active');
            });
        });
    }

    switchSection(section) {
        document.querySelectorAll('.market-section').forEach(sec => {
            sec.classList.remove('active');
        });

        document.getElementById(section).classList.add('active');
        this.currentSection = section;
        this.loadSectionData(section);
    }

    async loadInitialData() {
        try {
            await Promise.all([
                this.loadAgents(),
                this.loadTraits(),
                this.loadProposals(),
                this.loadVaultData(),
                this.loadDashboardData()
            ]);
        } catch (error) {
            console.error('Error loading initial data:', error);
        }
    }

    async loadAgents() {
        try {
            const response = await fetch('/api/agents/marketplace');
            const data = await response.json();
            this.agents = data.active_agents;
            this.renderAgents();
        } catch (error) {
            console.error('Error loading agents:', error);
        }
    }

    renderAgents() {
        const container = document.getElementById('agents-marketplace');
        if (!container) return;

        container.innerHTML = this.agents.map(agent => `
            <div class="agent-card" data-agent-id="${agent.id}">
                <div class="agent-header">
                    <h4>${agent.name}</h4>
                    <span class="agent-revenue">${agent.revenue}</span>
                </div>
                <div class="agent-traits">
                    ${agent.traits.map(trait => `<span class="trait-tag">${trait}</span>`).join('')}
                </div>
                <div class="agent-details">
                    <div class="agent-fee">Fee: ${agent.fee}</div>
                    <button class="btn-primary" onclick="scrollMarket.rentAgent('${agent.id}')">
                        <i class="fas fa-handshake"></i> Rent Agent
                    </button>
                </div>
            </div>
        `).join('');
    }

    async loadTraits() {
        try {
            const response = await fetch('/api/traits/tokens');
            const data = await response.json();
            this.traits = data.traits || [];
            this.renderTraits();
        } catch (error) {
            console.error('Error loading traits:', error);
            this.traits = this.generateMockTraits();
            this.renderTraits();
        }
    }

    generateMockTraits() {
        return [
            { id: 'trait1', name: 'Cognitive Enhancer', type: 'cognitive', weight: 8.5, price: '0.7 ETH', cid: 'cid_cognitive_123' },
            { id: 'trait2', name: 'Emotional Resonator', type: 'emotional', weight: 7.2, price: '0.5 ETH', cid: 'cid_emotional_456' },
            { id: 'trait3', name: 'Symbolic Mapper', type: 'symbolic', weight: 9.1, price: '1.2 ETH', cid: 'cid_symbolic_789' },
            { id: 'trait4', name: 'Ancestral Link', type: 'ancestral', weight: 6.8, price: '0.4 ETH', cid: 'cid_ancestral_101' }
        ];
    }

    renderTraits() {
        const container = document.getElementById('token-grid');
        if (!container) return;

        container.innerHTML = this.traits.map(trait => `
            <div class="token" data-trait-id="${trait.id}">
                <h4>${trait.name}</h4>
                <div class="trait-type">${trait.type}</div>
                <div class="trait-weight">Weight: ${trait.weight}</div>
                <div class="trait-price">${trait.price}</div>
                <div class="trait-cid">CID: ${trait.cid}</div>
                <button class="btn-primary" onclick="scrollMarket.buyTrait('${trait.id}')">
                    <i class="fas fa-shopping-cart"></i> Buy
                </button>
            </div>
        `).join('');
    }

    async loadProposals() {
        try {
            const response = await fetch('/api/dao/metrics');
            const data = await response.json();
            this.proposals = data.recent_proposals;
            this.renderProposals();
        } catch (error) {
            console.error('Error loading proposals:', error);
        }
    }

    renderProposals() {
        const container = document.getElementById('proposals-list');
        if (!container) return;

        container.innerHTML = this.proposals.map(proposal => `
            <div class="proposal-card">
                <div class="proposal-header">
                    <h4>${proposal.title}</h4>
                    <span class="proposal-status ${proposal.status}">${proposal.status}</span>
                </div>
                <div class="proposal-votes">
                    <span>${proposal.votes} votes</span>
                    <div class="vote-bar">
                        <div class="vote-progress" style="width: ${(proposal.votes / 50) * 100}%"></div>
                    </div>
                </div>
                <button class="btn-primary" onclick="scrollMarket.vote(${proposal.id}, 'for')">
                    <i class="fas fa-thumbs-up"></i> Vote For
                </button>
            </div>
        `).join('');
    }

    setupRoleSelection() {
        const roleCards = document.querySelectorAll('.role-card');
        const mintBtn = document.getElementById('mint-btn');

        roleCards.forEach(card => {
            card.addEventListener('click', () => {
                roleCards.forEach(c => c.classList.remove('selected'));
                card.classList.add('selected');

                this.selectedRole = card.dataset.role;
                mintBtn.disabled = false;

                this.updateMintPreview();
            });
        });
    }

    updateMintPreview() {
        const preview = document.getElementById('mint-preview');
        if (!preview || !this.selectedRole) return;

        const timestamp = new Date().toISOString();
        const cid = `cid_${this.selectedRole}_agent_${timestamp.replace(/[-:.]/g, '')}`;
        const decayWeight = this.calculateDecayWeight();

        preview.innerHTML = `
            <div class="preview-content">
                <h4>Preview: ${this.selectedRole.charAt(0).toUpperCase() + this.selectedRole.slice(1)} Agent</h4>
                <p>CID: ${cid}</p>
                <p>Decay Weight: ${decayWeight} ETH</p>
                <p>Estimated Gas: 0.02 ETH</p>
            </div>
        `;
    }

    calculateDecayWeight() {
        const base = { seer: 0.8, mapper: 0.6, rescriber: 0.4 };
        const decay = Math.random() * 0.2 - 0.1; // ±0.1 variation
        return (base[this.selectedRole] + decay).toFixed(2);
    }

    async mintScrollAgent() {
        if (!this.selectedRole) {
            alert('Please select an agent role first');
            return;
        }

        const timestamp = new Date().toISOString();
        const cid = `cid_${this.selectedRole}_agent_${timestamp.replace(/[-:.]/g, '')}`;
        const decayWeight = this.calculateDecayWeight();

        try {
            const response = await fetch('/api/mint/agent', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    role: this.selectedRole,
                    cid: cid,
                    decay_weight: decayWeight,
                    timestamp: timestamp
                })
            });

            const result = await response.json();

            if (result.status === 'success') {
                // Add to glyph pulse data
                this.glyphPulse.push({ 
                    cid, 
                    role: this.selectedRole, 
                    timestamp, 
                    decayWeight: parseFloat(decayWeight),
                    status: 'active'
                });

                // Add to vault entries
                this.vaultEntries.push({
                    role: this.selectedRole,
                    cid,
                    weight: decayWeight,
                    timestamp: timestamp.split('T')[1].slice(0,8),
                    status: 'active'
                });

                // Update token grid
                const tokenGrid = document.getElementById("token-grid");
                const tokenDiv = document.createElement("div");
                tokenDiv.className = "token pulse-glow";
                tokenDiv.innerHTML = `
                    <h4>${this.selectedRole} Agent</h4>
                    <div class="trait-type">${this.selectedRole.toLowerCase()}</div>
                    <div class="trait-weight">Weight: ${decayWeight}</div>
                    <div class="trait-price">${decayWeight} ETH</div>
                    <div class="trait-cid">CID: ${cid}</div>
                    <button class="btn-primary" onclick="scrollMarket.rentAgent('${cid}')">
                        <i class="fas fa-handshake"></i> Rent
                    </button>
                `;
                tokenGrid.appendChild(tokenDiv);

                // Update vault grid table
                this.updateVaultGrid();

                // Update glyph metrics
                this.renderGlyphMetrics();

                this.showNotification('Agent minted successfully!', 'success');
                this.updateStats();
                this.loadAgents();

                // Reset selection
                document.querySelectorAll('.role-card').forEach(c => c.classList.remove('selected'));
                document.getElementById('mint-btn').disabled = true;
                document.getElementById('mint-preview').innerHTML = 'Select an agent role to preview';
            } else {
                this.showNotification('Failed to mint agent: ' + result.message, 'error');
            }
        } catch (error) {
            console.error('Error minting agent:', error);
            this.showNotification('Error minting agent', 'error');
        }
    }

    async mintTrait() {
        const form = document.getElementById('mint-form');
        const formData = new FormData(form);

        const traitData = {
            name: formData.get('trait-name'),
            type: formData.get('trait-type'),
            weight: parseFloat(formData.get('mnemonic-weight')),
            timestamp: new Date().toISOString()
        };

        try {
            const response = await fetch('/api/mint/trait', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(traitData)
            });

            const result = await response.json();

            if (result.status === 'success') {
                this.showNotification('Trait minted successfully!', 'success');
                this.closeMintModal();
                this.loadTraits(); // Refresh trait list
                form.reset();
            } else {
                this.showNotification('Failed to mint trait: ' + result.message, 'error');
            }
        } catch (error) {
            console.error('Error minting trait:', error);
            this.showNotification('Error minting trait', 'error');
        }
    }

    async rentAgent(agentId) {
        try {
            const response = await fetch('/api/agents/rent', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ agent_id: agentId })
            });

            const result = await response.json();

            if (result.status === 'success') {
                this.showNotification('Agent rented successfully!', 'success');
                this.updateStats();
            } else {
                this.showNotification('Failed to rent agent: ' + result.message, 'error');
            }
        } catch (error) {
            console.error('Error renting agent:', error);
            this.showNotification('Error renting agent', 'error');
        }
    }

    async buyTrait(traitId) {
        try {
            const response = await fetch('/api/traits/buy', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ trait_id: traitId })
            });

            const result = await response.json();

            if (result.status === 'success') {
                this.showNotification('Trait purchased successfully!', 'success');
                this.updateStats();
            } else {
                this.showNotification('Failed to purchase trait: ' + result.message, 'error');
            }
        } catch (error) {
            console.error('Error buying trait:', error);
            this.showNotification('Error purchasing trait', 'error');
        }
    }

    async vote(proposalId, voteType) {
        try {
            const response = await fetch('/api/dao/vote', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ proposal_id: proposalId, vote: voteType })
            });

            const result = await response.json();

            if (result.status === 'success') {
                this.showNotification('Vote cast successfully!', 'success');
                this.loadProposals(); // Refresh proposals
            } else {
                this.showNotification('Failed to cast vote: ' + result.message, 'error');
            }
        } catch (error) {
            console.error('Error voting:', error);
            this.showNotification('Error casting vote', 'error');
        }
    }

    loadSectionData(section) {
        switch(section) {
            case 'agents':
                this.loadAgents();
                break;
            case 'traits':
                this.loadTraits();
                break;
            case 'dao':
                this.loadProposals();
                break;
            case 'vault':
                this.loadVaultData();
                break;
            case 'dashboard':
                this.loadDashboardData();
                break;
        }
    }

    async loadVaultData() {
        const container = document.getElementById('vault-logs');
        if (!container) return;

        // Mock vault data
        const vaultLogs = [
            { timestamp: '2025-01-27 04:15:23', event: 'Trait minted', cid: 'cid_seer_agent_20250127_041523', weight: 8.7 },
            { timestamp: '2025-01-27 04:10:15', event: 'Agent deployed', cid: 'cid_mapper_agent_20250127_041015', weight: 7.2 },
            { timestamp: '2025-01-27 04:05:08', event: 'DAO proposal created', cid: 'cid_proposal_20250127_040508', weight: 9.1 }
        ];

        container.innerHTML = vaultLogs.map(log => `
            <div class="vault-log-entry">
                <div class="log-timestamp">${log.timestamp}</div>
                <div class="log-event">${log.event}</div>
                <div class="log-cid">${log.cid}</div>
                <div class="log-weight">Weight: ${log.weight}</div>
            </div>
        `).join('');
    }

    async loadDashboardData() {
        // Load top agents
        const topAgentsContainer = document.getElementById('top-agents');
        if (topAgentsContainer) {
            topAgentsContainer.innerHTML = this.agents.slice(0, 3).map(agent => `
                <div class="top-agent">
                    <span class="agent-name">${agent.name}</span>
                    <span class="agent-revenue">${agent.revenue}</span>
                </div>
            `).join('');
        }

        // Load recent mints
        const recentMintsContainer = document.getElementById('recent-mints');
        if (recentMintsContainer) {
            recentMintsContainer.innerHTML = `
                <div class="recent-mint">Seer Agent #347 - 2 min ago</div>
                <div class="recent-mint">Cognitive Trait - 5 min ago</div>
                <div class="recent-mint">Mapper Agent #346 - 8 min ago</div>
            `;
        }

        // Load DAO activity
        const daoActivityContainer = document.getElementById('dao-activity');
        if (daoActivityContainer) {
            daoActivityContainer.innerHTML = `
                <div class="dao-activity">New proposal: Asset Tokenization</div>
                <div class="dao-activity">Vote passed: Agent Registry</div>
                <div class="dao-activity">Treasury update: +$120K</div>
            `;
        }
    }

    updateVaultGrid() {
        const vaultTable = document.querySelector("#vault-table tbody");
        if (!vaultTable) return;

        // Clear existing rows
        vaultTable.innerHTML = '';

        // Add all vault entries
        this.vaultEntries.forEach((entry, index) => {
            const row = document.createElement("tr");
            row.className = index === this.vaultEntries.length - 1 ? 'new-entry' : '';
            row.innerHTML = `
                <td>${entry.role}</td>
                <td title="${entry.cid}">${entry.cid.substring(0, 20)}...</td>
                <td>${entry.weight} ETH</td>
                <td>${entry.timestamp}</td>
                <td><span class="status-${entry.status}">${entry.status}</span></td>
            `;
            vaultTable.appendChild(row);
        });

        // Remove animation class after animation completes
        setTimeout(() => {
            document.querySelectorAll('.new-entry').forEach(row => {
                row.classList.remove('new-entry');
            });
        }, 500);
    }

    renderGlyphMetrics() {
        // Load external glyph pulse data if available
        if (window.glyphPulseData) {
            console.log('🔮 Loading external glyph pulse data...');
            this.integrateExternalGlyphData();
        }

        this.renderMnemonicChart();
        this.renderRoleDistributionChart();
        this.renderCidActivityChart();
        this.renderDecayTrendChart();
        this.renderVaultEntropyChart();
    }

    integrateExternalGlyphData() {
        if (window.glyphPulseData && window.glyphPulseData.cidMetrics) {
            // Merge external CID metrics with existing pulse data
            window.glyphPulseData.cidMetrics.forEach(external => {
                const existing = this.glyphPulse.find(p => p.cid === external.cid);
                if (!existing) {
                    this.glyphPulse.push({
                        cid: external.cid,
                        role: external.cid.includes('seer') ? 'seer' : 
                              external.cid.includes('mapper') ? 'mapper' : 'rescriber',
                        timestamp: new Date().toISOString(),
                        decayWeight: parseFloat(external.weight),
                        status: external.status || 'active'
                    });
                }
            });

            // Update vault entries
            this.updateVaultGrid();
            console.log('✅ External glyph data integrated');
        }
    }

    renderVaultEntropyChart() {
        const ctx = document.getElementById("entropyChart");
        if (!ctx) return;

        if (this.charts.entropy) {
            this.charts.entropy.destroy();
        }

        // Calculate entropy trend over time
        const entropyData = this.glyphPulse.map((entry, index) => ({
            x: index,
            y: this.calculateEntropy(entry.decayWeight, index)
        }));

        this.charts.entropy = new Chart(ctx, {
            type: "line",
            data: {
                datasets: [{
                    label: "Vault Entropy Score",
                    data: entropyData,
                    borderColor: "#f59e0b",
                    backgroundColor: "rgba(245, 158, 11, 0.2)",
                    fill: true,
                    tension: 0.4,
                    pointBackgroundColor: "#f59e0b",
                    pointBorderColor: "#ffffff",
                    pointBorderWidth: 2,
                    pointRadius: 4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { labels: { color: '#ffffff' } }
                },
                scales: {
                    y: { 
                        min: 6,
                        max: 10,
                        ticks: { color: '#ffffff' },
                        grid: { color: 'rgba(255, 255, 255, 0.1)' }
                    },
                    x: { 
                        ticks: { color: '#ffffff' },
                        grid: { color: 'rgba(255, 255, 255, 0.1)' }
                    }
                }
            }
        });
    }

    calculateEntropy(weight, index) {
        // Dynamic entropy calculation based on weight and position
        const baseEntropy = 8.88;
        const variance = (Math.sin(index * 0.1) * 0.5) + (weight * 0.05);
        return Math.max(6, Math.min(10, baseEntropy + variance));
    }

    renderMnemonicChart() {
        const ctx = document.getElementById("glyphChart");
        if (!ctx) return;

        if (this.charts.glyph) {
            this.charts.glyph.destroy();
        }

        const labels = this.glyphPulse.map(entry => 
            entry.role + ' @ ' + entry.timestamp.split('T')[1].slice(0,5)
        );
        const data = this.glyphPulse.map(entry => entry.decayWeight);

        this.charts.glyph = new Chart(ctx, {
            type: "line",
            data: {
                labels: labels,
                datasets: [{
                    label: "Mnemonic Weight (ETH)",
                    data: data,
                    borderColor: "#a855f7",
                    backgroundColor: "rgba(168, 85, 247, 0.2)",
                    fill: true,
                    tension: 0.4,
                    pointBackgroundColor: "#a855f7",
                    pointBorderColor: "#ffffff",
                    pointBorderWidth: 2,
                    pointRadius: 5
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { labels: { color: '#ffffff' } }
                },
                scales: {
                    y: { 
                        beginAtZero: true,
                        ticks: { color: '#ffffff' },
                        grid: { color: 'rgba(255, 255, 255, 0.1)' }
                    },
                    x: { 
                        ticks: { 
                            color: '#ffffff',
                            maxRotation: 45,
                            minRotation: 45
                        },
                        grid: { color: 'rgba(255, 255, 255, 0.1)' }
                    }
                }
            }
        });
    }

    renderRoleDistributionChart() {
        const ctx = document.getElementById("roleChart");
        if (!ctx) return;

        if (this.charts.role) {
            this.charts.role.destroy();
        }

        const roleCounts = {};
        this.glyphPulse.forEach(entry => {
            roleCounts[entry.role] = (roleCounts[entry.role] || 0) + 1;
        });

        const roles = Object.keys(roleCounts);
        const counts = Object.values(roleCounts);
        const colors = ['#a855f7', '#3b82f6', '#22c55e', '#f59e0b', '#ef4444'];

        this.charts.role = new Chart(ctx, {
            type: "doughnut",
            data: {
                labels: roles,
                datasets: [{
                    data: counts,
                    backgroundColor: colors.slice(0, roles.length),
                    borderColor: '#ffffff',
                    borderWidth: 2
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { 
                        labels: { color: '#ffffff' },
                        position: 'bottom'
                    }
                }
            }
        });
    }

    renderCidActivityChart() {
        const ctx = document.getElementById("cidChart");
        if (!ctx) return;

        if (this.charts.cid) {
            this.charts.cid.destroy();
        }

        const hourly = {};
        this.glyphPulse.forEach(entry => {
            const hour = entry.timestamp.split('T')[1].slice(0,2);
            hourly[hour] = (hourly[hour] || 0) + 1;
        });

        const hours = Object.keys(hourly).sort();
        const activity = hours.map(hour => hourly[hour]);

        this.charts.cid = new Chart(ctx, {
            type: "bar",
            data: {
                labels: hours.map(h => h + ':00'),
                datasets: [{
                    label: "CID Mints per Hour",
                    data: activity,
                    backgroundColor: "rgba(34, 197, 94, 0.7)",
                    borderColor: "#22c55e",
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { labels: { color: '#ffffff' } }
                },
                scales: {
                    y: { 
                        beginAtZero: true,
                        ticks: { color: '#ffffff' },
                        grid: { color: 'rgba(255, 255, 255, 0.1)' }
                    },
                    x: { 
                        ticks: { color: '#ffffff' },
                        grid: { color: 'rgba(255, 255, 255, 0.1)' }
                    }
                }
            }
        });
    }

    renderDecayTrendChart() {
        const ctx = document.getElementById("decayChart");
        if (!ctx) return;

        if (this.charts.decay) {
            this.charts.decay.destroy();
        }

        const trendData = this.glyphPulse.map((entry, index) => ({
            x: index,
            y: entry.decayWeight
        }));

        this.charts.decay = new Chart(ctx, {
            type: "scatter",
            data: {
                datasets: [{
                    label: "Decay Weight Trend",
                    data: trendData,
                    backgroundColor: "rgba(59, 130, 246, 0.7)",
                    borderColor: "#3b82f6",
                    pointRadius: 6,
                    showLine: true,
                    tension: 0.4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { labels: { color: '#ffffff' } }
                },
                scales: {
                    y: { 
                        beginAtZero: true,
                        title: {
                            display: true,
                            text: 'Weight (ETH)',
                            color: '#ffffff'
                        },
                        ticks: { color: '#ffffff' },
                        grid: { color: 'rgba(255, 255, 255, 0.1)' }
                    },
                    x: { 
                        title: {
                            display: true,
                            text: 'Mint Sequence',
                            color: '#ffffff'
                        },
                        ticks: { color: '#ffffff' },
                        grid: { color: 'rgba(255, 255, 255, 0.1)' }
                    }
                }
            }
        });
    }

    initializeCharts() {
        const ctx = document.getElementById('revenueChart');
        if (!ctx) return;

        new Chart(ctx, {
            type: 'line',
            data: {
                labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
                datasets: [{
                    label: 'Revenue',
                    data: [120, 190, 300, 250, 320, 340],
                    borderColor: '#a855f7',
                    backgroundColor: 'rgba(168, 85, 247, 0.1)',
                    tension: 0.4,
                    fill: true
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        labels: { color: '#ffffff' }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: { color: '#ffffff' },
                        grid: { color: 'rgba(255, 255, 255, 0.1)' }
                    },
                    x: {
                        ticks: { color: '#ffffff' },
                        grid: { color: 'rgba(255, 255, 255, 0.1)' }
                    }
                }
            }
        });

        // Initialize glyph metrics if data exists
        if (this.glyphPulse.length > 0) {
            this.renderGlyphMetrics();
        }
    }

    updateStats() {
        // Update header stats with animation
        const totalMinted = document.getElementById('total-minted');
        const todayMinted = document.getElementById('today-minted');
        const activeAgents = document.getElementById('active-agents');

        if (totalMinted) {
            const current = parseInt(totalMinted.textContent);
            totalMinted.textContent = current + 1;
            totalMinted.classList.add('pulse');
            setTimeout(() => totalMinted.classList.remove('pulse'), 1000);
        }

        if (todayMinted) {
            const current = parseInt(todayMinted.textContent);
            todayMinted.textContent = current + 1;
            todayMinted.classList.add('pulse');
            setTimeout(() => todayMinted.classList.remove('pulse'), 1000);
        }
    }

    startRealTimeUpdates() {
        // Update stats every 30 seconds
        setInterval(() => {
            if (this.currentSection === 'dashboard') {
                this.loadDashboardData();
            }
        }, 30000);

        // Simulate real-time notifications
        setInterval(() => {
            const notifications = [
                { type: 'success', message: 'New agent deployed by user_0x4f2a' },
                { type: 'info', message: 'DAO proposal voting ends in 2 hours' },
                { type: 'success', message: 'Trait bundle sold for 2.4 ETH' }
            ];

            const randomNotification = notifications[Math.floor(Math.random() * notifications.length)];
            this.showNotification(randomNotification.message, randomNotification.type);
        }, 45000);
    }

    showNotification(message, type = 'info') {
        const notification = document.createElement('div');
        notification.className = `notification ${type}`;
        notification.innerHTML = `
            <div class="notification-content">
                <i class="fas fa-${this.getNotificationIcon(type)}"></i>
                <span>${message}</span>
            </div>
            <button class="notification-close">&times;</button>
        `;

        notification.style.cssText = `
            position: fixed;
            top: 100px;
            right: 20px;
            background: rgba(0, 0, 0, 0.9);
            border: 1px solid rgba(168, 85, 247, 0.3);
            border-radius: 12px;
            padding: 1rem;
            z-index: 1000;
            backdrop-filter: blur(20px);
            color: white;
            min-width: 300px;
            animation: slideIn 0.3s ease;
        `;

        document.body.appendChild(notification);

        setTimeout(() => {
            notification.style.animation = 'slideOut 0.3s ease';
            setTimeout(() => {
                if (document.body.contains(notification)) {
                    document.body.removeChild(notification);
                }
            }, 300);
        }, 5000);

        notification.querySelector('.notification-close').onclick = () => {
            document.body.removeChild(notification);
        };
    }

    getNotificationIcon(type) {
        const icons = {
            success: 'check-circle',
            info: 'info-circle',
            warning: 'exclamation-triangle',
            error: 'times-circle'
        };
        return icons[type] || 'bell';
    }

    // Modal functions
    openMintModal() {
        document.getElementById('mint-modal').style.display = 'block';
    }

    closeMintModal() {
        document.getElementById('mint-modal').style.display = 'none';
    }

    // Utility functions
    refreshMarketData(){
        this.loadInitialData();
        this.showNotification('Market data refreshed', 'success');
    }

    deployNewAgent() {
        this.switchSection('mint');
    }

    createProposal() {
        this.showNotification('Proposal creation interface coming soon', 'info');
    }

    exportVaultData() {
        this.showNotification('Vault data export initiated', 'success');
    }
}

// Global functions for HTML onclick handlers
function mintScrollAgent() {
    scrollMarket.mintScrollAgent();
}

function openMintModal() {
    scrollMarket.openMintModal();
}

function closeMintModal() {
    scrollMarket.closeMintModal();
}

function refreshMarketData() {
    scrollMarket.refreshMarketData();
}

function deployNewAgent() {
    scrollMarket.deployNewAgent();
}

function createProposal() {
    scrollMarket.createProposal();
}

function exportVaultData() {
    scrollMarket.exportVaultData();
}

// Enhanced minting with glyph metrics and DAO deployment
async function mintAgent() {
    const role = document.getElementById('agentRole').value;
    const timestamp = new Date().toISOString();
    const cid = `cid_${role.toLowerCase()}_agent_scroll_${timestamp}`;
    const decay_weight = (Math.random() * 5 + 5).toFixed(2); // 5-10 ETH range

    try {
        const response = await fetch('/api/mint/agent', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ role, cid, decay_weight, timestamp })
        });

        const result = await response.json();

        if (result.status === 'success') {
            alert(`✅ Agent minted successfully!\nCID: ${result.cid}\nGlyph Metrics: Resonance ${result.glyph_metrics.resonance_score}`);

            // Auto-deploy DAO if role is governance-related
            if (role === "Governance" || role === "Legal" || role === "DAO Manager") {
                await deployDAO(role);
            }

            loadVaultGrid(); // Refresh vault display
            updateGlyphMetrics(); // Update charts
            await syncVault(); // Sync vault state
        }
    } catch (error) {
        alert('❌ Minting failed: ' + error.message);
    }
}

// Deploy DAO functionality
async function deployDAO(daoType) {
    try {
        const response = await fetch('/api/deploy/dao', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ 
                dao_name: `${daoType} DAO`,
                dao_type: daoType.toLowerCase()
            })
        });

        const result = await response.json();

        if (result.status === 'success') {
            console.log(`🏛️ DAO deployed: ${result.dao_cid}`);
            updateDAOGrid();
        }
    } catch (error) {
        console.error('DAO deployment failed:', error);
    }
}

// Vault synchronization
async function syncVault() {
    try {
        await fetch('/api/vault/sync', { method: 'POST' });
        console.log('🔄 Vault synchronized');
    } catch (error) {
        console.error('Vault sync failed:', error);
    }
}

function loadVaultGrid() {
    // Placeholder function - implement your logic here to refresh the vault display
    console.log("Vault grid loaded (placeholder)");
}

function updateGlyphMetrics() {
    // Placeholder function - implement your logic here to update charts
    console.log("Glyph metrics updated (placeholder)");
}

function updateDAOGrid() {
    // Placeholder function - implement logic to refresh the DAO grid after deployment
    console.log("DAO grid updated (placeholder)");
}

// Form submission handler
document.addEventListener('DOMContentLoaded', () => {
    window.scrollMarket = new ScrollMarket();

    // Setup form submission
    const mintForm = document.getElementById('mint-form');
    if (mintForm) {
        mintForm.addEventListener('submit', (e) => {
            e.preventDefault();
            scrollMarket.mintTrait();
        });
    }
});