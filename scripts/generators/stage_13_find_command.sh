#!/usr/bin/env bash
#
# Stage 13 Generator: File search with find command
# Learning objective: Search for files and directories using find with various criteria
#

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/stage_base.sh"

# Stage configuration
STAGE_ID="13"
STAGE_NAME="find_command"
STAGE_DESCRIPTION="Search for files and directories using find with various criteria"
COMMAND_FOCUS="find, locate (ファイル検索)"
DIFFICULTY_LEVEL="上級"

generate_stage_content() {
    local stage_dir="$1"
    
    log "Generating content for file search"
    
    local flag_hash
    flag_hash=$(generate_current_stage_flag)
    
    # Create a complex directory structure with hidden files
    mkdir -p "$stage_dir/documents/reports/2024"
    mkdir -p "$stage_dir/documents/reports/2023"
    mkdir -p "$stage_dir/documents/templates"
    mkdir -p "$stage_dir/images/photos"
    mkdir -p "$stage_dir/images/icons"
    mkdir -p "$stage_dir/scripts/backup"
    mkdir -p "$stage_dir/config/system"
    mkdir -p "$stage_dir/logs/archive"
    
    # Create various files with different extensions and dates
    cat > "$stage_dir/documents/report1.txt" << EOF
Annual Report 2024
This is a sample report file.
Created for find command practice.
EOF

    cat > "$stage_dir/documents/report2.pdf" << EOF
PDF Report Content
Binary file simulation
EOF

    cat > "$stage_dir/documents/templates/template.html" << EOF
<html><body>Template file</body></html>
EOF

    cat > "$stage_dir/images/photo1.jpg" << EOF
JPEG image data simulation
EOF

    cat > "$stage_dir/images/icons/icon.png" << EOF
PNG image data simulation  
EOF

    cat > "$stage_dir/scripts/backup/backup.sh" << EOF
#!/bin/bash
echo "Backup script"
EOF

    cat > "$stage_dir/config/system/config.conf" << EOF
system_setting=enabled
debug_mode=off
EOF

    # Create the target file with flag in a nested location
    cat > "$stage_dir/logs/archive/.hidden_flag.log" << EOF
System Log Entry
================
[2024-01-15 10:30:45] INFO: System startup complete
[2024-01-15 10:30:46] DEBUG: Loading configuration
[2024-01-15 10:30:47] INFO: FLAG{FILE_FOUND:${SESSION_ID}}
[2024-01-15 10:30:48] INFO: All services initialized
EOF

    # Create some empty files and directories for practice
    touch "$stage_dir/documents/.hidden_doc"
    touch "$stage_dir/empty_file.txt"
    mkdir "$stage_dir/empty_dir"

    # Set different permissions and timestamps
    chmod +x "$stage_dir/scripts/backup/backup.sh"
    
    log "Created complex directory structure with hidden flag"
    return 0
}

generate_stage_readme() {
    local stage_dir="$1"
    
    local situation="ステージ13では、**ファイル検索**について学習します。\`find\`コマンドを使って、複雑なディレクトリ構造の中から条件に合うファイルを効率的に検索し、隠されたフラグを見つけましょう。実際のシステム管理で重要なスキルです。"

    local clear_conditions="findコマンドを駆使して、隠されたフラグファイルを発見してください。

見つけたフラグのMD5ハッシュをセッションに保存してください:
\`\`\`bash
echo \"ハッシュ値\" > session/13.txt
\`\`\`"

    local hints="**基本的なfindコマンド:**
- \`find . -name \"pattern\"\` - ファイル名でパターン検索
- \`find . -type f\` - ファイルのみ検索
- \`find . -type d\` - ディレクトリのみ検索
- \`find . -size +1M\` - サイズ指定検索
- \`find . -perm 755\` - 権限指定検索

**ディレクトリ構造の確認:**
\`\`\`bash
ls -la                          # 現在のディレクトリを確認
tree                            # ツリー表示（利用可能な場合）
find . -type d                  # 全ディレクトリを表示
find . -name \"*.txt\"           # txt ファイルを検索
\`\`\`

**隠しファイルの検索:**
\`\`\`bash
find . -name \".*\"              # 隠しファイル（ドットで始まる）を検索
find . -name \"*flag*\"          # ファイル名に\"flag\"を含む
find . -name \"*FLAG*\"          # 大文字のFLAGを含む
find . -type f -name \"*.log\"   # ログファイルを検索
\`\`\`

**高度な検索条件:**
\`\`\`bash
find . -type f -exec grep -l \"FLAG\" {} \\;    # ファイル内容にFLAGを含む
find . -name \"*\" -exec file {} \\;            # ファイル種別を確認
find . -type f -size 0                         # 空ファイルを検索
find . -type d -empty                          # 空ディレクトリを検索
\`\`\`

**組み合わせ検索:**
\`\`\`bash
find . \\( -name \"*.log\" -o -name \"*.txt\" \\) # 複数パターン
find . -type f -name \".*\" -exec cat {} \\;     # 隠しファイルの内容表示
find . -path \"*/archive/*\"                   # パス指定検索
\`\`\`

**ハッシュ化:**
\`\`\`bash
echo -n \"見つけたフラグ\" | md5
\`\`\`

**ヒント:**
- フラグは隠しファイル（ドットで始まるファイル名）に含まれています
- \`logs\`ディレクトリの深い場所を探してみましょう
- \`find\`と\`grep\`を組み合わせると効率的です
- \`-exec\`オプションを使って見つかったファイルに対してコマンドを実行できます"

    create_readme "$stage_dir" "$situation" "$clear_conditions" "$hints"
    return 0
}

main() {
    if [[ $# -lt 2 ]]; then
        echo "Usage: $0 <SESSION_ID> <TARGET_DIR>"
        exit 1
    fi
    
    SESSION_ID="$1"
    TARGET_DIR="$2"
    
    if ! run_stage_generator; then
        exit 1
    fi
    
    echo "Stage 13 generated successfully"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi