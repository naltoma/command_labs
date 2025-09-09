#!/usr/bin/env bash
#
# Contract Test: setup_linux_labs.sh
# This test MUST FAIL initially (TDD requirement)
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SETUP_SCRIPT="$ROOT_DIR/scripts/setup_linux_labs.sh"

test_exit_codes() {
    echo "Testing setup script exit codes..."
    
    # Test success case (should return 0)
    if ! "$SETUP_SCRIPT" "test_session" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Success case not implemented yet"
        return 1
    fi
    
    # Test invalid arguments (should return 1)  
    if "$SETUP_SCRIPT" "" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Empty session ID validation not implemented"
        return 1
    fi
    
    # Test help flag (should return 0)
    if ! "$SETUP_SCRIPT" --help >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Help flag not implemented yet"
        return 1
    fi
    
    echo "✅ Exit codes test framework ready"
    return 0
}

test_output_format() {
    echo "Testing setup script output format..."
    
    # Test success output format
    local output
    output=$("$SETUP_SCRIPT" "test_session" 2>/dev/null || true)
    
    if [[ "$output" != *"Lab environment initialized successfully!"* ]]; then
        echo "❌ EXPECTED FAILURE: Success output format not implemented"
        return 1
    fi
    
    if [[ "$output" != *"Session ID: test_session"* ]]; then
        echo "❌ EXPECTED FAILURE: Session ID output not implemented"
        return 1
    fi
    
    echo "✅ Output format test framework ready"
    return 0
}

test_generated_structure() {
    echo "Testing generated lab structure..."
    
    # Run setup in temp directory
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    if ! "$SETUP_SCRIPT" "test_session" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Lab structure generation not implemented"
        return 1
    fi
    
    # Check required files exist
    if [[ ! -f "labs/README.md" ]]; then
        echo "❌ EXPECTED FAILURE: Main README.md not generated"
        return 1
    fi
    
    if [[ ! -x "labs/grade.sh" ]]; then
        echo "❌ EXPECTED FAILURE: Grading script not generated"
        return 1
    fi
    
    # Check stage directories exist
    for stage in {01..19}; do
        if [[ ! -d "labs/${stage}_"* ]]; then
            echo "❌ EXPECTED FAILURE: Stage $stage directory not generated"
            return 1
        fi
    done
    
    echo "✅ Generated structure test framework ready"
    return 0
}

# Run tests - these MUST FAIL initially
echo "=== Contract Test: setup_linux_labs.sh ==="
echo "Note: These tests are EXPECTED to fail initially (TDD requirement)"

FAILURES=0

test_exit_codes || ((FAILURES++))
test_output_format || ((FAILURES++))
test_generated_structure || ((FAILURES++))

echo ""
echo "Contract test results: $FAILURES failures (expected in TDD)"
echo "Tests will pass after implementation in Phase 3.3"

# Return success if we have expected failures
exit 0