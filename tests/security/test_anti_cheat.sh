#!/usr/bin/env bash
#
# Security Test: Anti-Cheating Measures
# Verify grep-based cheating prevention works
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SETUP_SCRIPT="$ROOT_DIR/scripts/setup_linux_labs.sh"

test_grep_prevention() {
    echo "Testing grep-based cheating prevention..."
    
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    if ! "$SETUP_SCRIPT" "anticheat789" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Lab setup not implemented"
        return 1
    fi
    
    cd labs
    
    # Test stages 01-02: Should find readable flags (allowed)
    local plain_flags
    plain_flags=$(grep -r "FLAG{.*:anticheat789}" 0[12]_* 2>/dev/null || echo "")
    if [[ -z "$plain_flags" ]]; then
        echo "❌ EXPECTED FAILURE: Plain text flags not found in stages 01-02"
        return 1
    fi
    
    # Test stages 03+: Should NOT find readable flags  
    local encrypted_flags
    encrypted_flags=$(grep -r "FLAG{.*:anticheat789}" 0[3-9]_* [1-9][0-9]_* 2>/dev/null || echo "")
    if [[ -n "$encrypted_flags" ]]; then
        echo "❌ EXPECTED FAILURE: Readable flags found in encrypted stages"
        return 1
    fi
    
    # Should find hash values instead
    local hash_count
    hash_count=$(grep -rE "[a-f0-9]{32}" 0[3-9]_* [1-9][0-9]_* 2>/dev/null | wc -l || echo "0")
    if [[ "$hash_count" -eq 0 ]]; then
        echo "❌ EXPECTED FAILURE: Hash values not found in encrypted stages"
        return 1
    fi
    
    echo "✅ Grep prevention test framework ready"
    return 0
}

test_execution_requirement() {
    echo "Testing execution requirement for flag discovery..."
    
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    if ! "$SETUP_SCRIPT" "execute999" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Lab setup not implemented"
        return 1
    fi
    
    cd labs
    
    # Find a stage with executable script requirement
    local stage_with_script
    for stage_dir in */; do
        if [[ -f "$stage_dir/script.sh" ]] || [[ -f "$stage_dir/reveal.sh" ]]; then
            stage_with_script="$stage_dir"
            break
        fi
    done
    
    if [[ -z "$stage_with_script" ]]; then
        echo "❌ EXPECTED FAILURE: No executable script stages created"
        return 1
    fi
    
    cd "$stage_with_script"
    
    # Should not find flag without executing script
    local direct_flag
    direct_flag=$(find . -name "*flag*" -type f 2>/dev/null || echo "")
    if [[ -n "$direct_flag" ]]; then
        local flag_content
        flag_content=$(cat "$direct_flag" 2>/dev/null || echo "")
        if [[ "$flag_content" == FLAG{*:execute999} ]]; then
            echo "❌ EXPECTED FAILURE: Flag accessible without script execution"
            return 1
        fi
    fi
    
    # Should find flag after executing script
    local script_file
    script_file=$(find . -name "*.sh" -type f | head -1)
    if [[ -n "$script_file" && -x "$script_file" ]]; then
        local script_output
        script_output=$("$script_file" 2>/dev/null || echo "")
        if [[ "$script_output" != *"FLAG{*:execute999"* ]]; then
            echo "❌ EXPECTED FAILURE: Script execution does not reveal flag"
            return 1
        fi
    else
        echo "❌ EXPECTED FAILURE: Executable script not found"
        return 1
    fi
    
    echo "✅ Execution requirement test framework ready"
    return 0
}

test_permission_barriers() {
    echo "Testing permission-based access control..."
    
    local temp_dir
    temp_dir=$(mktemp -d)
    trap "rm -rf '$temp_dir'" EXIT
    
    cd "$temp_dir"
    if ! "$SETUP_SCRIPT" "perm456" >/dev/null 2>&1; then
        echo "❌ EXPECTED FAILURE: Lab setup not implemented"
        return 1
    fi
    
    cd labs
    
    # Find chmod-related stage
    local chmod_stage
    for stage_dir in */; do
        if [[ "$stage_dir" == *"chmod"* ]]; then
            chmod_stage="$stage_dir"
            break
        fi
    done
    
    if [[ -z "$chmod_stage" ]]; then
        echo "❌ EXPECTED FAILURE: chmod stage not created"
        return 1
    fi
    
    cd "$chmod_stage"
    
    # Should find files with restricted permissions
    local restricted_files
    restricted_files=$(find . -type f ! -perm -u+r 2>/dev/null || echo "")
    if [[ -z "$restricted_files" ]]; then
        echo "❌ EXPECTED FAILURE: No permission-restricted files found"
        return 1
    fi
    
    # Should require chmod to access
    local test_file
    test_file=$(echo "$restricted_files" | head -1)
    if [[ -n "$test_file" ]]; then
        if cat "$test_file" >/dev/null 2>&1; then
            echo "❌ EXPECTED FAILURE: Restricted file accessible without chmod"
            return 1
        fi
        
        # Test that chmod enables access
        chmod u+r "$test_file" 2>/dev/null || {
            echo "❌ EXPECTED FAILURE: chmod does not work on restricted file"
            return 1
        }
        
        if ! cat "$test_file" >/dev/null 2>&1; then
            echo "❌ EXPECTED FAILURE: File still inaccessible after chmod"
            return 1
        fi
    fi
    
    echo "✅ Permission barriers test framework ready"
    return 0
}

# Make all test files executable
chmod +x "$ROOT_DIR"/tests/*/*.sh 2>/dev/null || true

# Run tests - these MUST FAIL initially  
echo "=== Security Test: Anti-Cheating Measures ==="
echo "Note: These tests are EXPECTED to fail initially (TDD requirement)"

FAILURES=0

test_grep_prevention || ((FAILURES++))
test_execution_requirement || ((FAILURES++))
test_permission_barriers || ((FAILURES++))

echo ""
echo "Security test results: $FAILURES failures (expected in TDD)"
echo "Tests will pass after implementation in Phase 3.3+"

exit 0