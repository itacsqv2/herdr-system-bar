#!/bin/sh
set -e
d=$(mktemp -d); trap 'rm -r "$d"' EXIT; mkdir "$d/a" "$d/b"
echo "cpu  100 0 100 800 0 0 0 0 0 0" > "$d/a/stat"
echo "cpu  140 0 110 850 0 0 0 0 40 0" > "$d/b/stat"
printf 'MemTotal: 33554432 kB\nMemFree: 1 kB\nMemAvailable: 1677721 kB\n' > "$d/a/meminfo"
got=$(PROC=$d/a PROC2=$d/b SAMPLE=0 sh "$(dirname "$0")/bar.sh")
want="🟢 CPU  50%  🔴 RAM  95% 30/32G"
[ "$got" = "$want" ] && echo ok || { echo "atteso: $want"; echo "avuto:  $got"; exit 1; }
