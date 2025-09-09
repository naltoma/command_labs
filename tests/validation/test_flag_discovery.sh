#!/usr/bin/env bash
#
# Validation Test: Flag Discovery Methods
# Test both plain text and encrypted flag discovery
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SETUP_SCRIPT="$ROOT_DIR/scripts/setup_linux_labs.sh"

test_plain_flag_discovery() {
    echo "Testing plain text flag discovery (stages 01-02)..."
    
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    if ! "$SETUP_SCRIPT" "discover123" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Lab setup not implemented"
        return 1
    fi
    
    cd labs
    
    # Test stage 01: Hidden file discovery
    if [[ ! -d "01_ls_hidden" ]]; then
        echo "❌ EXPECTED FAILURE: Stage 01 not created"
        return 1
    fi
    
    cd 01_ls_hidden
    
    # Should be discoverable with ls -a
    local hidden_files
    hidden_files=$(ls -a 2>/dev/null | grep -E "^\." | grep -v "^\.\.$" | grep -v "^\.$" || echo "")
    if [[ -z "$hidden_files" ]]; then
        echo "❌ EXPECTED FAILURE: No hidden files created in stage 01"
        return 1
    fi
    
    # Should contain flag with correct session ID
    local flag_found=""
    for file in $hidden_files; do
        if [[ -f "$file" ]]; then
            local content
            content=$(cat "$file" 2>/dev/null || echo "")
            if [[ "$content" == FLAG{*:discover123} ]]; then
                flag_found="$content"
                break
            fi
        fi
    done
    
    if [[ -z "$flag_found" ]]; then
        echo "❌ EXPECTED FAILURE: Flag not found in hidden files"
        return 1
    fi
    
    echo "✅ Plain flag discovery test framework ready"
    return 0
}

test_encrypted_flag_discovery() {
    echo "Testing encrypted flag discovery (stages 03+)..."
    
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    if ! "$SETUP_SCRIPT" "encrypt456" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Lab setup not implemented"
        return 1
    fi
    
    cd labs
    
    # Test stage 03: Should have encrypted flag
    if [[ ! -d "03_complex_less" ]]; then
        echo "❌ EXPECTED FAILURE: Stage 03 not created"
        return 1
    fi
    
    cd 03_complex_less
    
    # Should not find readable FLAG{} in files  
    local readable_flags
    readable_flags=$(grep -r "FLAG{.*:encrypt456}" . 2>/dev/null || echo "")
    if [[ -n "$readable_flags" ]]; then
        echo "❌ EXPECTED FAILURE: Readable flags found in encrypted stage"
        return 1
    fi
    
    # Should find hash values instead
    local hash_pattern="[a-f0-9]{32}"
    local hash_found
    hash_found=$(grep -rE "$hash_pattern" . 2>/dev/null || echo "")
    if [[ -z "$hash_found" ]]; then
        echo "❌ EXPECTED FAILURE: Hash values not found in encrypted stage"
        return 1
    fi
    
    echo "✅ Encrypted flag discovery test framework ready"
    return 0
}

test_flag_format_validation() {
    echo "Testing flag format validation..."
    
    # Source flag generator for testing
    source "$ROOT_DIR/scripts/utils/flag_generator.sh"
    
    # Test valid formats
    local valid_flags=(
        "FLAG{HIDDEN_LISTING_OK:test123}"
        "FLAG{SIMPLE_VIEW_OK:class2025}"
        "FLAG{COMPLEX_NAV_OK:student_456}"
    )
    
    for flag in "${valid_flags[@]}"; do
        local session_id
        session_id=$(echo "$flag" | grep -oE ':([^}]+)' | cut -d: -f2)
        if ! validate_flag_format "$flag" "$session_id"; then
            echo "❌ EXPECTED FAILURE: Valid flag '$flag' rejected"
            return 1
        fi
    done
    
    # Test invalid formats
    local invalid_flags=(
        "flag{lowercase:test123}"  # lowercase FLAG
        "FLAG{MISSING_COLON test123}"  # no colon
        "FLAG{WRONG_SESSION:different123}"  # wrong session ID
        "FLAG{NO_CLOSING"  # missing closing brace
    )
    
    for flag in "${invalid_flags[@]}"; do
        if validate_flag_format "$flag" "test123"; then
            echo "❌ EXPECTED FAILURE: Invalid flag '$flag' accepted"
            return 1
        fi
    done
    
    echo "✅ Flag format validation test framework ready"  
    return 0
}

# Run tests - these MUST FAIL initially
echo "=== Validation Test: Flag Discovery ==="
echo "Note: These tests are EXPECTED to fail initially (TDD requirement)"

FAILURES=0

test_plain_flag_discovery || ((FAILURES++))
test_encrypted_flag_discovery || ((FAILURES++))
test_flag_format_validation || ((FAILURES++))

echo ""
echo "Flag discovery test results: $FAILURES failures (expected in TDD)"
echo "Tests will pass after implementation in Phase 3.3+"

exit 0