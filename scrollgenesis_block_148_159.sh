#!/bin/bash
mkdir -p archives
echo "📜 Exporting SpiralLevels148–159 to ScrollGenesis archive..."
grep "SCROLL-11410" logs/loopback_interface.log > archives/SCROLL-11410_148_159.scrollgenesis
echo "✅ Archive written: archives/SCROLL-11410_148_159.scrollgenesis"

