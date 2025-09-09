#!/usr/bin/env bash
#
# Stage Generator Base Class
# Common functionality for all stage generators
#

set -euo pipefail

# Get script directory for utilities
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
UTILS_DIR="$SCRIPT_DIR/../utils"

# Source utilities
source "$UTILS_DIR/flag_generator.sh"
source "$UTILS_DIR/platform_detect.sh"

# Stage configuration variables (to be set by individual generators)
STAGE_ID=""
STAGE_NAME=""
STAGE_DESCRIPTION=""
COMMAND_FOCUS=""
DIFFICULTY_LEVEL=""
SESSION_ID=""
TARGET_DIR=""

# Common functions
log() {
    echo "[STAGE $STAGE_ID] $*" >&2
}

error() {
    echo "[ERROR STAGE $STAGE_ID] $*" >&2
}

validate_stage_config() {
    if [[ -z "$STAGE_ID" || -z "$STAGE_NAME" || -z "$SESSION_ID" || -z "$TARGET_DIR" ]]; then
        error "Missing required stage configuration"
        return 1
    fi
    
    if [[ ! "$STAGE_ID" =~ ^[0-9]{2}$ ]]; then
        error "Invalid stage ID format: $STAGE_ID"
        return 1
    fi
    
    return 0
}

create_stage_directory() {
    local stage_dir="$TARGET_DIR/${STAGE_ID}_${STAGE_NAME}"
    
    if [[ -d "$stage_dir" ]]; then
        log "Removing existing stage directory: $stage_dir"
        rm -rf "$stage_dir"
    fi
    
    log "Creating stage directory: $stage_dir"
    mkdir -p "$stage_dir"
    
    echo "$stage_dir"
}

is_encrypted_stage() {
    local stage_num
    stage_num=$((10#$STAGE_ID))
    [[ $stage_num -ge 3 ]]
}

generate_current_stage_flag() {
    local encrypt="false"
    if is_encrypted_stage; then
        encrypt="true"
    fi
    
    generate_stage_flag "$STAGE_ID" "$SESSION_ID" "$encrypt"
}

create_hidden_file() {
    local stage_dir="$1"
    local filename="$2"
    local content="$3"
    
    local hidden_file="$stage_dir/.${filename}"
    echo "$content" > "$hidden_file"
    log "Created hidden file: .${filename}"
}

create_large_file() {
    local stage_dir="$1"
    local filename="$2" 
    local flag_content="$3"
    local flag_position="${4:-10}"  # Line number to place flag
    
    local file_path="$stage_dir/$filename"
    
    # Create file with flag at specified position
    for i in $(seq 1 "$flag_position"); do
        if [[ $i -eq $flag_position ]]; then
            echo "$flag_content" >> "$file_path"
        else
            echo "Line $i: This is filler content to make the file large enough that you need to use navigation commands." >> "$file_path"
        fi
    done
    
    # Add more content after flag
    for i in $(seq $((flag_position + 1)) $((flag_position + 20))); do
        echo "Line $i: Additional content continues here with various information and data." >> "$file_path"
    done
    
    log "Created large file: $filename (flag at line $flag_position)"
}

create_executable_script() {
    local stage_dir="$1"
    local script_name="$2"
    local script_content="$3"
    
    local script_path="$stage_dir/$script_name"
    echo "$script_content" > "$script_path"
    chmod +x "$script_path"
    log "Created executable script: $script_name"
}

create_readme() {
    local stage_dir="$1"
    local situation="$2"
    local clear_conditions="$3"
    local hints="$4"
    
    cat > "$stage_dir/README.md" << EOF
# ステージ $STAGE_ID: $STAGE_NAME

**学習コマンド**: $COMMAND_FOCUS  
**難易度**: $DIFFICULTY_LEVEL

## 状況

$situation

## クリア条件

$clear_conditions

## ヒント

$hints

---

*注意: 発見したフラグを \`../session/${STAGE_ID}.txt\` に保存し、別ターミナルでlabsディレクトリ内から \`./grade.sh ${STAGE_ID}\` で検証してください*
EOF

    log "Created README.md with instructions"
}

# Template functions to be overridden by specific generators
generate_stage_content() {
    error "generate_stage_content() must be implemented by specific stage generator"
    return 1
}

generate_stage_readme() {
    error "generate_stage_readme() must be implemented by specific stage generator" 
    return 1
}

# Main execution function
run_stage_generator() {
    log "Starting stage generator"
    
    if ! validate_stage_config; then
        return 1
    fi
    
    local stage_dir
    stage_dir=$(create_stage_directory)
    
    # Generate stage-specific content
    if ! generate_stage_content "$stage_dir"; then
        error "Failed to generate stage content"
        return 1
    fi
    
    # Generate stage-specific README
    if ! generate_stage_readme "$stage_dir"; then
        error "Failed to generate stage README"
        return 1
    fi
    
    log "Stage generation completed successfully"
    return 0
}

# Test function for base functionality
test_stage_base() {
    echo "Testing stage base functionality..."
    
    # Test flag generation
    STAGE_ID="01"
    SESSION_ID="test123"
    local flag
    flag=$(generate_current_stage_flag)
    echo "Generated flag: $flag"
    
    # Test encryption detection
    if is_encrypted_stage; then
        echo "Stage 01 is encrypted: NO (correct)"
    else
        echo "Stage 01 is not encrypted: YES (correct)"
    fi
    
    STAGE_ID="05"
    if is_encrypted_stage; then
        echo "Stage 05 is encrypted: YES (correct)"
    else
        echo "Stage 05 is not encrypted: NO (incorrect)"
    fi
}

# Run test if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    test_stage_base
fi