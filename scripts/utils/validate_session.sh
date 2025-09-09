#!/usr/bin/env bash
#
# Session ID Validation Utility
# Validates session ID format and creates unique identifiers
#

set -euo pipefail

validate_session_id() {
    local session_id="$1"
    
    # Check if empty
    if [[ -z "$session_id" ]]; then
        echo "ERROR: Session ID cannot be empty" >&2
        return 1
    fi
    
    # Check format: alphanumeric, underscore, hyphen only
    if [[ ! "$session_id" =~ ^[a-zA-Z0-9_-]+$ ]]; then
        echo "ERROR: Session ID must contain only letters, numbers, underscore, and hyphen" >&2
        return 1
    fi
    
    # Check length (reasonable limits)
    if [[ ${#session_id} -lt 3 || ${#session_id} -gt 50 ]]; then
        echo "ERROR: Session ID must be between 3-50 characters" >&2
        return 1
    fi
    
    return 0
}

generate_session_timestamp() {
    date +%Y%m%d_%H%M%S
}

create_session_config() {
    local session_id="$1"
    local timestamp
    timestamp=$(generate_session_timestamp)
    
    cat << EOF
SESSION_ID="$session_id"
CREATED_AT="$timestamp"
TOTAL_STAGES=19
VERSION="1.1.0"
EOF
}

# Test if sourced or executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    # Direct execution - run tests
    echo "Testing session validation..."
    validate_session_id "test2025" && echo "✅ Valid session ID"
    validate_session_id "test@invalid" || echo "❌ Invalid characters caught"
    echo "Sample config:"
    create_session_config "test2025"
fi