set -euo pipefail
test "$(cook --version | tr -d '\r')" = "cook $1"
cook --help | grep -q "cook doctor"
