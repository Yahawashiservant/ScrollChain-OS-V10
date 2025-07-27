
#!/bin/bash
# CID metric parsing for glyph feedback
echo "📊 Processing glyph feedback data..."

# Ensure directories exist
mkdir -p vault_logs glyphpulse_data

# Parse CID metrics from vault logs
echo "🔍 Extracting CID metrics from vault logs..."
if [ -d "vault_logs" ] && [ "$(ls -A vault_logs/*.log 2>/dev/null)" ]; then
    tail -n 100 vault_logs/*.log | grep "cid_" | awk -F',' '{print $2,$3,$4}' > glyphpulse_data/glyphpulse_data.csv
else
    # Generate sample data if no logs exist
    echo "📝 Generating sample glyph pulse data..."
    cat > glyphpulse_data/glyphpulse_data.csv << EOF
cid_seer_agent_20250127,8.7,stable
cid_mapper_agent_20250127,7.2,moderate
cid_rescriber_agent_20250127,6.5,stable
cid_cognitive_trait_20250127,9.1,high
cid_emotional_trait_20250127,8.3,stable
EOF
fi

# Process feedback data
echo "🧮 Processing glyph resonance data..."
python3 -c "
import csv
import json
from datetime import datetime

# Read glyph pulse data
feedback_data = []
try:
    with open('glyphpulse_data/glyphpulse_data.csv', 'r') as f:
        reader = csv.reader(f)
        for row in reader:
            if len(row) >= 3:
                feedback_data.append({
                    'cid': row[0].strip(),
                    'weight': float(row[1]) if row[1].replace('.','').isdigit() else 7.5,
                    'status': row[2].strip() if len(row) > 2 else 'stable'
                })
except:
    pass

# Generate feedback JSON
feedback_output = {
    'timestamp': datetime.now().isoformat(),
    'total_entries': len(feedback_data),
    'average_weight': sum(d['weight'] for d in feedback_data) / len(feedback_data) if feedback_data else 7.5,
    'entries': feedback_data
}

with open('glyphpulse_data/feedback_output.json', 'w') as f:
    json.dump(feedback_output, f, indent=2)

print(f'✅ Processed {len(feedback_data)} glyph entries')
print(f'📊 Average resonance weight: {feedback_output[\"average_weight\"]:.2f}')
"

echo "🎨 Glyph feedback engine processing complete"
echo "📁 Output saved to: glyphpulse_data/feedback_output.json"
