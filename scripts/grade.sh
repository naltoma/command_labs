#!/usr/bin/env bash
#
# Linux Command Learning Labs Grading Script
# Version: 1.1.0
# Description: Validate flag submissions for learning lab stages
#

set -euo pipefail

# Configuration
readonly VERSION="1.1.0"
readonly SESSION_DIR="session"

# Global variables
STAGE_ID=""
VERBOSE=false
ALL_STAGES=false
CUSTOM_SESSION_DIR=""

# Get script directory for utilities
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Try to source utilities if available
if [[ -f "$SCRIPT_DIR/utils/platform_detect.sh" ]]; then
    source "$SCRIPT_DIR/utils/platform_detect.sh"
elif [[ -f "utils/platform_detect.sh" ]]; then
    source "utils/platform_detect.sh"
else
    # Fallback platform detection
    calculate_md5() {
        local input="$1"
        if command -v md5 >/dev/null 2>&1; then
            echo -n "$input" | md5
        elif command -v md5sum >/dev/null 2>&1; then
            echo -n "$input" | md5sum | cut -d' ' -f1
        else
            echo "ERROR: No MD5 utility found" >&2
            return 1
        fi
    }
fi

show_usage() {
    cat << EOF
Linux Command Learning Labs Grading Script v${VERSION}

USAGE:
    $(basename "$0") [STAGE_ID] [OPTIONS]

DESCRIPTION:
    Validate flag submissions for Linux command learning lab stages.
    Provides exact match validation with support for hash-encrypted flags.

PARAMETERS:
    STAGE_ID            Specific stage to validate (01-19)
                       Format: Zero-padded two digits
                       Examples: "01", "05", "19"

OPTIONS:
    -h, --help         Display this help message and exit
    -s, --stage ID     Validate specific stage (same as positional)
    -a, --all          Validate all stages regardless of completion
    -v, --verbose      Show detailed validation results
    --session-dir DIR  Custom session directory (default: ./session)

EXIT CODES:
    0    Success - All validations passed
    1    Error - One or more flag validations failed
    2    Error - Invalid arguments or missing session files
    3    Error - Grading script configuration error

EXAMPLES:
    $(basename "$0") 01                    # Validate stage 01
    $(basename "$0")                       # Validate all completed stages
    $(basename "$0") --all --verbose       # Validate all with details
    $(basename "$0") --session-dir ../work # Custom session directory

EOF
}

show_version() {
    echo "Linux Command Learning Labs Grading Script v${VERSION}"
}

log() {
    if [[ "$VERBOSE" == "true" ]]; then
        echo "[INFO] $*"
    fi
}

error() {
    echo "[ERROR] $*" >&2
}

parse_arguments() {
    while [[ $# -gt 0 ]]; do
        case "$1" in
            -h|--help)
                show_usage
                exit 0
                ;;
            --version)
                show_version
                exit 0
                ;;
            -v|--verbose)
                VERBOSE=true
                shift
                ;;
            -a|--all)
                ALL_STAGES=true
                shift
                ;;
            -s|--stage)
                if [[ $# -lt 2 ]]; then
                    error "Option --stage requires an argument"
                    exit 2
                fi
                STAGE_ID="$2"
                shift 2
                ;;
            --session-dir)
                if [[ $# -lt 2 ]]; then
                    error "Option --session-dir requires an argument"
                    exit 2
                fi
                CUSTOM_SESSION_DIR="$2"
                shift 2
                ;;
            -*)
                error "Unknown option: $1"
                show_usage
                exit 2
                ;;
            *)
                if [[ -z "$STAGE_ID" ]]; then
                    STAGE_ID="$1"
                else
                    error "Multiple stage IDs provided: '$STAGE_ID' and '$1'"
                    exit 2
                fi
                shift
                ;;
        esac
    done
}

get_session_dir() {
    if [[ -n "$CUSTOM_SESSION_DIR" ]]; then
        echo "$CUSTOM_SESSION_DIR"
    else
        # Check if we're in a stage directory (XX_stage_name format)
        local current_dir
        current_dir=$(basename "$(pwd)")
        
        # If current directory looks like a stage directory and parent has session dir
        if [[ "$current_dir" =~ ^[0-9]{2}_[a-zA-Z0-9_]+$ ]] && [[ -d "../session" ]]; then
            echo "../session"
        # If we're in labs directory and session exists here
        elif [[ -d "$SESSION_DIR" ]]; then
            echo "$SESSION_DIR"
        # If we're in a stage directory but session is in current dir (fallback)
        elif [[ "$current_dir" =~ ^[0-9]{2}_[a-zA-Z0-9_]+$ ]] && [[ -d "session" ]]; then
            echo "session"
        # Default to session in current directory
        else
            echo "$SESSION_DIR"
        fi
    fi
}

validate_stage_id() {
    local stage_id="$1"
    
    if [[ ! "$stage_id" =~ ^[0-9]{2}$ ]]; then
        error "Invalid stage ID format: '$stage_id' (expected: 01-19)"
        return 1
    fi
    
    local stage_num
    stage_num=$((10#$stage_id))  # Force decimal interpretation
    
    if [[ $stage_num -lt 1 || $stage_num -gt 19 ]]; then
        error "Stage ID out of range: '$stage_id' (valid: 01-19)"
        return 1
    fi
    
    return 0
}

get_expected_flag() {
    local stage_id="$1"
    local session_id="$2"
    
    # Special handling for stage 04 - tr conversion affects session_id letters too
    if [[ "$stage_id" == "04" ]]; then
        # For stage 04, simulate the tr conversion that affects the entire flag
        local lowercase_flag="flag{text_convert_ok:${session_id}}"
        echo "$lowercase_flag" | tr 'a-z' 'A-Z'
        return 0
    fi
    
    # Get action for stage using same logic as flag generator
    local action
    case "$stage_id" in
        "01") action="HIDDEN_LISTING_OK" ;;
        "02") action="SIMPLE_VIEW_OK" ;;
        "03") action="COMPLEX_NAV_OK" ;;
        "04") action="TEXT_CONVERT_OK" ;;
        "05") action="ROT13_DECODED" ;;
        "06") action="SEARCH_SUCCESS" ;;
        "07") action="RECURSIVE_FOUND" ;;
        "08") action="PIPE_MASTERY" ;;
        "09") action="REDIRECT_SUCCESS" ;;
        "10") action="PERMISSION_SET" ;;
        "11") action="PROCESS_CONTROLLED" ;;
        "12") action="DATA_SORTED" ;;
        "13") action="FILE_FOUND" ;;
        "14") action="TEXT_PROCESSED" ;;
        "15") action="TEXT_PROCESSED_SUCCESSFUL" ;;
        "16") action="ARCHIVE_EXTRACTED" ;;
        "17") action="NETWORK_ACCESSED" ;;
        "18") action="LOG_ANALYZED" ;;
        "19") action="SYSTEM_ANALYZED" ;;
        *) return 1 ;;
    esac
    
    echo "FLAG{${action}:${session_id}}"
}

extract_session_id() {
    # Determine README.md location based on current directory
    local readme_file="README.md"
    local current_dir
    current_dir=$(basename "$(pwd)")
    
    # If we're in a stage directory, look for README.md in parent (labs) directory
    if [[ "$current_dir" =~ ^[0-9]{2}_[a-zA-Z0-9_]+$ ]] && [[ -f "../README.md" ]]; then
        readme_file="../README.md"
    fi
    
    # Try to extract session ID from README.md
    if [[ -f "$readme_file" ]]; then
        local session_id
        # Try English format first
        session_id=$(grep -o 'Session ID.*: [a-zA-Z0-9_-]*' "$readme_file" 2>/dev/null | cut -d: -f2 | tr -d ' ' || echo "")
        if [[ -n "$session_id" ]]; then
            echo "$session_id"
            return 0
        fi
        
        # Try Japanese format
        session_id=$(grep -o 'セッションID.*: [a-zA-Z0-9_-]*' "$readme_file" 2>/dev/null | cut -d: -f2 | tr -d ' ' || echo "")
        if [[ -n "$session_id" ]]; then
            echo "$session_id"
            return 0
        fi
    fi
    
    # Fallback: try to extract from any existing flags
    local session_dir
    session_dir=$(get_session_dir)
    
    if [[ -d "$session_dir" ]]; then
        for file in "$session_dir"/*.txt; do
            if [[ -f "$file" ]]; then
                local flag_content
                flag_content=$(cat "$file" 2>/dev/null || echo "")
                if [[ "$flag_content" =~ FLAG\{.*:([a-zA-Z0-9_-]+)\} ]]; then
                    echo "${BASH_REMATCH[1]}"
                    return 0
                fi
            fi
        done
    fi
    
    error "Could not determine session ID"
    return 1
}

is_encrypted_stage() {
    local stage_id="$1"
    local stage_num
    stage_num=$((10#$stage_id))
    
    [[ $stage_num -ge 3 ]]
}

validate_flag() {
    local stage_id="$1"
    local submitted_flag="$2"
    local session_id="$3"
    
    log "Validating stage $stage_id: $(echo "$submitted_flag" | cut -c1-20)..."
    
    # Get expected flag
    local expected_flag
    expected_flag=$(get_expected_flag "$stage_id" "$session_id")
    
    if [[ -z "$expected_flag" ]]; then
        error "Could not generate expected flag for stage $stage_id"
        return 1
    fi
    
    log "Expected format: FLAG{ACTION:$session_id}"
    log "Submitted flag: $submitted_flag"
    
    if is_encrypted_stage "$stage_id"; then
        # Encrypted stage: compare hashes
        log "Stage $stage_id uses encrypted validation"
        
        local expected_hash submitted_hash
        expected_hash=$(calculate_md5 "$expected_flag")
        
        # Check if submitted flag is already a hash or full flag
        if [[ ${#submitted_flag} -eq 32 && "$submitted_flag" =~ ^[a-f0-9]{32}$ ]]; then
            # Already a hash
            submitted_hash="$submitted_flag"
        else
            # Calculate hash of submitted flag
            submitted_hash=$(calculate_md5 "$submitted_flag")
        fi
        
        log "Expected hash: $expected_hash"
        log "Submitted hash: $submitted_hash"
        
        if [[ "$submitted_hash" == "$expected_hash" ]]; then
            log "Hash validation: PASS"
            return 0
        else
            log "Hash validation: FAIL"
            return 1
        fi
    else
        # Plain text stage: direct comparison
        log "Stage $stage_id uses plain text validation"
        
        if [[ "$submitted_flag" == "$expected_flag" ]]; then
            log "Flag validation: PASS"
            return 0
        else
            log "Flag validation: FAIL - Expected: $expected_flag"
            return 1
        fi
    fi
}

validate_single_stage() {
    local stage_id="$1"
    local session_dir
    session_dir=$(get_session_dir)
    
    log "Validating stage $stage_id"
    log "Reading flag from $session_dir/${stage_id}.txt"
    
    # Check if session file exists
    local session_file="$session_dir/${stage_id}.txt"
    if [[ ! -f "$session_file" ]]; then
        error "Stage file $session_file not found"
        return 1
    fi
    
    # Read submitted flag
    local submitted_flag
    submitted_flag=$(cat "$session_file" 2>/dev/null | tr -d '\n\r' | head -1)
    
    if [[ -z "$submitted_flag" ]]; then
        error "Empty flag in $session_file"
        return 1
    fi
    
    # Get session ID
    local session_id
    session_id=$(extract_session_id)
    if [[ -z "$session_id" ]]; then
        return 1
    fi
    
    log "Session ID validation: $session_id"
    
    # Validate flag
    if validate_flag "$stage_id" "$submitted_flag" "$session_id"; then
        echo "✅ Stage $stage_id: PASS"
        return 0
    else
        echo "❌ Stage $stage_id: FAIL"
        return 1
    fi
}

get_completed_stages() {
    local session_dir
    session_dir=$(get_session_dir)
    
    if [[ ! -d "$session_dir" ]]; then
        return 1
    fi
    
    local stages=()
    for file in "$session_dir"/*.txt; do
        if [[ -f "$file" ]]; then
            local basename
            basename=$(basename "$file" .txt)
            if validate_stage_id "$basename" 2>/dev/null; then
                stages+=("$basename")
            fi
        fi
    done
    
    # Sort stages numerically
    printf '%s\n' "${stages[@]}" | sort -n
}

get_all_stages() {
    local stages=()
    for i in {1..19}; do
        printf -v stage "%02d" "$i"
        stages+=("$stage")
    done
    
    printf '%s\n' "${stages[@]}"
}

main() {
    parse_arguments "$@"
    
    # Check session directory exists
    local session_dir
    session_dir=$(get_session_dir)
    
    if [[ ! -d "$session_dir" ]]; then
        error "Session directory '$session_dir' not found"
        exit 2
    fi
    
    local stages_to_validate=()
    
    if [[ -n "$STAGE_ID" ]]; then
        # Validate specific stage
        if ! validate_stage_id "$STAGE_ID"; then
            exit 2
        fi
        stages_to_validate=("$STAGE_ID")
        
    elif [[ "$ALL_STAGES" == "true" ]]; then
        # Validate all stages
        local stage_list
        stage_list=$(get_all_stages)
        IFS=$'\n' read -rd '' -a stages_to_validate <<< "$stage_list" || true
        
    else
        # Validate completed stages
        local completed_list
        completed_list=$(get_completed_stages)
        IFS=$'\n' read -rd '' -a stages_to_validate <<< "$completed_list" || true
        
        if [[ ${#stages_to_validate[@]} -eq 0 ]]; then
            error "No completed stages found in $session_dir"
            exit 2
        fi
    fi
    
    # Validate stages
    local failures=0
    for stage in "${stages_to_validate[@]}"; do
        if ! validate_single_stage "$stage"; then
            ((failures++))
        fi
    done
    
    # Summary for multiple stages
    if [[ ${#stages_to_validate[@]} -gt 1 ]]; then
        local passed=$((${#stages_to_validate[@]} - failures))
        echo ""
        echo "📝 Summary: $passed/${#stages_to_validate[@]} stages passed"
        
        if [[ $failures -eq 0 ]]; then
            echo "🎉 All stages validated successfully!"
        else
            echo "💡 Review failed stages and try again"
        fi
    fi
    
    # Exit with appropriate code
    if [[ $failures -gt 0 ]]; then
        exit 1
    else
        exit 0
    fi
}

# Run main function
main "$@"