set -euo pipefail
test "$(arc --version | tr -d '\r')" = "arc $1"
arc init plate demo
arc verify demo/plate.arcl | grep pass:
arc render demo/plate.arcl --to dxf,pdf,step -o demo/plate
test -s demo/plate.dxf && test -s demo/plate.pdf && test -s demo/plate.step
