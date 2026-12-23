#!/bin/sh
# Una riga con CPU (media su mezzo secondo) e RAM. PROC serve ai test.
P=${PROC:-/proc}
a=$(head -n 1 "$P/stat"); sleep "${SAMPLE:-0.5}"; b=$(head -n 1 "${PROC2:-$P}/stat")
awk -v a="$a" -v b="$b" '
function show(l, p) { return sprintf("%s %s %3d%%", p >= 90 ? "🔴" : p >= 70 ? "🟡" : "🟢", l, p + 0.5) }
/^MemTotal:/ { t = $2 } /^MemAvailable:/ { f = $2 }
END {
  split(a, x, " +"); split(b, y, " +")
  for (i = 2; i <= 9; i++) d += y[i] - x[i]      # guest (10, 11) è già dentro user
  idle = y[5] + y[6] - x[5] - x[6]
  cpu = d > 0 ? 100 * (d - idle) / d : 0
  if (cpu < 0) cpu = 0
  if (!t) exit 1
  printf "%s  %s %2.0f/%.0fG\n", show("CPU", cpu), show("RAM", 100 * (t - f) / t), (t - f) / 1048576, t / 1048576
}' "$P/meminfo"
