set -euo pipefail
test "$(cadaver --version | tr -d '\r')" = "cadaver $1"
dir=$(mktemp -d)
trap 'rm -rf -- "$dir"' EXIT
cd "$dir"
printf '%s\n' 0 SECTION 2 ENTITIES 0 LINE 5 100 8 0 10 1 20 2 11 4 21 6 0 ENDSEC 0 EOF > input.dxf
cadaver convert input.dxf plan.dwg dwg-ac32
cadaver parity plan.dwg | jq -e '.version == "AC1032" and .by_kind.LINE == 1'
cadaver render-png plan.dwg sheet.png 257 193 --renderer cpu
test -s sheet.png
