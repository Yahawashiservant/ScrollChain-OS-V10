#!/bin/bash
mkdir -p archives
echo "📜 Exporting ScrollLevels166–175 to ScrollGenesis..."
grep "SCROLL-11410" logs/loopback_interface.log | grep "deploy_" | tail -n 10 > archives/SCROLL-11410_166_175.scrollgenesis
echo "✅ Archive written: archives/SCROLL-11410_166_175.scrollgenesis"
