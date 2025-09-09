#!/usr/bin/env bash
#
# Flag Generation Utility  
# Creates flags with session ID embedding and hash encryption
#

set -euo pipefail

# Source platform detection
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/platform_detect.sh"

generate_flag() {
    local action="$1"
    local session_id="$2"
    
    echo "FLAG{${action}:${session_id}}"
}

generate_encrypted_flag() {
    local action="$1" 
    local session_id="$2"
    local flag
    
    flag=$(generate_flag "$action" "$session_id")
    calculate_md5 "$flag"
}

validate_flag_format() {
    local flag="$1"
    local session_id="$2"
    
    # Must start with FLAG{
    if [[ ! "$flag" =~ ^FLAG\{ ]]; then
        return 1
    fi
    
    # Must end with }
    if [[ ! "$flag" =~ \}$ ]]; then
        return 1
    fi
    
    # Must contain session_id
    if [[ "$flag" != *":$session_id"* ]]; then
        return 1
    fi
    
    return 0
}

get_stage_action() {
    local stage_id="$1"
    
    case "$stage_id" in
        "01") echo "HIDDEN_LISTING_OK" ;;
        "02") echo "SIMPLE_VIEW_OK" ;;
        "03") echo "COMPLEX_NAV_OK" ;;
        "04") echo "TEXT_CONVERT_OK" ;;
        "05") echo "ROT13_DECODED" ;;
        "06") echo "SEARCH_SUCCESS" ;;
        "07") echo "RECURSIVE_FOUND" ;;
        "08") echo "PIPE_MASTERY" ;;
        "09") echo "REDIRECT_SUCCESS" ;;
        "10") echo "PERMISSION_SET" ;;
        "11") echo "PROCESS_CONTROLLED" ;;
        "12") echo "DATA_SORTED" ;;
        "13") echo "PIPELINE_EXPERT" ;;
        "14") echo "FIND_EXECUTED" ;;
        "15") echo "PATTERN_MASTER" ;;
        "16") echo "FIELD_EXTRACTED" ;;
        "17") echo "MONITOR_ACTIVE" ;;
        "18") echo "INTEGRATION_COMPLETE" ;;
        "19") echo "FINAL_MASTERY" ;;
        *) echo "" ;;
    esac
}

generate_stage_flag() {
    local stage_id="$1"
    local session_id="$2"
    local encrypt="${3:-false}"
    
    local action
    action=$(get_stage_action "$stage_id")
    if [[ -z "$action" ]]; then
        echo "ERROR: Unknown stage ID: $stage_id" >&2
        return 1
    fi
    
    if [[ "$encrypt" == "true" ]]; then
        generate_encrypted_flag "$action" "$session_id"
    else
        generate_flag "$action" "$session_id"
    fi
}

# Test if sourced or executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    # Direct execution - run tests
    echo "Testing flag generation..."
    echo "Plain flag: $(generate_stage_flag "01" "test2025" "false")"
    echo "Encrypted flag: $(generate_stage_flag "03" "test2025" "true")"
    echo "Validation test: $(generate_flag "TEST" "test2025")"
    validate_flag_format "FLAG{TEST:test2025}" "test2025" && echo "✅ Valid flag format"
fi