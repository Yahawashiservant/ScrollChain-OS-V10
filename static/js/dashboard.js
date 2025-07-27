
class ScrollChainDashboard {
    constructor() {
        this.currentSection = 'overview';
        this.init();
    }

    init() {
        this.setupNavigation();
        this.loadInitialData();
        this.initializeCharts();
        this.startRealTimeUpdates();
    }

    setupNavigation() {
        const navItems = document.querySelectorAll('.nav-item');
        navItems.forEach(item => {
            item.addEventListener('click', () => {
                const section = item.dataset.section;
                this.switchSection(section);
                
                // Update active nav item
                navItems.forEach(nav => nav.classList.remove('active'));
                item.classList.add('active');
            });
        });
    }

    switchSection(section) {
        // Hide all sections
        document.querySelectorAll('.content-section').forEach(sec => {
            sec.classList.remove('active');
        });
        
        // Show selected section
        document.getElementById(section).classList.add('active');
        this.currentSection = section;
        
        // Load section-specific data
        this.loadSectionData(section);
    }

    async loadInitialData() {
        try {
            await Promise.all([
                this.loadDAOMetrics(),
                this.loadAgentsMarketplace(),
                this.loadAssetsPortfolio(),
                this.loadTokenizationOpportunities(),
                this.loadNFTCollections(),
                this.loadRevenueStreams()
            ]);
            this.generateActivityFeed();
        } catch (error) {
            console.error('Error loading initial data:', error);
        }
    }

    async loadDAOMetrics() {
        const response = await fetch('/api/dao/metrics');
        const data = await response.json();
        
        document.getElementById('total-daos').textContent = data.total_daos;
        document.getElementById('active-proposals').textContent = data.active_proposals;
        document.getElementById('total-votes').textContent = data.total_votes;
        document.getElementById('treasury-value').textContent = data.treasury_value;
        
        this.renderProposals(data.recent_proposals);
    }

    renderProposals(proposals) {
        const container = document.getElementById('dao-proposals');
        container.innerHTML = proposals.map(proposal => `
            <div class="proposal-card">
                <div class="proposal-header">
                    <div class="proposal-title">${proposal.title}</div>
                    <div class="proposal-status ${proposal.status}">${proposal.status}</div>
                </div>
                <div class="proposal-votes">
                    <span>${proposal.votes} votes</span>
                    <div class="vote-bar">
                        <div class="vote-progress" style="width: ${(proposal.votes / 50) * 100}%"></div>
                    </div>
                </div>
            </div>
        `).join('');
    }

    async loadAgentsMarketplace() {
        const response = await fetch('/api/agents/marketplace');
        const data = await response.json();
        
        const container = document.getElementById('agents-marketplace');
        container.innerHTML = data.active_agents.map(agent => `
            <div class="agent-card">
                <div class="agent-header">
                    <div class="agent-name">${agent.name}</div>
                    <div class="agent-revenue">${agent.revenue}</div>
                </div>
                <div class="agent-traits">
                    ${agent.traits.map(trait => `<span class="trait-tag">${trait}</span>`).join('')}
                </div>
                <div class="agent-fee">Fee: ${agent.fee}</div>
            </div>
        `).join('');
    }

    async loadAssetsPortfolio() {
        const response = await fetch('/api/assets/portfolio');
        const data = await response.json();
        
        const container = document.getElementById('assets-portfolio');
        container.innerHTML = `
            <div class="portfolio-summary">
                <div class="total-value">Total Portfolio Value: ${data.total_value}</div>
            </div>
            <div class="assets-grid">
                ${data.assets.map(asset => `
                    <div class="asset-card">
                        <div class="asset-type">${asset.type}</div>
                        <div class="asset-value">${asset.value}</div>
                        <div class="asset-growth growth positive">${asset.growth}</div>
                    </div>
                `).join('')}
            </div>
        `;
    }

    async loadTokenizationOpportunities() {
        const response = await fetch('/api/tokenization/opportunities');
        const data = await response.json();
        
        const container = document.getElementById('tokenization-opportunities');
        container.innerHTML = data.opportunities.map(opp => `
            <div class="tokenization-card">
                <div class="opportunity-header">
                    <div class="asset-name">${opp.asset}</div>
                    <div class="asset-value">${opp.value}</div>
                </div>
                <div class="tokenization-details">
                    <div class="token-count">${opp.tokens} tokens</div>
                    <div class="apy">APY: ${opp.apy}</div>
                </div>
                <button class="btn-primary">Tokenize</button>
            </div>
        `).join('');
    }

    async loadNFTCollections() {
        const response = await fetch('/api/nft/collections');
        const data = await response.json();
        
        const container = document.getElementById('nft-collections');
        container.innerHTML = data.collections.map(collection => `
            <div class="nft-collection-card">
                <div class="collection-name">${collection.name}</div>
                <div class="collection-stats">
                    <div class="stat">
                        <span class="label">Floor:</span>
                        <span class="value">${collection.floor}</span>
                    </div>
                    <div class="stat">
                        <span class="label">Volume:</span>
                        <span class="value">${collection.volume}</span>
                    </div>
                    <div class="stat">
                        <span class="label">Items:</span>
                        <span class="value">${collection.items}</span>
                    </div>
                </div>
            </div>
        `).join('');
    }

    async loadRevenueStreams() {
        const response = await fetch('/api/revenue/streams');
        const data = await response.json();
        
        const container = document.getElementById('revenue-streams');
        container.innerHTML = data.streams.map(stream => `
            <div class="revenue-card">
                <div class="revenue-header">
                    <div class="revenue-source">${stream.source}</div>
                    <div class="revenue-growth growth positive">${stream.growth}</div>
                </div>
                <div class="revenue-amount">${stream.revenue}</div>
            </div>
        `).join('');
    }

    loadSectionData(section) {
        switch(section) {
            case 'dao':
                this.loadDAOMetrics();
                break;
            case 'agents':
                this.loadAgentsMarketplace();
                break;
            case 'assets':
                this.loadAssetsPortfolio();
                break;
            case 'tokenization':
                this.loadTokenizationOpportunities();
                break;
            case 'nft':
                this.loadNFTCollections();
                break;
            case 'revenue':
                this.loadRevenueStreams();
                break;
        }
    }

    initializeCharts() {
        this.createRevenueChart();
        this.createAssetChart();
    }

    createRevenueChart() {
        const ctx = document.getElementById('revenueChart').getContext('2d');
        new Chart(ctx, {
            type: 'line',
            data: {
                labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
                datasets: [{
                    label: 'Revenue',
                    data: [120, 190, 300, 250, 320, 340],
                    borderColor: '#a855f7',
                    backgroundColor: 'rgba(168, 85, 247, 0.1)',
                    tension: 0.4
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        labels: {
                            color: '#ffffff'
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            color: '#ffffff'
                        },
                        grid: {
                            color: 'rgba(255, 255, 255, 0.1)'
                        }
                    },
                    x: {
                        ticks: {
                            color: '#ffffff'
                        },
                        grid: {
                            color: 'rgba(255, 255, 255, 0.1)'
                        }
                    }
                }
            }
        });
    }

    createAssetChart() {
        const ctx = document.getElementById('assetChart').getContext('2d');
        new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ['Real Estate', 'IP Assets', 'Securities', 'NFTs', 'DAO Tokens'],
                datasets: [{
                    data: [3.2, 2.1, 1.8, 1.0, 0.6],
                    backgroundColor: [
                        '#a855f7',
                        '#3b82f6',
                        '#22c55e',
                        '#f59e0b',
                        '#ef4444'
                    ]
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        labels: {
                            color: '#ffffff'
                        }
                    }
                }
            }
        });
    }

    generateActivityFeed() {
        const activities = [
            { icon: 'robot', title: 'New agent deployed: Legal AI Agent', time: '2 minutes ago' },
            { icon: 'vote-yea', title: 'DAO proposal approved: Asset Tokenization', time: '15 minutes ago' },
            { icon: 'coins', title: '$250K in new tokenized assets', time: '1 hour ago' },
            { icon: 'gem', title: 'NFT collection launched: Trait Bundles', time: '3 hours ago' },
            { icon: 'chart-line', title: 'Revenue milestone reached: $340K monthly', time: '6 hours ago' }
        ];

        const container = document.getElementById('activity-feed');
        container.innerHTML = activities.map(activity => `
            <div class="activity-item">
                <div class="activity-icon">
                    <i class="fas fa-${activity.icon}"></i>
                </div>
                <div class="activity-content">
                    <div class="activity-title">${activity.title}</div>
                    <div class="activity-time">${activity.time}</div>
                </div>
            </div>
        `).join('');
    }

    startRealTimeUpdates() {
        // Update metrics every 30 seconds
        setInterval(() => {
            if (this.currentSection === 'overview') {
                this.updateRevenueMetrics();
                this.loadEnterpriseAnalytics();
            }
        }, 30000);

        // Add real-time notifications
        this.startNotificationStream();
    }

    async loadEnterpriseAnalytics() {
        try {
            const response = await fetch('/api/enterprise/analytics');
            const data = await response.json();
            this.updateEnterpriseMetrics(data);
        } catch (error) {
            console.error('Error loading enterprise analytics:', error);
        }
    }

    updateEnterpriseMetrics(data) {
        // Update platform metrics if elements exist
        const elements = {
            'platform-transactions': data.platform_metrics.total_transactions,
            'daily-users': data.platform_metrics.daily_active_users,
            'system-uptime': data.platform_metrics.system_uptime
        };

        Object.entries(elements).forEach(([id, value]) => {
            const element = document.getElementById(id);
            if (element) {
                element.textContent = value;
            }
        });
    }

    startNotificationStream() {
        const notifications = [
            { type: 'success', message: 'New agent deployed successfully' },
            { type: 'info', message: 'DAO proposal voting ends in 2 hours' },
            { type: 'warning', message: 'Asset tokenization pending approval' },
            { type: 'success', message: 'Revenue milestone achieved' }
        ];

        let notificationIndex = 0;
        setInterval(() => {
            this.showNotification(notifications[notificationIndex]);
            notificationIndex = (notificationIndex + 1) % notifications.length;
        }, 45000);
    }

    showNotification(notification) {
        const notificationContainer = document.createElement('div');
        notificationContainer.className = `notification ${notification.type}`;
        notificationContainer.innerHTML = `
            <div class="notification-content">
                <i class="fas fa-${this.getNotificationIcon(notification.type)}"></i>
                <span>${notification.message}</span>
            </div>
            <button class="notification-close">&times;</button>
        `;

        // Style the notification
        notificationContainer.style.cssText = `
            position: fixed;
            top: 100px;
            right: 20px;
            background: rgba(0, 0, 0, 0.9);
            border: 1px solid rgba(168, 85, 247, 0.3);
            border-radius: 12px;
            padding: 1rem;
            z-index: 1000;
            animation: slideIn 0.3s ease;
            backdrop-filter: blur(20px);
            color: white;
            min-width: 300px;
        `;

        document.body.appendChild(notificationContainer);

        // Auto-remove after 5 seconds
        setTimeout(() => {
            notificationContainer.style.animation = 'slideOut 0.3s ease';
            setTimeout(() => {
                if (document.body.contains(notificationContainer)) {
                    document.body.removeChild(notificationContainer);
                }
            }, 300);
        }, 5000);

        // Manual close
        notificationContainer.querySelector('.notification-close').onclick = () => {
            document.body.removeChild(notificationContainer);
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

    updateRevenueMetrics() {
        // Simulate real-time revenue updates
        const revenue = document.getElementById('monthly-revenue');
        const currentValue = parseInt(revenue.textContent.replace('$', '').replace('K', ''));
        const newValue = currentValue + Math.floor(Math.random() * 5);
        revenue.textContent = `$${newValue}K`;

        // Add pulse effect
        revenue.style.animation = 'pulse 0.5s ease';
        setTimeout(() => {
            revenue.style.animation = '';
        }, 500);
    }
}

// Initialize dashboard when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new ScrollChainDashboard();
});
