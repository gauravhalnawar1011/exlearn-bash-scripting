
#!/usr/bin/env bash

set -euo pipefail

# Configuration
TERMINAL_PREFIX=24
OUTPUT_DIR="cidr_output"

mkdir -p "$OUTPUT_DIR"

# Dependency check
if ! command -v python3 >/dev/null 2>&1; then
    echo "Error: Python3 is required."
    exit 1
fi

# Get CIDR
CIDR="${1:-}"

if [[ -z "$CIDR" ]]; then
    read -rp "Enter CIDR range: " CIDR
fi

# Calculate network information
if ! INFO=$(python3 - "$CIDR" <<'PY'
import ipaddress
import sys

try:
    net = ipaddress.ip_network(sys.argv[1], strict=False)

    if net.version != 4:
        raise ValueError("Only IPv4 is supported")

    total = net.num_addresses
    prefix = net.prefixlen

    if prefix <= 30:
        usable = total - 2
        first = net.network_address + 1
        last = net.broadcast_address - 1
    elif prefix == 31:
        # Both addresses usable for point-to-point links
        usable = 2
        first = net.network_address
        last = net.broadcast_address
    else:
        # /32 represents one individual address
        usable = 1
        first = net.network_address
        last = net.network_address

    print(net.network_address)
    print(net.broadcast_address)
    print(prefix)
    print(total)
    print(usable)
    print(first)
    print(last)

except ValueError as e:
    print(f"ERROR: {e}", file=sys.stderr)
    sys.exit(1)
PY
); then
    exit 1
fi

mapfile -t DATA <<< "$INFO"

NETWORK="${DATA[0]}"
BROADCAST="${DATA[1]}"
PREFIX="${DATA[2]}"
TOTAL="${DATA[3]}"
USABLE="${DATA[4]}"
FIRST="${DATA[5]}"
LAST="${DATA[6]}"

# Display summary
echo
echo "=========================================="
echo "             CIDR INFORMATION"
echo "=========================================="
echo "CIDR              : $CIDR"
echo "Network Address   : $NETWORK"
echo "Broadcast Address : $BROADCAST"
echo "Prefix            : /$PREFIX"
echo "Total IPs         : $TOTAL"
echo "Reserved IPs      : $((TOTAL - USABLE))"
echo "Usable IPs        : $USABLE"
echo "First Usable IP   : $FIRST"
echo "Last Usable IP    : $LAST"
echo "=========================================="
echo

# Display selected addresses
python3 - "$CIDR" <<'PY'
import ipaddress
import sys

net = ipaddress.ip_network(sys.argv[1], strict=False)

if net.prefixlen <= 30:
    hosts = net.hosts()
elif net.prefixlen == 31:
    hosts = net.hosts()
else:
    hosts = net.hosts()

print("Selected IP addresses:")

for i, ip in enumerate(hosts):
    if i < 6:
        print(f"{i + 1}. {ip}")
    else:
        break

print(f"Last usable IP: {list(net.hosts())[-1]}")
PY

echo

# Generate IP list
if (( PREFIX < TERMINAL_PREFIX )); then

    OUTPUT_FILE="$OUTPUT_DIR/${CIDR//\//_}.txt"

    echo "Large CIDR detected."
    echo "Saving usable IP addresses into:"
    echo "$OUTPUT_FILE"

    python3 - "$CIDR" "$OUTPUT_FILE" <<'PY'
import ipaddress
import sys

net = ipaddress.ip_network(sys.argv[1], strict=False)

with open(sys.argv[2], "w") as f:
    for ip in net.hosts():
        f.write(str(ip) + "\n")

print("Successfully generated usable IP addresses.")
print("Total saved:", sum(1 for _ in open(sys.argv[2])))
PY

    echo
    echo "File size:"
    du -h "$OUTPUT_FILE"

else

    echo "All usable IP addresses:"
    python3 - "$CIDR" <<'PY'
import ipaddress
import sys

net = ipaddress.ip_network(sys.argv[1], strict=False)

for ip in net.hosts():
    print(ip)
PY

fi

echo
echo "Done!"

