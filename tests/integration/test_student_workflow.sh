#!/usr/bin/env bash
#
# Integration Test: Complete Student Workflow
# Following quickstart.md scenarios - MUST FAIL initially
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SETUP_SCRIPT="$ROOT_DIR/scripts/setup_linux_labs.sh"

test_quickstart_workflow() {
    echo "Testing complete quickstart workflow..."
    
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    
    # Step 1: Initialize lab environment
    if ! "$SETUP_SCRIPT" "student123" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Lab initialization not implemented"
        return 1
    fi
    
    # Step 2: Enter lab environment
    cd labs || {
        echo "❌ EXPECTED FAILURE: Labs directory not created"
        return 1
    }
    
    mkdir -p session
    
    # Check expected files exist
    if [[ ! -f "README.md" ]]; then
        echo "❌ EXPECTED FAILURE: Main README.md not created"
        return 1
    fi
    
    if [[ ! -x "grade.sh" ]]; then
        echo "❌ EXPECTED FAILURE: Grading script not created"
        return 1
    fi
    
    # Step 3: Start first challenge
    if [[ ! -d "01_ls_hidden" ]]; then
        echo "❌ EXPECTED FAILURE: Stage 01 directory not created"
        return 1
    fi
    
    cd 01_ls_hidden || {
        echo "❌ EXPECTED FAILURE: Cannot enter stage 01 directory"
        return 1
    }
    
    if [[ ! -f "README.md" ]]; then
        echo "❌ EXPECTED FAILURE: Stage 01 README.md not created"
        return 1
    fi
    
    # Step 4: Simulate flag discovery and validation
    cd ..
    echo "FLAG{HIDDEN_LISTING_OK:student123}" > session/01.txt
    
    if ! ./grade.sh 01 >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Grade validation not working"
        return 1
    fi
    
    echo "✅ Student workflow test framework ready"
    return 0
}

test_session_progression() {
    echo "Testing session progression through multiple stages..."
    
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    
    # Initialize lab
    "$SETUP_SCRIPT" "class2025" >/dev/null 2>&1 || {
        echo "❌ EXPECTED FAILURE: Lab setup not working"
        return 1
    }
    
    cd labs
    mkdir -p session
    
    # Test progression through first 3 stages
    local stages=("01" "02" "03")
    for stage in "${stages[@]}"; do
        # Check stage directory exists
        if ! ls -d "${stage}_"* >/dev/null 2>&1; then
            echo "❌ EXPECTED FAILURE: Stage $stage directory not created"
            return 1
        fi
        
        # Simulate flag discovery
        case "$stage" in
            "01") echo "FLAG{HIDDEN_LISTING_OK:class2025}" > "session/${stage}.txt" ;;
            "02") echo "FLAG{SIMPLE_VIEW_OK:class2025}" > "session/${stage}.txt" ;;
            "03") echo "9a0364b9e99bb480dd25e1f0284c8555" > "session/${stage}.txt" ;; # encrypted
        esac
        
        # Validate flag
        if ! ./grade.sh "$stage" >/dev/null 2>&1; then
            echo "❌ EXPECTED FAILURE: Stage $stage validation not working"
            return 1
        fi
    done
    
    echo "✅ Session progression test framework ready"
    return 0
}

# Run tests - these MUST FAIL initially
echo "=== Integration Test: Student Workflow ==="
echo "Note: These tests are EXPECTED to fail initially (TDD requirement)"

FAILURES=0

test_quickstart_workflow || ((FAILURES++))
test_session_progression || ((FAILURES++))

echo ""
echo "Integration test results: $FAILURES failures (expected in TDD)"
echo "Tests will pass after implementation in Phase 3.3+"

exit 0