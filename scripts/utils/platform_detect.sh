#!/usr/bin/env bash
#
# Platform Detection Utility
# Detects macOS vs Linux for md5 command compatibility
#

set -euo pipefail

detect_hash_command() {
    if command -v md5 >/dev/null 2>&1; then
        echo "md5"  # macOS
    elif command -v md5sum >/dev/null 2>&1; then  
        echo "md5sum"  # Linux
    else
        echo "ERROR: No MD5 utility found" >&2
        return 1
    fi
}

calculate_md5() {
    local input="$1"
    local hash_cmd
    hash_cmd=$(detect_hash_command)
    
    case "$hash_cmd" in
        "md5")
            echo -n "$input" | md5
            ;;
        "md5sum")
            echo -n "$input" | md5sum | cut -d' ' -f1
            ;;
        *)
            echo "ERROR: Unsupported hash command: $hash_cmd" >&2
            return 1
            ;;
    esac
}

# Test if sourced or executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    # Direct execution - run tests
    echo "Platform detection: $(detect_hash_command)"
    echo "Test MD5: $(calculate_md5 "test")"
fi