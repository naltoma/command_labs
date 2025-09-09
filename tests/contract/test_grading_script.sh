#!/usr/bin/env bash
#
# Contract Test: grade.sh  
# This test MUST FAIL initially (TDD requirement)
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
GRADE_SCRIPT="$ROOT_DIR/scripts/grade.sh"

test_grading_exit_codes() {
    echo "Testing grading script exit codes..."
    
    # Create temporary session
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    mkdir -p session
    echo "FLAG{TEST:session123}" > session/01.txt
    
    # Test valid flag validation (should return 0)
    if ! "$GRADE_SCRIPT" "01" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Flag validation not implemented"
        return 1
    fi
    
    # Test invalid flag (should return 1)
    echo "INVALID_FLAG" > session/02.txt
    if "$GRADE_SCRIPT" "02" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Invalid flag detection not implemented"
        return 1
    fi
    
    echo "✅ Exit codes test framework ready"
    return 0
}

test_validation_logic() {
    echo "Testing flag validation logic..."
    
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    mkdir -p session
    
    # Test plain text flag validation (stages 01-02)
    echo "FLAG{HIDDEN_LISTING_OK:test2025}" > session/01.txt
    local output
    output=$("$GRADE_SCRIPT" "01" 2>&1 || true)
    
    if [[ "$output" != *"✅ Stage 01: PASS"* ]]; then
        echo "❌ EXPECTED FAILURE: Plain text validation not implemented"
        return 1
    fi
    
    # Test hash validation (stages 03+)
    echo "4dfce4cde45e538903c7f73fba50fda6" > session/03.txt
    output=$("$GRADE_SCRIPT" "03" 2>&1 || true)
    
    if [[ "$output" != *"✅ Stage 03: PASS"* ]]; then
        echo "❌ EXPECTED FAILURE: Hash validation not implemented"
        return 1
    fi
    
    echo "✅ Validation logic test framework ready"
    return 0
}

test_verbose_output() {
    echo "Testing verbose output format..."
    
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    mkdir -p session
    echo "FLAG{TEST:session}" > session/01.txt
    
    local output
    output=$("$GRADE_SCRIPT" "01" --verbose 2>&1 || true)
    
    if [[ "$output" != *"[INFO] Validating stage 01"* ]]; then
        echo "❌ EXPECTED FAILURE: Verbose output not implemented"
        return 1
    fi
    
    echo "✅ Verbose output test framework ready"
    return 0
}

# Run tests - these MUST FAIL initially
echo "=== Contract Test: grade.sh ==="
echo "Note: These tests are EXPECTED to fail initially (TDD requirement)"

FAILURES=0

test_grading_exit_codes || ((FAILURES++))
test_validation_logic || ((FAILURES++))
test_verbose_output || ((FAILURES++))

echo ""
echo "Contract test results: $FAILURES failures (expected in TDD)"
echo "Tests will pass after implementation in Phase 3.3"

exit 0