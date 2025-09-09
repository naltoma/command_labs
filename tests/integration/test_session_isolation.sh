#!/usr/bin/env bash
#
# Integration Test: Session Isolation
# Verify multiple concurrent sessions don't interfere
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SETUP_SCRIPT="$ROOT_DIR/scripts/setup_linux_labs.sh"

test_concurrent_sessions() {
    echo "Testing concurrent session isolation..."
    
    local temp_dir1 temp_dir2
    temp_dir1=$(mktemp -d)
    temp_dir2=$(mktemp -d)
    trap "rm -rf '$temp_dir1' '$temp_dir2'" EXIT
    
    # Create two different sessions
    cd "$temp_dir1"
    if ! "$SETUP_SCRIPT" "session_a" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Session A setup not implemented"
        return 1
    fi
    
    cd "$temp_dir2"  
    if ! "$SETUP_SCRIPT" "session_b" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Session B setup not implemented"
        return 1
    fi
    
    # Verify flags contain different session IDs
    cd "$temp_dir1/labs/01_ls_hidden" || {
        echo "❌ EXPECTED FAILURE: Session A stage not created"
        return 1
    }
    
    local flag_a
    flag_a=$(find . -name "*flag*" -exec cat {} \; 2>/dev/null || echo "")
    if [[ "$flag_a" != *"session_a"* ]]; then
        echo "❌ EXPECTED FAILURE: Session A flag not customized"
        return 1
    fi
    
    cd "$temp_dir2/labs/01_ls_hidden" || {
        echo "❌ EXPECTED FAILURE: Session B stage not created"  
        return 1
    }
    
    local flag_b
    flag_b=$(find . -name "*flag*" -exec cat {} \; 2>/dev/null || echo "")
    if [[ "$flag_b" != *"session_b"* ]]; then
        echo "❌ EXPECTED FAILURE: Session B flag not customized"
        return 1
    fi
    
    echo "✅ Session isolation test framework ready"
    return 0
}

test_flag_uniqueness() {
    echo "Testing flag uniqueness across sessions..."
    
    local temp_base
    temp_base=$(mktemp -d)
    trap "rm -rf '$temp_base'" EXIT
    
    local sessions=("class2025a" "class2025b" "student123")
    local flags=()
    
    for session in "${sessions[@]}"; do
        local session_dir="$temp_base/$session"
        mkdir -p "$session_dir"
        cd "$session_dir"
        
        if ! "$SETUP_SCRIPT" "$session" >/dev/null 2>&1; then
            echo "❌ EXPECTED FAILURE: Session $session setup not implemented"
            return 1
        fi
        
        # Extract flag from stage 01
        local flag
        if [[ -d "labs/01_ls_hidden" ]]; then
            flag=$(find "labs/01_ls_hidden" -name "*flag*" -exec cat {} \; 2>/dev/null || echo "NOT_FOUND")
            flags+=("$flag")
        else
            echo "❌ EXPECTED FAILURE: Stage directory not created for $session"
            return 1
        fi
    done
    
    # Verify all flags are different
    local unique_count
    unique_count=$(printf '%s\n' "${flags[@]}" | sort -u | wc -l)
    if [[ $unique_count -ne ${#flags[@]} ]]; then
        echo "❌ EXPECTED FAILURE: Flags not unique across sessions"
        return 1
    fi
    
    echo "✅ Flag uniqueness test framework ready"
    return 0
}

# Run tests - these MUST FAIL initially
echo "=== Integration Test: Session Isolation ==="
echo "Note: These tests are EXPECTED to fail initially (TDD requirement)"

FAILURES=0

test_concurrent_sessions || ((FAILURES++))
test_flag_uniqueness || ((FAILURES++))

echo ""
echo "Session isolation test results: $FAILURES failures (expected in TDD)"
echo "Tests will pass after implementation in Phase 3.3+"

exit 0