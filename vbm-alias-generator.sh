#!/bin/bash

#FUNC_FILE="${1:-$HOME/.local/share/bash/vbm-functions.sh}"
FUNC_FILE="./vbm-functions.sh"

cat << 'EOF'
_vbm_remote() {
	local cmd="$1"
	shift
	ssh q@gxbase.local "vbm-$cmd $*"
}

EOF

# Generate aliases for each vbm-* function
grep -E '^vbm-[a-zA_Z0-9_-]+\s*\(\)' "$FUNC_FILE" |
	sed -E 's/^vbm-([a-zA-Z0-9_-]+)\s*\(\).*/alias vbm-\1='\''_vbm_remote \1'\''/'

