#!/bin/bash

echo "⚙️ ScrollAura Patch Ritual Beginning..."

PROFILE_PATH="$HOME/Patches/Profiles/LastProfile.xml"
MNEMONIC="ScrollGlow"
CID="cid_visual_index_11410.svg"
MNEMONIC_CONF="$HOME/.scrollchain/last_mnemonic_loaded.conf"
DASHBOARD_PATH="$HOME/ScrollChain/live_dashboard/"

# 🔧 Ensure profile exists
if [ ! -f "$PROFILE_PATH" ]; then
  echo "🧪 LastProfile.xml missing — creating placeholder."
  mkdir -p "$(dirname "$PROFILE_PATH")"
  cat <<XML > "$PROFILE_PATH"
<LastProfile>
  <CID>$CID</CID>
  <Mnemonic>$MNEMONIC</Mnemonic>
</LastProfile>
XML
  echo "📜 Placeholder LastProfile.xml seeded."
else
  echo "🔍 LastProfile.xml found — binding glyphs."
fi

# 🧬 Store mnemonic
mkdir -p "$(dirname "$MNEMONIC_CONF")"
echo "$MNEMONIC" > "$MNEMONIC_CONF"
echo "🧬 Mnemonic stored in $MNEMONIC_CONF"

# 🔮 Ritual Validation
if [ -f "$PROFILE_PATH" ] && grep -q "$CID" "$PROFILE_PATH" && grep -q "$MNEMONIC" "$PROFILE_PATH"; then
  echo "🌀 Ritual complete — CID $CID linked to mnemonic glow profile."
  echo "🧿 Review dashboard at: $DASHBOARD_PATH"
else
  echo "⚠️ Ritual failed — CID or Mnemonic missing in profile glyph."
fi
