#!/bin/bash
echo "🧬 Indexing trait echoes from ScrollLevels176–185..."
grep "SCROLL-11410" logs/loopback_interface.log | grep "trait_signal" | tail -n 10 > indexes/trait_echoes_176_185.index
echo "✅ Trait echoes indexed: indexes/trait_echoes_176_185.index"
