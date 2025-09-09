#!/usr/bin/env bash
#
# Linux Command Learning Labs Setup Script
# Version: 1.1.0
# Description: Initialize progressive Linux command learning environment
#

set -euo pipefail

# Get script directory for sourcing utilities
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPTS_ROOT="$SCRIPT_DIR"

# Source utilities
source "$SCRIPT_DIR/utils/validate_session.sh"
source "$SCRIPT_DIR/utils/flag_generator.sh"

# Configuration
readonly VERSION="1.1.0"
readonly TOTAL_STAGES=19
readonly LAB_DIR="labs"

# Global variables
SESSION_ID=""
QUIET=false
FORCE=false

show_usage() {
    cat << EOF
Linux Command Learning Labs Setup Script v${VERSION}

USAGE:
    $(basename "$0") [SESSION_ID] [OPTIONS]

DESCRIPTION:
    Initialize a complete Linux command learning laboratory environment with
    customized flags and progressive challenge stages.

PARAMETERS:
    SESSION_ID          Unique identifier string to embed in all flags
                       Pattern: [a-zA-Z0-9_-]+
                       Examples: "2025hoge", "class2025", "student123"

OPTIONS:
    -h, --help         Display this help message and exit
    -v, --version      Display version information and exit  
    -q, --quiet        Suppress progress output during setup
    -f, --force        Overwrite existing lab environment if present

EXIT CODES:
    0    Success - Lab environment created successfully
    1    Error - Invalid arguments or parameters
    2    Error - Insufficient permissions or disk space
    3    Error - Lab directory already exists (use --force to overwrite)

EXAMPLES:
    $(basename "$0") 2025hoge
    $(basename "$0") class2025 --quiet --force
    $(basename "$0") --help

EOF
}

show_version() {
    echo "Linux Command Learning Labs Setup Script v${VERSION}"
}

log() {
    if [[ "$QUIET" != "true" ]]; then
        echo "[INFO] $*" >&2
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
            -v|--version)
                show_version
                exit 0
                ;;
            -q|--quiet)
                QUIET=true
                shift
                ;;
            -f|--force)
                FORCE=true
                shift
                ;;
            -*)
                error "Unknown option: $1"
                show_usage
                exit 1
                ;;
            *)
                if [[ -z "$SESSION_ID" ]]; then
                    SESSION_ID="$1"
                else
                    error "Multiple session IDs provided: '$SESSION_ID' and '$1'"
                    exit 1
                fi
                shift
                ;;
        esac
    done
    
    if [[ -z "$SESSION_ID" ]]; then
        error "Session ID is required"
        show_usage
        exit 1
    fi
}

check_prerequisites() {
    log "Checking prerequisites..."
    
    # Validate session ID
    if ! validate_session_id "$SESSION_ID"; then
        exit 1
    fi
    
    # Check if lab directory exists
    if [[ -d "$LAB_DIR" ]]; then
        if [[ "$FORCE" != "true" ]]; then
            error "Lab directory '$LAB_DIR' already exists (use --force to overwrite)"
            exit 3
        else
            log "Removing existing lab directory..."
            rm -rf "$LAB_DIR"
        fi
    fi
    
    # Check disk space (rough estimate: 50MB needed)
    local available_kb
    available_kb=$(df . | tail -1 | awk '{print $4}')
    if [[ $available_kb -lt 51200 ]]; then  # 50MB = 50 * 1024 KB
        error "Insufficient disk space (need ~50MB, have ~$((available_kb/1024))MB)"
        exit 2
    fi
}

create_lab_structure() {
    log "Creating lab directory structure..."
    
    mkdir -p "$LAB_DIR"
    cd "$LAB_DIR"
    
    # Create session directory placeholder
    mkdir -p session
    
    log "Lab directory structure created"
}

generate_main_readme() {
    log "Generating main README.md..."
    
    cat > README.md << EOF
# Linux コマンド学習ラボ

Linux コマンド学習ラボへようこそ！段階的な学習環境で、ハンズオンチャレンジを通してLinuxコマンドラインスキルを習得しましょう。

## 🎯 ゲーム目標

20個の段階的チャレンジステージに隠された**フラグ**を発見してください。各フラグは、特定のLinuxコマンドと概念を習得した証明となります。

## 🚀 クイックスタート

### 1. セッションディレクトリの作成
\`\`\`bash
mkdir session
\`\`\`

### 2. ステージ01から開始
\`\`\`bash
cd 01_ls_hidden
cat README.md
\`\`\`

### 3. パターンに従う
各ステージで：
1. **説明を読む**: \`cat README.md\`
2. **コマンド実行**: ヒントに従ってフラグを発見
3. **フラグ保存**: \`echo "FLAG{...}" > ../session/XX.txt\`
4. **検証**: \`cd .. && ./grade.sh XX\`
5. **次のステージ**: 次の番号のディレクトリに進む

## 📝 フラグ形式

すべてのフラグは次の形式に従います: **FLAG{アクション_説明:${SESSION_ID}}**

例:
- \`FLAG{HIDDEN_LISTING_OK:${SESSION_ID}}\`
- \`FLAG{SIMPLE_VIEW_OK:${SESSION_ID}}\`

## ✅ 進捗確認

グレーディングスクリプトで進捗を確認：

\`\`\`bash
# 特定ステージの検証
./grade.sh 01

# 完了済みステージ全体の検証
./grade.sh

# 詳細な検証情報
./grade.sh --verbose
\`\`\`

## 📚 ステージ概要

### 初級 (ステージ 1-6)
- **01_ls_hidden**: \`ls -a\`で隠しファイル発見
- **02_simple_less**: \`less/head\`でテキスト表示
- **03_complex_less**: 大ファイルの効率的なナビゲーション
- **04_tr_convert**: 基本的なテキスト変換
- **05_tr_rot13**: ROT13暗号の復号化
- **06_grep_basics**: ファイル内検索

### 中級 (ステージ 7-12)
- **07_grep_recursive**: 再帰的ディレクトリ検索
- **08_pipes_simple**: パイプとコマンド連携
- **09_redirects_basic**: 入出力リダイレクト
- **10_chmod_basics**: ファイル権限管理
- **11_ps_processes**: プロセス管理
- **12_sort_basics**: データソート・整理

### 上級 (ステージ 13-19)
- **13_find_command**: 高度なファイル検索
- **14_sed_basics**: テキストストリーム編集
- **15_awk_basics**: パターンマッチング・データ処理
- **16_tar_compression**: アーカイブとデータ圧縮
- **17_network_tools**: ネットワークツール (curl/wget)
- **18_log_analysis**: ログ解析 (tail/head)
- **19_system_info**: システム情報取得 (df/du) - 最終ステージ

## 🔒 学術的誠実性

ステージ3以降、フラグは暗号化されており、ショートカットを防いでいます。適切なコマンドを実行してフラグを発見する必要があります - \`grep\`での不正行為は無効です！

## 🛟 ヘルプが必要？

- 各ステージのREADME.mdに詳細な説明があります
- コマンドの\`--help\`フラグを使用: \`ls --help\`
- 組み合わせを試す前に基本コマンドから始めましょう

## セッション情報
- **セッションID**: ${SESSION_ID}
- **総ステージ数**: ${TOTAL_STAGES}
- **作成日**: $(date)

Linuxの学習を楽しんでください！🐧
EOF
}

generate_grading_script() {
    log "Generating grading script..."
    
    # Copy grading script from scripts root directory
    if [[ -f "$SCRIPTS_ROOT/grade.sh" ]]; then
        cp "$SCRIPTS_ROOT/grade.sh" grade.sh
        chmod +x grade.sh
    else
        error "Grade script not found at $SCRIPTS_ROOT/grade.sh"
        exit 2
    fi
}

create_stage_placeholder() {
    local stage_num="$1"
    local stage_name="$2"
    
    local stage_dir="${stage_num}_${stage_name}"
    mkdir -p "$stage_dir"
    
    cat > "$stage_dir/README.md" << EOF
# Stage ${stage_num}: ${stage_name}

**Status**: Stage content will be generated in Phase 3.4

This stage will focus on: [To be implemented]

## Situation
[To be implemented]

## Clear Conditions  
[To be implemented]

## Hints
[To be implemented]

---
*Stage ${stage_num} placeholder created during setup*
EOF
}

create_all_stages() {
    log "Generating stages with proper content..."
    
    # Use actual generators for implemented stages
    local generators_dir="$SCRIPTS_ROOT/generators"
    
    # Stage 01: ls hidden files
    if [[ -x "$generators_dir/stage_01_ls_hidden.sh" ]]; then
        log "Generating stage 01 with ls_hidden generator"
        "$generators_dir/stage_01_ls_hidden.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 01"
            create_stage_placeholder "01" "ls_hidden"
        }
    else
        create_stage_placeholder "01" "ls_hidden"
    fi
    
    # Stage 02: simple text viewing
    if [[ -x "$generators_dir/stage_02_simple_less.sh" ]]; then
        log "Generating stage 02 with simple_less generator"
        "$generators_dir/stage_02_simple_less.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 02"
            create_stage_placeholder "02" "simple_less"
        }
    else
        create_stage_placeholder "02" "simple_less"
    fi
    
    # Stage 03: complex navigation + encryption
    if [[ -x "$generators_dir/stage_03_complex_less.sh" ]]; then
        log "Generating stage 03 with complex_less generator"
        "$generators_dir/stage_03_complex_less.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 03"
            create_stage_placeholder "03" "complex_less"
        }
    else
        create_stage_placeholder "03" "complex_less"
    fi
    
    # Stage 04: text conversion with tr
    if [[ -x "$generators_dir/stage_04_tr_convert.sh" ]]; then
        log "Generating stage 04 with tr_convert generator"
        "$generators_dir/stage_04_tr_convert.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 04"
            create_stage_placeholder "04" "tr_convert"
        }
    else
        create_stage_placeholder "04" "tr_convert"
    fi
    
    # Stage 05: ROT13 decryption
    if [[ -x "$generators_dir/stage_05_tr_rot13.sh" ]]; then
        log "Generating stage 05 with tr_rot13 generator"
        "$generators_dir/stage_05_tr_rot13.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 05"
            create_stage_placeholder "05" "tr_rot13"
        }
    else
        create_stage_placeholder "05" "tr_rot13"
    fi
    
    # Stage 06: basic grep searching
    if [[ -x "$generators_dir/stage_06_grep_basics.sh" ]]; then
        log "Generating stage 06 with grep_basics generator"
        "$generators_dir/stage_06_grep_basics.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 06"
            create_stage_placeholder "06" "grep_basics"
        }
    else
        create_stage_placeholder "06" "grep_basics"
    fi
    
    # Stage 07: recursive grep searching  
    if [[ -x "$generators_dir/stage_07_grep_recursive.sh" ]]; then
        log "Generating stage 07 with grep_recursive generator"
        "$generators_dir/stage_07_grep_recursive.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 07"
            create_stage_placeholder "07" "grep_recursive"
        }
    else
        create_stage_placeholder "07" "grep_recursive"
    fi
    
    # Stage 08: simple pipe operations
    if [[ -x "$generators_dir/stage_08_pipes_simple.sh" ]]; then
        log "Generating stage 08 with pipes_simple generator"
        "$generators_dir/stage_08_pipes_simple.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 08"
            create_stage_placeholder "08" "pipes_simple"
        }
    else
        create_stage_placeholder "08" "pipes_simple"
    fi
    
    # Stage 09: basic redirects
    if [[ -x "$generators_dir/stage_09_redirects_basic.sh" ]]; then
        log "Generating stage 09 with redirects_basic generator"
        "$generators_dir/stage_09_redirects_basic.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 09"
            create_stage_placeholder "09" "redirects_basic"
        }
    else
        create_stage_placeholder "09" "redirects_basic"
    fi
    
    # Stage 10: file permissions with chmod
    if [[ -x "$generators_dir/stage_10_chmod_basics.sh" ]]; then
        log "Generating stage 10 with chmod_basics generator"
        "$generators_dir/stage_10_chmod_basics.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 10"
            create_stage_placeholder "10" "chmod_basics"
        }
    else
        create_stage_placeholder "10" "chmod_basics"
    fi
    
    # Stage 11: process management
    if [[ -x "$generators_dir/stage_11_ps_processes.sh" ]]; then
        log "Generating stage 11 with ps_processes generator"
        "$generators_dir/stage_11_ps_processes.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 11"
            create_stage_placeholder "11" "ps_processes"
        }
    else
        create_stage_placeholder "11" "ps_processes"
    fi
    
    # Stage 12: data sorting
    if [[ -x "$generators_dir/stage_12_sort_basics.sh" ]]; then
        log "Generating stage 12 with sort_basics generator"
        "$generators_dir/stage_12_sort_basics.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 12"
            create_stage_placeholder "12" "sort_basics"
        }
    else
        create_stage_placeholder "12" "sort_basics"
    fi
    
    # Advanced stages 13-20
    # Stage 13: find command
    if [[ -x "$generators_dir/stage_13_find_command.sh" ]]; then
        log "Generating stage 13 with find_command generator"
        "$generators_dir/stage_13_find_command.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 13"
            create_stage_placeholder "13" "find_command"
        }
    else
        create_stage_placeholder "13" "find_command"
    fi
    
    # Stage 14: sed basics  
    if [[ -x "$generators_dir/stage_14_sed_basics.sh" ]]; then
        log "Generating stage 14 with sed_basics generator"
        "$generators_dir/stage_14_sed_basics.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 14"
            create_stage_placeholder "14" "sed_basics"
        }
    else
        create_stage_placeholder "14" "sed_basics"
    fi
    
    # Stage 15: awk basics
    if [[ -x "$generators_dir/stage_15_awk_basics.sh" ]]; then
        log "Generating stage 15 with awk_basics generator"
        "$generators_dir/stage_15_awk_basics.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 15"
            create_stage_placeholder "15" "awk_basics"
        }
    else
        create_stage_placeholder "15" "awk_basics"
    fi
    
    # Stage 16: tar compression
    if [[ -x "$generators_dir/stage_16_tar_compression.sh" ]]; then
        log "Generating stage 16 with tar_compression generator"
        "$generators_dir/stage_16_tar_compression.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 16"
            create_stage_placeholder "16" "tar_compression"
        }
    else
        create_stage_placeholder "16" "tar_compression"
    fi
    
    # Stage 17: network tools
    if [[ -x "$generators_dir/stage_17_network_tools.sh" ]]; then
        log "Generating stage 17 with network_tools generator"
        "$generators_dir/stage_17_network_tools.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 17"
            create_stage_placeholder "17" "network_tools"
        }
    else
        create_stage_placeholder "17" "network_tools"
    fi
    
    # Stage 18: log analysis
    if [[ -x "$generators_dir/stage_18_log_analysis.sh" ]]; then
        log "Generating stage 18 with log_analysis generator"
        "$generators_dir/stage_18_log_analysis.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 18"
            create_stage_placeholder "18" "log_analysis"
        }
    else
        create_stage_placeholder "18" "log_analysis"
    fi
    
    # Stage 19: system info (final stage)
    if [[ -x "$generators_dir/stage_19_system_info.sh" ]]; then
        log "Generating stage 19 with system_info generator"
        "$generators_dir/stage_19_system_info.sh" "$SESSION_ID" "." >/dev/null 2>&1 || {
            error "Failed to generate stage 19"
            create_stage_placeholder "19" "system_info"
        }
    else
        create_stage_placeholder "19" "system_info"
    fi
}

main() {
    local start_time
    start_time=$(date +%s)
    
    parse_arguments "$@"
    check_prerequisites
    create_lab_structure
    generate_main_readme
    generate_grading_script
    create_all_stages
    
    local end_time duration
    end_time=$(date +%s)
    duration=$((end_time - start_time))
    
    cd ..  # Return to original directory
    
    # Success output
    cat << EOF
Lab environment initialized successfully!
Session ID: ${SESSION_ID}
Lab directory: ./${LAB_DIR}/
Total stages: ${TOTAL_STAGES}
Next steps:
1. cd ${LAB_DIR}
2. mkdir session
3. Read README.md for instructions
EOF

    log "Setup completed in ${duration} seconds"
}

# Run main function with all arguments
main "$@"