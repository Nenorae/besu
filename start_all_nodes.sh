#!/bin/bash
export JAVA_HOME=/usr/lib/jvm/java-25-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH

killall -9 besu 2>/dev/null || pkill -9 -x besu 2>/dev/null || true
sleep 1

for i in {0..5}; do
  if [ -d "/home/ganen/besu/node$i" ]; then
    (cd "/home/ganen/besu/node$i" && exec nohup besu --config-file=config-node$i.toml > node$i.log 2>&1) &
  fi
done
echo "All 6 Besu nodes started in background."
