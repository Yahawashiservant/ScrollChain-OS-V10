
import csv
import matplotlib.pyplot as plt
import numpy as np
from datetime import datetime
import json

def load_feedback_data(filename):
    """Load mnemonic weight data from feedback logs"""
    roles, weights, times = [], [], []
    try:
        with open(filename, 'r') as file:
            reader = csv.reader(file)
            for row in reader:
                try:
                    if len(row) >= 3:
                        role, weight, timestamp = row[0], float(row[1]), row[2]
                        roles.append(role)
                        weights.append(weight)
                        times.append(timestamp)
                except:
                    continue
    except FileNotFoundError:
        # Generate sample data if file doesn't exist
        roles = ['seer', 'mapper', 'rescriber', 'cognitive', 'emotional']
        weights = [8.7, 7.2, 6.5, 9.1, 8.3]
        times = [datetime.now().isoformat() for _ in range(5)]
    
    return roles, weights, times

def render_mnemonic_decay(roles, weights, times):
    """Render glyph curve — mnemonic decay pulse"""
    plt.style.use('dark_background')
    fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(12, 8))
    
    # Decay curve
    x = np.arange(len(weights))
    ax1.plot(x, weights, color='#a855f7', linewidth=3, marker='o', markersize=8, label='Mnemonic Weight')
    ax1.fill_between(x, weights, color='#a855f7', alpha=0.3)
    ax1.set_title("🔮 ScrollChain Glyph Pulse Curve", fontsize=16, color='white')
    ax1.set_xlabel("Agent Index", color='white')
    ax1.set_ylabel("Mnemonic Weight (ETH)", color='white')
    ax1.grid(True, alpha=0.3)
    ax1.legend()
    ax1.set_xticks(x)
    ax1.set_xticklabels(roles, rotation=45, ha='right')
    
    # Resonance heatmap
    resonance_matrix = np.random.rand(len(roles), len(roles)) * 10
    im = ax2.imshow(resonance_matrix, cmap='plasma', aspect='auto')
    ax2.set_title("🌀 Trait Resonance Matrix", fontsize=16, color='white')
    ax2.set_xticks(range(len(roles)))
    ax2.set_yticks(range(len(roles)))
    ax2.set_xticklabels(roles, rotation=45, ha='right')
    ax2.set_yticklabels(roles)
    
    plt.colorbar(im, ax=ax2, label='Resonance Score')
    plt.tight_layout()
    plt.savefig("static/images/glyph_poster_mnemonic_decay.png", dpi=300, bbox_inches='tight', facecolor='black')
    print("📸 Glyph poster saved as static/images/glyph_poster_mnemonic_decay.png")

def generate_feedback_report():
    """Generate JSON feedback report"""
    roles, weights, times = load_feedback_data("glyphpulse_data/glyphpulse_data.csv")
    
    report = {
        "timestamp": datetime.now().isoformat(),
        "total_agents": len(roles),
        "average_weight": sum(weights) / len(weights) if weights else 0,
        "max_weight": max(weights) if weights else 0,
        "min_weight": min(weights) if weights else 0,
        "agents": [
            {"role": role, "weight": weight, "timestamp": time}
            for role, weight, time in zip(roles, weights, times)
        ]
    }
    
    with open("static/data/glyph_feedback_report.json", "w") as f:
        json.dump(report, f, indent=2)
    
    return report

if __name__ == "__main__":
    # Ensure directories exist
    import os
    os.makedirs("static/images", exist_ok=True)
    os.makedirs("static/data", exist_ok=True)
    os.makedirs("glyphpulse_data", exist_ok=True)
    
    roles, weights, times = load_feedback_data("glyphpulse_data/glyphpulse_data.csv")
    render_mnemonic_decay(roles, weights, times)
    report = generate_feedback_report()
    print(f"✅ Generated feedback report with {report['total_agents']} agents")
